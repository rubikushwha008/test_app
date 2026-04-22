import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart' as poly;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../../../../../utility/constant/application_colours.dart';
import '../../../../../../ride_module/ride_confirm/model/follow_rule_model.dart';
import '../../../../../../ride_module/ride_confirm/model/new_fare_model.dart';
import '../../../../../../ride_module/ride_confirm/model/ride_tip_list_model.dart';
import '../../../../../../utility/api_manager/config/env/env.dart';
import '../../../../models/change_drop_address_model.dart';
import '../../../../models/delivery_boy_lat_log_model.dart';
import '../../../../models/pick_up_confirm_ride_details_data_model.dart';
import '../../../../repository/pick_drop_ride_confirm_repository.dart';

part 'pick_drop_confirm_ride_state.dart';

class PickDropConfirmRideCubit extends Cubit<PickDropConfirmRideState> {
  final PickDropRideConfirmRepository pickDropRideConfirmRepository;
  Timer? _polylineUpdateTimer;
  LatLng? _lastDriverPosition;
  PickDropConfirmRideCubit(this.pickDropRideConfirmRepository)
      : super(_initialState());

  static PickDropConfirmRideState _initialState() {
    // Initialize the stream with an empty list of markers or provide your initial markers here
    final Stream<List<Marker>> initialMarkerStream = Stream.value([]);

    return PickDropConfirmRideState(
      confirmMarkersStream: initialMarkerStream,
      // Provide other initial values for your state properties
    );
  }

  Future<void> fetchPickDropRideStatus(String rideId,
      {required String payChange}) async {
    try {
      emit(state.copyWith(loadSuccess: false, errorMessage: ''));
      final pickUPRideConfirmDataModel = await pickDropRideConfirmRepository
          .fetchpickAndDropConfirmTripDetails(rideId);

      emit(state.copyWith(
        pickUPRideConfirmDataModel: pickUPRideConfirmDataModel,
        loadSuccess: true,
        confirmRideId: state.confirmRideId,
        tripStatus: pickUPRideConfirmDataModel.status,
        addressSuccessLoad: true,
        deliveryBoyLat: double.parse(
            pickUPRideConfirmDataModel.deliveryLatitude.toString()),
        deliveryBoyLon: double.parse(
            pickUPRideConfirmDataModel.deliveryLongitude.toString()),
      ));
      if (payChange == 'paychange') {
        emit(state.copyWith(paymentLoad: false, paymentSuccess: true));
      }
      if (payChange == 'changeDrop') {
        emit(state.copyWith(changeConfirmLoading: false, changeSuccess: true));
      }
      if (payChange == 'fromTip') {
        emit(state.copyWith(
          tipAppliedSuccess: true,
        ));
      }
      if (payChange == '' || payChange == 'changeDrop') {
        confirmLoadMarkers();
        confirmLoadPolyline();
      }

      /// getAddressLatLng();
    } catch (e) {
      emit(state.copyWith(
        errorMessage: "Api Issue: ${e.toString()}",
        confirmRideId: state.confirmRideId,
      ));
    }
  }

  void changeTripStatus1(String rideId) async {
    bool hasTripStartedPoly = false;
    if (state.tripStatus == 'Rider Reached to your location' &&
        !hasTripStartedPoly) {
      confirmLoadPolyline();
      hasTripStartedPoly = true;
    }
    Stream<List<Marker>> markers = fetchMarkersStream();

    final rideDetails = await pickDropRideConfirmRepository
        .fetchpickAndDropConfirmTripDetails(rideId);
    emit(state.copyWith(
      deliveryBoyLat: double.parse(rideDetails.deliveryLatitude.toString()),
      deliveryBoyLon: double.parse(rideDetails.deliveryLongitude.toString()),
      confirmMarkersStream: markers,
      tripStatus: rideDetails.status,
    ));
    if (rideDetails.pickUpDestinationLocation.length > 1) {
      // Emit the new ride details
      emit(state.copyWith(pickUPRideConfirmDataModel: rideDetails));

      // Initialize a variable to store the new trip status
      String newTripStatus = '';

      // Iterate through the destination locations
      for (int i = 0; i < rideDetails.pickUpDestinationLocation.length; i++) {
        if (rideDetails.pickUpDestinationLocation[i].status == '1') {
          newTripStatus = 'Stop ${i + 1} Reached';
          // Do not break, continue to check for further stops
        }
      }
      print(newTripStatus);

      // Update the trip status if it has changed
      if (newTripStatus.isNotEmpty && state.tripStatus != newTripStatus) {
        emit(state.copyWith(
          tripStatus: newTripStatus,
        ));
      } else {
        if (state.tripStatus != rideDetails.status) {
          emit(state.copyWith(
            tripStatus: rideDetails.status,
          ));
        }
      }
    }
  }

  void confirmLoadMarkers() async {
    try {
      // Your logic to load markers here
      Stream<List<Marker>> markers = fetchMarkersStream();

      emit(state.copyWith(
        confirmMarkersStream: markers,
        loadSuccess: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        errorMessage: "Marker issue ${e.toString()}",
      ));
    }
  }

  double calculateBearing(double lat1, double lon1, double lat2, double lon2) {
    // Convert latitude and longitude from degrees to radians
    double lat1Rad = _degreesToRadians(lat1);
    double lon1Rad = _degreesToRadians(lon1);
    double lat2Rad = _degreesToRadians(lat2);
    double lon2Rad = _degreesToRadians(lon2);

    // Calculate differences between longitudes
    double dLon = lon2Rad - lon1Rad;

    // Calculate bearing
    double y = sin(dLon) * cos(lat2Rad);
    double x =
        cos(lat1Rad) * sin(lat2Rad) - sin(lat1Rad) * cos(lat2Rad) * cos(dLon);
    double bearing = atan2(y, x);

    // Convert bearing from radians to degrees
    bearing = _radiansToDegrees(bearing);

    // Normalize bearing to range [0, 360)
    bearing = (bearing + 360) % 360;

    return bearing;
  }

  double _degreesToRadians(double degrees) {
    return degrees * (pi / 180);
  }

  double _radiansToDegrees(double radians) {
    return radians * (180 / pi);
  }

  Stream<List<Marker>> fetchMarkersStream() async* {
    while (true) {
      // Your logic to fetch markers and update their positions
      List<Marker> markers = [];
      final Uint8List dropIcon =
          await getBytesFromAssets('assets/taxi_user/drop.png', 45);
      markers.add(
        Marker(
          markerId: const MarkerId("drop"),
          position: LatLng(
            double.parse(state
                .pickUPRideConfirmDataModel!
                .pickUpDestinationLocation[state.pickUPRideConfirmDataModel!
                        .pickUpDestinationLocation.length -
                    1]
                .lat),
            double.parse(state
                .pickUPRideConfirmDataModel!
                .pickUpDestinationLocation[state.pickUPRideConfirmDataModel!
                        .pickUpDestinationLocation.length -
                    1]
                .lng),
          ),
          icon: BitmapDescriptor.fromBytes(dropIcon),
          infoWindow: InfoWindow(
              title: state
                  .pickUPRideConfirmDataModel!
                  .pickUpDestinationLocation[state.pickUPRideConfirmDataModel!
                          .pickUpDestinationLocation.length -
                      1]
                  .address),
        ),
      );
      final Uint8List pickupIcon =
          await getBytesFromAssets('assets/taxi_user/pickup.png', 35);
      markers.add(
        Marker(
          markerId: const MarkerId("pickup"),
          position: LatLng(
            double.parse(
                state.pickUPRideConfirmDataModel!.newLocationModel.isChanged ==
                        false
                    ? state.pickUPRideConfirmDataModel!.sourceLatitude
                    : state.pickUPRideConfirmDataModel!.newLocationModel
                        .newSourceLatitude),
            double.parse(
                state.pickUPRideConfirmDataModel!.newLocationModel.isChanged ==
                        false
                    ? state.pickUPRideConfirmDataModel!.sourceLongitude
                    : state.pickUPRideConfirmDataModel!.newLocationModel
                        .newSourceLongitude),
          ),
          icon: BitmapDescriptor.fromBytes(pickupIcon),
          infoWindow:
              InfoWindow(title: state.pickUPRideConfirmDataModel!.fromLocation),
        ),
      );

      final Uint8List driverIcon =
          await getBytesFromAssets('assets/pick_and_drop/driverpin.png', 45);

      markers.add(
        Marker(
          markerId: const MarkerId("driver"),
          draggable: false,
          position: LatLng(
            state.deliveryBoyLat!,
            state.deliveryBoyLon!,
          ),
          flat: true,
          zIndex: 2,
          icon: BitmapDescriptor.fromBytes(driverIcon),
          anchor: const Offset(0.5, 0.5),
          infoWindow:
              InfoWindow(title: state.pickUPRideConfirmDataModel!.fromLocation),
        ),
      );

      if (state.pickUPRideConfirmDataModel!.pickUpDestinationLocation.length >
          1) {
        for (var i = 0;
            i <
                state.pickUPRideConfirmDataModel!.pickUpDestinationLocation
                        .length -
                    1;
            i++) {
          String? assetPath;
          switch (i + 1) {
            case 1:
              assetPath = 'assets/taxi_user/stop1.png';
              break;
            case 2:
              assetPath = 'assets/taxi_user/stop2.png';
              break;
            case 3:
              assetPath = 'assets/taxi_user/stop3.png';
              break;
            case 4:
              assetPath = 'assets/taxi_user/stop4.png';
              break;
            default:
              assetPath =
                  null; // No valid assetPath found, will not create a marker.
          }
          if (assetPath != null) {
            // ignore: unnecessary_nullable_for_final_variable_declarations
            final Uint8List? markerIcon =
                await getBytesFromAssets(assetPath, 30);
            if (markerIcon != null) {
              markers.add(Marker(
                markerId: MarkerId('destination $i'), // Unique marker id
                position: LatLng(
                    double.parse(state.pickUPRideConfirmDataModel!
                        .pickUpDestinationLocation[i].lat),
                    double.parse(state.pickUPRideConfirmDataModel!
                        .pickUpDestinationLocation[i].lng)),
                icon: BitmapDescriptor.fromBytes(markerIcon),
                infoWindow: InfoWindow(title: "Stop ${i + 1}"),
              ));
            }
          }
        }
      }
      yield markers;
      // Wait for a short duration before updating again
      await Future.delayed(const Duration(seconds: 5));
    }
  }

  Future<Uint8List> getBytesFromAssets(String path, int width) async {
    ByteData data = await rootBundle.load(path);
    ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List(),
        targetWidth: width);
    ui.FrameInfo fi = await codec.getNextFrame();
    return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!
        .buffer
        .asUint8List();
  }

  void confirmLoadPolyline() async {
    print("load polynew");
    try {
      List<LatLng> polylineCoordinates = [];

      if (state.pickUPRideConfirmDataModel!.pickUpDestinationLocation.length >
          1) {
        // First segment: source to first destination
        List<LatLng> segment1 = await _getPolylineCoordinates(
          double.parse(
              state.pickUPRideConfirmDataModel!.newLocationModel.isChanged ==
                      false
                  ? state.pickUPRideConfirmDataModel!.sourceLatitude
                  : state.pickUPRideConfirmDataModel!.newLocationModel
                      .newSourceLatitude),
          double.parse(
              state.pickUPRideConfirmDataModel!.newLocationModel.isChanged ==
                      false
                  ? state.pickUPRideConfirmDataModel!.sourceLongitude
                  : state.pickUPRideConfirmDataModel!.newLocationModel
                      .newSourceLongitude),
          double.parse(state
              .pickUPRideConfirmDataModel!.pickUpDestinationLocation[0].lat),
          double.parse(state
              .pickUPRideConfirmDataModel!.pickUpDestinationLocation[0].lng),
        );
        polylineCoordinates.addAll(segment1);

        // Subsequent segments between destinations
        for (var i = 0;
            i <
                state.pickUPRideConfirmDataModel!.pickUpDestinationLocation
                        .length -
                    1;
            i++) {
          List<LatLng> segment = await _getPolylineCoordinates(
            double.parse(state
                .pickUPRideConfirmDataModel!.pickUpDestinationLocation[i].lat),
            double.parse(state
                .pickUPRideConfirmDataModel!.pickUpDestinationLocation[i].lng),
            double.parse(state.pickUPRideConfirmDataModel!
                .pickUpDestinationLocation[i + 1].lat),
            double.parse(state.pickUPRideConfirmDataModel!
                .pickUpDestinationLocation[i + 1].lng),
          );
          polylineCoordinates.addAll(segment);
        }
      } else {
        // Single destination
        List<LatLng> segment = await _getPolylineCoordinates(
          double.parse(state.tripStatus == 'Ride Accepted'
              ? state.deliveryBoyLat.toString()
              : state.pickUPRideConfirmDataModel!.newLocationModel.isChanged ==
                      false
                  ? state.pickUPRideConfirmDataModel!.sourceLatitude
                  : state.pickUPRideConfirmDataModel!.newLocationModel
                      .newSourceLatitude),
          double.parse(state.tripStatus == 'Ride Accepted'
              ? state.deliveryBoyLon.toString()
              : state.pickUPRideConfirmDataModel!.newLocationModel.isChanged ==
                      false
                  ? state.pickUPRideConfirmDataModel!.sourceLongitude
                  : state.pickUPRideConfirmDataModel!.newLocationModel
                      .newSourceLongitude),
          state.tripStatus == 'Ride Accepted'
              ? double.parse(state.pickUPRideConfirmDataModel!.sourceLatitude)
              : double.parse(state.pickUPRideConfirmDataModel!
                  .pickUpDestinationLocation[0].lat),
          state.tripStatus == 'Ride Accepted'
              ? double.parse(state.pickUPRideConfirmDataModel!.sourceLongitude)
              : double.parse(state.pickUPRideConfirmDataModel!
                  .pickUpDestinationLocation[0].lng),
        );
        polylineCoordinates.addAll(segment);
      }

      emit(state.copyWith(
        confirmPolylineCoordinates: polylineCoordinates,
        loadSuccess: true,
      ));
    } catch (e) {
      print("Polyline Error: $e");
      emit(state.copyWith(
        confirmPolylineCoordinates: [],
        errorMessage: "Failed to load route: ${e.toString()}",
      ));
    }
  }

  Future<List<LatLng>> _getPolylineCoordinates(double pickupLatitude,
      double pickupLongitude, double dropLatitude, double dropLongitude) async {
    final poly.PolylineResult result = await poly.PolylinePoints()
        .getRouteBetweenCoordinates(
            googleApiKey: routeApi,
            request: poly.PolylineRequest(
                origin: poly.PointLatLng(pickupLatitude, pickupLongitude),
                destination: poly.PointLatLng(dropLatitude,
                    dropLongitude), // ✅ Fixed: Using actual drop coordinates
                mode: poly.TravelMode.driving));

    if (result.points.isNotEmpty) {
      return result.points
          .map((point) => LatLng(point.latitude, point.longitude))
          .toList();
    } else {
      throw Exception("Failed to fetch polyline coordinates");
    }
  }

  // Add polyline to map

  void setRules(bool? isChecked, dynamic title, id, tip) {
    // Ensure selectedRules is modifiable
    List<String> updatedSelectedRules = List.from(state.selectedRules);

    if (isChecked!) {
      updatedSelectedRules.add(title.toString()); // Convert dynamic to string
    } else {
      updatedSelectedRules
          .remove(title.toString()); // Convert dynamic to string
    }

    emit(state.copyWith(selectedRules: updatedSelectedRules));
    updateTipRules(id, tip);
  }

  getFollowRulesList(String type) async {
    try {
      final rulesData =
          await pickDropRideConfirmRepository.getFollowRulesList(type);
      emit(state.copyWith(followListData: rulesData));
    } catch (e) {
      emit(state.copyWith(
        errorMessage: "Api Issue: ${e.toString()}",
      ));
    }
  }

  getTipList(String type) async {
    try {
      final tipData = await pickDropRideConfirmRepository.getTipList(type);
      tipData.data.add(TipData(id: 'other', tipAmount: 'other'));
      emit(state.copyWith(tipListData: tipData));
    } catch (e) {
      emit(state.copyWith(
        errorMessage: "Api Issue: ${e.toString()}",
      ));
    }
  }

  void updateTipRules(id, tip) async {
    String selectedRulesString =
        state.selectedRules.join(", "); // Get the first element of the list
    final ratingMessage = await pickDropRideConfirmRepository.updateTipRules(
        id, tip, selectedRulesString);
    Fluttertoast.showToast(
      msg: ratingMessage,
      backgroundColor: ApplicationColours.mainColor,
      textColor: ApplicationColours.whiteColor,
      fontSize: 15,
    );
    // emit(state.copyWith(tipAppliedSuccess: true));
    changePaymentMethod(rideId: id, paymentMode: "COD", appFrom: "fromTip");
    // try {
    //   emit(state.copyWith(loadSuccess: false, errorMessage: ''));
    //   final rideDetails = await pickDropRideConfirmRepository
    //       .fetchpickAndDropConfirmTripDetails(id);
    //   emit(state.copyWith(
    //     pickUPRideConfirmDataModel: rideDetails,
    //     loadSuccess: true,
    //     tripStatus: rideDetails.status,
    //     addressSuccessLoad: true,
    //   ));
    // } catch (e) {
    //   emit(state.copyWith(
    //     errorMessage: "Api Issue: ${e.toString()}",
    //   ));
    // }
  }

  //start of chang drop location
  void setFinalDropLocation({
    required BuildContext context,
    required String rideId,
    required ChangedAddressDataModel changedAddressDataModel,
  }) async {
    emit(state.copyWith(
        changedAddressDataModel: changedAddressDataModel, changeLoading: true));
    List<Placemark> placemarks = await placemarkFromCoordinates(
        double.parse(state.deliveryBoyLat.toString()),
        double.parse(state.deliveryBoyLon.toString()));
    Placemark place = placemarks[0];
    String sourceAddress =
        "${place.thoroughfare ?? ''}, ${place.subLocality ?? ''}, ${place.locality ?? ''}, ${place.administrativeArea ?? ''} ${place.postalCode ?? ''}, ${place.country ?? ''}";

    if (sourceAddress.isNotEmpty && sourceAddress[0] == ',') {
      sourceAddress = sourceAddress.substring(2);
    }
    try {
      final rideDetails =
          await pickDropRideConfirmRepository.changeFinalDropLocation(
              rideId,
              state.deliveryBoyLat,
              state.deliveryBoyLon,
              sourceAddress,
              changedAddressDataModel.lat,
              changedAddressDataModel.lng);
      emit(state.copyWith(
          newFareModel: rideDetails,
          changeDeliveryBoyAddress: sourceAddress,
          changeSuccess: true));
    } catch (e) {
      emit(state.copyWith(changeError: e.toString()));
    }
  }

  confirmFinalLocation({
    required String rideId,
  }) async {
    try {
      emit(state.copyWith(changeConfirmLoading: true));

      final newFare =
          await pickDropRideConfirmRepository.confirmFinalDropLocation(
        rideId,
        state.deliveryBoyLat,
        state.deliveryBoyLon,
        state.changeDeliveryBoyAddress,
        state.changedAddressDataModel!.lat,
        state.changedAddressDataModel!.lng,
        state.newFareModel!.data.newBasicFareAmount,
        state.newFareModel!.data.otherTax,
        state.newFareModel!.data.grandTotal,
        state.changedAddressDataModel!.address,
        state.changedAddressDataModel!.name,
        state.changedAddressDataModel!.number,
      );

      changePaymentMethod(
          rideId: rideId, paymentMode: "COD", appFrom: 'changeDrop');
    } catch (e) {
      print(e);
    }
  }

  initalPaymentState() {
    emit(state.copyWith(paymentSuccess: false, paymentLoad: false));
  }

  changePaymentMethod(
      {required String rideId,
      required String paymentMode,
      required String appFrom}) async {
    if (paymentMode == "Wallet") {
      emit(state.copyWith(
        isWalletChecked: 'yes',
      ));
    }
    try {
      emit(state.copyWith(paymentSuccess: false, paymentLoad: true));

      final paymentChange =
          await pickDropRideConfirmRepository.changePickPaymentMethod(
              rideId: rideId,
              paymentMode: paymentMode,
              isWalletPartPaymentUsed: paymentMode == "COD"
                  ? 'no'
                  : double.parse(state.pickUPRideConfirmDataModel!.userWalletAmount.replaceAll(",", "")) >=
                          double.parse(state.pickUPRideConfirmDataModel!.grandTotal
                              .replaceAll(",", ""))
                      ? 'no'
                      : 'yes',
              isWalletChecked:
                  paymentMode == "COD" ? 'no' : state.isWalletChecked,
              walletPartPayment: paymentMode == "COD"
                  ? ''
                  : double.parse(state.pickUPRideConfirmDataModel!.userWalletAmount.replaceAll(",", "")) >=
                          double.parse(state.pickUPRideConfirmDataModel!.grandTotal
                              .replaceAll(",", ""))
                      ? state.pickUPRideConfirmDataModel!.grandTotal
                          .replaceAll(",", "")
                      : state.pickUPRideConfirmDataModel!.userWalletAmount
                          .replaceAll(",", ""),
              grandTotal: paymentMode == "COD"
                  ? ''
                  : double.parse(state.pickUPRideConfirmDataModel!.userWalletAmount
                              .replaceAll(",", "")) >=
                          double.parse(state.pickUPRideConfirmDataModel!.grandTotal.replaceAll(",", ""))
                      ? '0.0'
                      : (double.parse((state.pickUPRideConfirmDataModel!.grandTotal).replaceAll(',', '')) - double.parse(state.pickUPRideConfirmDataModel!.userWalletAmount.replaceAll(',', ''))).toStringAsFixed(2),
              couponAmount: appFrom == 'changeDrop'
                  ? ''
                  : paymentMode != "COD"
                      ? ''
                      : state.pickUPRideConfirmDataModel!.couponCode != ''
                          ? state.pickUPRideConfirmDataModel!.couponCodeDiscount.replaceAll(",", "")
                          : '');
      if (paymentChange == 'valid') {
        fetchPickDropRideStatus(rideId, payChange: appFrom);
      } else {
        emit(state.copyWith(paymentLoad: false, paymentSuccess: true));
      }
    } catch (e) {
      emit(state.copyWith(paymentLoad: false, paymentSuccess: true));
    }
  }

  Future<List<Marker>> fetchMarkers() async {
    List<Marker> markers = [];

    final Uint8List dropIcon =
        await getBytesFromAssets('assets/taxi_user/drop.png', 45);
    markers.add(
      Marker(
        markerId: const MarkerId("drop"),
        position: LatLng(
          double.parse(state
              .pickUPRideConfirmDataModel!
              .pickUpDestinationLocation[state.pickUPRideConfirmDataModel!
                      .pickUpDestinationLocation.length -
                  1]
              .lat),
          double.parse(state
              .pickUPRideConfirmDataModel!
              .pickUpDestinationLocation[state.pickUPRideConfirmDataModel!
                      .pickUpDestinationLocation.length -
                  1]
              .lng),
        ),
        icon: BitmapDescriptor.fromBytes(dropIcon),
        infoWindow: InfoWindow(
            title: state
                .pickUPRideConfirmDataModel!
                .pickUpDestinationLocation[state.pickUPRideConfirmDataModel!
                        .pickUpDestinationLocation.length -
                    1]
                .address),
      ),
    );

    final Uint8List pickupIcon =
        await getBytesFromAssets('assets/taxi_user/pickup.png', 35);
    markers.add(
      Marker(
        markerId: const MarkerId("pickup"),
        position: LatLng(
          double.parse(state.pickUPRideConfirmDataModel!.sourceLatitude),
          double.parse(state.pickUPRideConfirmDataModel!.sourceLongitude),
        ),
        icon: BitmapDescriptor.fromBytes(pickupIcon),
        infoWindow:
            InfoWindow(title: state.pickUPRideConfirmDataModel!.fromLocation),
      ),
    );
    //

    double driverRotation = 0;

    if (state.deliveryBoyLat != null) {
      driverRotation = calculateBearing(
        state.deliveryBoyLat,
        state.deliveryBoyLon,
        double.parse(state
            .pickUPRideConfirmDataModel!.pickUpDestinationLocation.last.lat),
        double.parse(state
            .pickUPRideConfirmDataModel!.pickUpDestinationLocation.last.lng),
      );
    }
    final Uint8List driverIcon =
        await getBytesFromAssets('assets/taxi_user/movingbike12.png', 30);

    markers.add(
      Marker(
        markerId: const MarkerId("driver"),
        rotation: driverRotation,
        draggable: false,
        position: LatLng(
          state.deliveryBoyLat!,
          state.deliveryBoyLon!,
        ),
        flat: true,
        zIndex: 2,
        icon: BitmapDescriptor.fromBytes(driverIcon),
        anchor: const Offset(0.5, 0.5),
        infoWindow:
            InfoWindow(title: state.pickUPRideConfirmDataModel!.fromLocation),
      ),
    );
    return markers;
  }

  void startRealTimePolylineUpdates(String rideId) {
    // Cancel existing timer if any
    _polylineUpdateTimer?.cancel();

    _polylineUpdateTimer =
        Timer.periodic(const Duration(seconds: 10), (timer) async {
      try {
        // Get latest driver position
        final latestRideDetails = await pickDropRideConfirmRepository
            .fetchpickAndDropConfirmTripDetails(rideId);

        final currentDriverLat =
            double.parse(latestRideDetails.deliveryLatitude.toString());
        final currentDriverLon =
            double.parse(latestRideDetails.deliveryLongitude.toString());

        // Check if driver has moved significantly (to avoid unnecessary updates)
        if (_lastDriverPosition == null ||
            _hasDriverMovedSignificantly(_lastDriverPosition!,
                LatLng(currentDriverLat, currentDriverLon))) {
          _lastDriverPosition = LatLng(currentDriverLat, currentDriverLon);

          // Update polyline from current driver position to next destination
          await _updateDynamicPolyline(currentDriverLat, currentDriverLon);
        }
      } catch (e) {
        print("Polyline update error: $e");
      }
    });
  }

  bool _hasDriverMovedSignificantly(LatLng oldPos, LatLng newPos) {
    // Check if driver moved more than 50 meters
    const double significantDistance = 0.0005; // ~50 meters in degrees
    return (oldPos.latitude - newPos.latitude).abs() > significantDistance ||
        (oldPos.longitude - newPos.longitude).abs() > significantDistance;
  }

  Future<void> _updateDynamicPolyline(
      double driverLat, double driverLon) async {
    try {
      List<LatLng> updatedPolylineCoordinates = [];

      // Find the next destination based on trip status
      final nextDestination = _getNextDestination();

      if (nextDestination != null) {
        print(
            "Updating polyline from driver ($driverLat, $driverLon) to destination (${nextDestination.latitude}, ${nextDestination.longitude})");

        // Get polyline from current driver position to next destination
        final segment = await _getPolylineCoordinates(
          driverLat,
          driverLon,
          nextDestination.latitude,
          nextDestination.longitude,
        );

        updatedPolylineCoordinates.addAll(segment);

        emit(state.copyWith(
          confirmPolylineCoordinates: updatedPolylineCoordinates,
          deliveryBoyLat: driverLat,
          deliveryBoyLon: driverLon,
        ));

        print(
            "Polyline updated with ${updatedPolylineCoordinates.length} points");
      }
    } catch (e) {
      print("Dynamic polyline update failed: $e");
    }
  }

  LatLng? _getNextDestination() {
    final destinations =
        state.pickUPRideConfirmDataModel!.pickUpDestinationLocation;

    if (destinations.isEmpty) return null;

    // Logic to determine next destination based on trip status
    if (state.tripStatus == 'Ride Accepted' ||
        state.tripStatus == 'Rider Reached to your location') {
      // Going to first destination
      return LatLng(
        state.tripStatus == 'Ride Accepted'
            ? double.parse(state.pickUPRideConfirmDataModel!.sourceLatitude)
            : double.parse(destinations[0].lat),
        state.tripStatus == 'Ride Accepted'
            ? double.parse(state.pickUPRideConfirmDataModel!.sourceLongitude)
            : double.parse(destinations[0].lng),
      );
    } else if (state.tripStatus!.contains('Stop')) {
      // Extract stop number from status like "Stop 1 Reached"
      final stopMatch = RegExp(r'Stop (\d+)').firstMatch(state.tripStatus!);
      if (stopMatch != null) {
        final currentStop = int.parse(stopMatch.group(1)!);
        if (currentStop < destinations.length) {
          return LatLng(
            double.parse(destinations[currentStop].lat),
            double.parse(destinations[currentStop].lng),
          );
        }
      }
    } else if (state.tripStatus == 'Ride Started') {
      // Find first unvisited destination
      for (final destination in destinations) {
        if (destination.status != '1') {
          // Not reached
          return LatLng(
            double.parse(destination.lat),
            double.parse(destination.lng),
          );
        }
      }
    }

    // Default to last destination
    return LatLng(
      double.parse(destinations.last.lat),
      double.parse(destinations.last.lng),
    );
  }

  // Update your existing changeTripStatus method
  void changeTripStatus(String rideId) async {
    Stream<List<Marker>> markers = fetchMarkersStream();

    final rideDetails = await pickDropRideConfirmRepository
        .fetchpickAndDropConfirmTripDetails(rideId);

    emit(state.copyWith(
        deliveryBoyLat: double.parse(rideDetails.deliveryLatitude.toString()),
        deliveryBoyLon: double.parse(rideDetails.deliveryLongitude.toString()),
        confirmMarkersStream: markers,
        tripStatus: rideDetails.status,
        reachedText: rideDetails.waiting_charge_note.toString() ?? ''));

    // Update polyline when trip status changes
    await _updateDynamicPolyline(
      double.parse(rideDetails.deliveryLatitude.toString()),
      double.parse(rideDetails.deliveryLongitude.toString()),
    );

    if (rideDetails.pickUpDestinationLocation.length > 1) {
      // Emit the new ride details
      emit(state.copyWith(pickUPRideConfirmDataModel: rideDetails));

      // Initialize a variable to store the new trip status
      String newTripStatus = '';

      // Iterate through the destination locations
      for (int i = 0; i < rideDetails.pickUpDestinationLocation.length; i++) {
        if (rideDetails.pickUpDestinationLocation[i].status == '1') {
          newTripStatus = 'Stop ${i + 1} Reached';
          // Do not break, continue to check for further stops
        }
      }
      print(newTripStatus);

      // Update the trip status if it has changed
      if (newTripStatus.isNotEmpty && state.tripStatus != newTripStatus) {
        emit(state.copyWith(
          tripStatus: newTripStatus,
        ));
      } else {
        if (state.tripStatus != rideDetails.status) {
          emit(state.copyWith(
            tripStatus: rideDetails.status,
          ));
        }
      }
    }
  }

  void stopPolylineUpdates() {
    _polylineUpdateTimer?.cancel();
    _polylineUpdateTimer = null;
  }

  @override
  Future<void> close() {
    stopPolylineUpdates();
    return super.close();
  }

  void cancelPickANdDropRide(id, note) async {
    emit(state.copyWith(cancelRideSuccess: false));
    final ratingMessage =
        await pickDropRideConfirmRepository.cancelPickAndRide(id, note);
    Fluttertoast.showToast(
      msg: ratingMessage,
      backgroundColor: ApplicationColours.mainColor,
      textColor: ApplicationColours.whiteColor,
      fontSize: 15,
    );
    print("schedule123");
    emit(state.copyWith(
      cancelRideSuccess: true,
    ));
  }
}
