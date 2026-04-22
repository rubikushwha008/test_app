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
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';

import '../../book_ride/model/location_by_prediction_model.dart';
import '../model/follow_rule_model.dart';
import '../model/new_fare_model.dart';
import '../model/ride_confirm_model.dart';
import '../model/ride_tip_list_model.dart';
import '../repository/ride_confirm_repository.dart';

part 'ride_confirm_state.dart';

class RideConfirmCubit extends Cubit<RideConfirmState> {
  final RideConfirmRepository rideConfirmRepository;

  RideConfirmCubit(this.rideConfirmRepository) : super(_initialState());

  static RideConfirmState _initialState() {
    // Initialize the stream with an empty list of markers or provide your initial markers here
    final Stream<List<Marker>> initialMarkerStream = Stream.value([]);

    return RideConfirmState(
      confirmMarkers: initialMarkerStream,
      changeLocationController: TextEditingController(),
      // Provide other initial values for your state properties
    );
  }

  // resetMarkerState(){
  //   emit(_initialState());
  // }

  Future<void> fetchRideStatus(id,
      {required String payChange, String? fromWait}) async {
    try {
      if (fromWait == 'yes') {
        emit(state.copyWith(addressSuccessLoad: false));
      }
      emit(state.copyWith(loadSuccess: false, errorMessage: ''));
      final rideDetails =
          await rideConfirmRepository.fetchConfirmTripDetails(id);

      emit(state.copyWith(
        confirmRideDetails: rideDetails,
        loadSuccess: true,
        tripStatus: rideDetails.status,
        deliveryBoyLat: double.parse(rideDetails.deliveryLatitude.toString()),
        deliveryBoyLon: double.parse(
          rideDetails.deliveryLongitude.toString(),
        ),
        addressSuccessLoad: true,
      ));
      if (payChange == 'paychange') {
        emit(state.copyWith(paymentLoad: false, paymentSuccess: true));
      }
      if (payChange == 'changeDrop') {
        emit(state.copyWith(
            confirmChangeLoad: false, confirmChangeSuccess: true));
      }
      if (payChange == 'fromTip' || payChange == 'fromRules') {
        emit(state.copyWith(tipAppliedSuccess: true, tipAppliedLoad: false));
      }
      if (payChange == '' || payChange == 'changeDrop') {
        confirmLoadMarkers();
        // if (state.tripStatus != 'Ride Started') {
        confirmLoadPolyline();
        // }
      }

      // getAddressLatLng();
    } catch (e) {
      emit(state.copyWith(
        errorMessage: "Api Issue: ${e.toString()}",
      ));
    }
  }

  void cancelRide(id, note, cancellationAmount) async {
    emit(state.copyWith(cancelRideLoad: true, cancelRideSuccess: false));
    final ratingMessage =
        await rideConfirmRepository.cancelRide(id, note, cancellationAmount);
    Fluttertoast.showToast(
      msg: ratingMessage['message'],
      backgroundColor: ApplicationColours.mainColor,
      textColor: ApplicationColours.whiteColor,
      fontSize: 15,
    );
    if (ratingMessage['status'] == 'valid') {
      emit(state.copyWith(cancelRideSuccess: true, cancelRideLoad: false));
    } else {
      emit(state.copyWith(cancelRideSuccess: false, cancelRideLoad: false));
    }
  }

  void cancelPickANdDropRide(id, note) async {
    emit(state.copyWith(cancelRideLoad: true, cancelRideSuccess: false));
    final ratingMessage =
        await rideConfirmRepository.cancelPickAndRide(id, note);
    Fluttertoast.showToast(
      msg: ratingMessage,
      backgroundColor: ApplicationColours.mainColor,
      textColor: ApplicationColours.whiteColor,
      fontSize: 15,
    );
    emit(state.copyWith(cancelRideSuccess: true, cancelRideLoad: false));
  }

  void submitRiderRating(id, rating, review, type) async {
    print(type);
    emit(state.copyWith(rideRateLoad: true, rideRateSuccess: false));
    final ratingMessage =
        await rideConfirmRepository.submitRiderRating(id, rating, review, type);
    print("ratingMessage");
    print(ratingMessage);
    if (double.parse(rating.toString()) > 0) {
      Fluttertoast.showToast(
        msg: ratingMessage,
        backgroundColor: ApplicationColours.mainColor,
        textColor: ApplicationColours.whiteColor,
        fontSize: 15,
      );
    }

    emit(state.copyWith(rideRateSuccess: true, rideRateLoad: false));
  }

  getTipList(String type) async {
    try {
      final tipData = await rideConfirmRepository.getTipList(type);
      tipData.data.add(TipData(id: 'other', tipAmount: 'other'));
      emit(state.copyWith(tipListData: tipData));
    } catch (e) {
      emit(state.copyWith(
        errorMessage: "Api Issue: ${e.toString()}",
      ));
    }
  }

  getFollowRulesList(String type) async {
    try {
      final rulesData = await rideConfirmRepository.getFollowRulesList(type);
      emit(state.copyWith(followListData: rulesData));
    } catch (e) {
      emit(state.copyWith(
        errorMessage: "Api Issue: ${e.toString()}",
      ));
    }
  }

  void setRules(bool? isChecked, dynamic title, id, tip) {
    // Ensure selectedRules is modifiable
    List<String> updatedSelectedRules = List.from(state.selectedRules);

    if (isChecked!) {
      updatedSelectedRules.add(title.toString()); // Convert dynamic to string
    } else {
      updatedSelectedRules
          .remove(title.toString()); // Convert dynamic to string
    }

    print(updatedSelectedRules);
    emit(state.copyWith(selectedRules: updatedSelectedRules));
    updateTipRules(id, tip, 'rules', tipType: '');
  }

  void updateTipRules(id, tip, type, {String? tipType}) async {
    try {
      emit(state.copyWith(tipAppliedLoad: true));
      String selectedRulesString =
          state.selectedRules.join(", "); // Get the first element of the list
      final ratingMessage = await rideConfirmRepository.updateTipRules(
          id, tip, state.selectedRules, tipType);
      print("Sel ${selectedRulesString}");
      if (type == 'tip') {
        Fluttertoast.showToast(
          msg: ratingMessage,
          backgroundColor: ApplicationColours.mainColor,
          textColor: ApplicationColours.whiteColor,
          fontSize: 15,
        );
      } else {
        Fluttertoast.showToast(
          msg: "Rules updated",
          backgroundColor: ApplicationColours.mainColor,
          textColor: ApplicationColours.whiteColor,
          fontSize: 15,
        );
      }
      if (type != 'rules') {
        fetchRideStatus(id, payChange: 'fromTip');
        // changePaymentMethod(
        //     rideId: id,
        //     paymentMode: state.confirmRideDetails!.paymentMode,
        //     appFrom: "fromTip",
        //     tipType: tipType,
        //     tip: tip);
      } else {
        fetchRideStatus(id, payChange: 'fromRules');
        // changePaymentMethod(
        //     rideId: id,
        //     paymentMode: state.confirmRideDetails!.paymentMode,
        //     appFrom: "fromRules");
      }

      // try {
      //   emit(state.copyWith(loadSuccess: false, errorMessage: ''));
      //   final rideDetails =
      //       await rideConfirmRepository.fetchConfirmTripDetails(id);
      //   print("Fetch${rideDetails.status}");
      //   emit(state.copyWith(
      //     confirmRideDetails: rideDetails,
      //     loadSuccess: true,
      //     tripStatus: rideDetails.status,
      //     addressSuccessLoad: true,
      //   ));
      // } catch (e) {
      //   emit(state.copyWith(
      //     errorMessage: "Api Issue: ${e.toString()}",
      //   ));
      // }
      // emit(state.copyWith(tipAppliedSuccess: true, tipAppliedLoad: false));
    } catch (e) {
      emit(state.copyWith(
        errorMessage: "Api Issue: ${e.toString()}",
      ));
    }
  }

  resetState() {
    emit(state.copyWith(selectedRules: []));
  }

//for markers
  // Future<void> getAddressLatLng() async {
  //   try {
  //     List<Location> locations =
  //         await locationFromAddress(state.confirmRideDetails!.fromLocation);
  //     if (locations.isNotEmpty) {
  //       Location location = locations.first;
  //       print(
  //           'Latitude: ${location.latitude}, Longitude: ${location.longitude}');
  //       emit(state.copyWith(
  //         fromLat: location.latitude,
  //         fromLng: location.longitude,
  //         addressSuccessLoad: true,
  //         loadSuccess: true,
  //       ));

  //       confirmLoadMarkers();
  //       confirmLoadPolyline();
  //     } else {
  //       print('No location found for the address');
  //     }
  //   } catch (e) {
  //     print('Error: $e');
  //   }
  // }

  //Change the final Location

  inititalFinalLocation() {
    emit(state.copyWith(
        changeLocationController: TextEditingController(),
        changeAddressSelected: false,
        changeAddressLoad: false));
  }

  setFinalLocation({
    required BuildContext context,
    required String rideId,
    required SearchAddressDataModel data,
  }) async {
    final changeLocationController = TextEditingController(text: data.address);
    emit(state.copyWith(
        changeLocationAddress: data,
        changeLocationController: changeLocationController,
        changeAddressSelected: false,
        changeAddressLoad: true));
    List<Placemark> placemarks = await placemarkFromCoordinates(
        double.parse(state.deliveryBoyLat.toString()),
        double.parse(state.deliveryBoyLon.toString()));
    Placemark place = placemarks[0];
    String address =
        "${place.thoroughfare ?? ''}, ${place.subLocality ?? ''}, ${place.locality ?? ''}, ${place.administrativeArea ?? ''} ${place.postalCode ?? ''}, ${place.country ?? ''}";

    if (address.isNotEmpty && address[0] == ',') {
      address = address.substring(2);
    }
    try {
      final newFare = await RideConfirmRepository().changeFinalLocation(
          rideId,
          state.deliveryBoyLat,
          state.deliveryBoyLon,
          address,
          data.lat,
          data.lng);
      emit(state.copyWith(
          deliveryBoyAddress: address,
          newFareData: newFare,
          changeAddressSelected: true,
          changeAddressLoad: false));
    } catch (e) {
      emit(state.copyWith(
        changeAddressSelected: false,
        changeAddressLoad: false,
        changeLocationController: TextEditingController(),
      ));
    }
  }

  confirmFinalLocation({
    required String rideId,
  }) async {
    try {
      emit(state.copyWith(confirmChangeLoad: true));
      final newFare = await RideConfirmRepository().confirmFinalLocation(
        rideId,
        state.deliveryBoyLat,
        state.deliveryBoyLon,
        state.deliveryBoyAddress,
        state.changeLocationAddress!.lat,
        state.changeLocationAddress!.lng,
        state.newFareData!.data.newBasicFareAmount,
        state.newFareData!.data.otherTax,
        state.newFareData!.data.grandTotal,
        state.changeLocationAddress!.address,
        state.newFareData!.data.distance,
      );

      await fetchRideStatus(rideId, payChange: 'changeDrop');

      // changePaymentMethod(
      //     rideId: rideId,
      //     paymentMode: state.confirmRideDetails!.paymentMode,
      //     appFrom: 'changeDrop');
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
      required String appFrom,
      String? tipType,
      String? tip}) async {
    // String tipValue = tip != null ? tip : '0';
    // print(
    //     '${-double.parse(state.confirmRideDetails!.tipAmount.replaceAll(',', ''))}');
    // print(
    //     "DJDHJDD ${double.parse(state.confirmRideDetails!.fareCharges.replaceAll(',', '')) + double.parse(state.confirmRideDetails!.otherTax.replaceAll(',', '')) - double.parse(state.confirmRideDetails!.userWalletAmount.replaceAll(',', ''))}");
    if (paymentMode == "Wallet") {
      emit(state.copyWith(
        isWalletChecked: 'yes',
      ));
    }
    try {
      emit(state.copyWith(paymentSuccess: false, paymentLoad: true));
      if (appFrom != 'fromRules') {
        final paymentChange = await RideConfirmRepository().changePaymentMethod(
          rideId: rideId,
          paymentMode: paymentMode,
          // isWalletPartPaymentUsed: paymentMode == "COD"
          //     ? 'no'
          //     : paymentMode != "COD"
          //         ? tipType == 'add'
          //             ? double.parse(state.confirmRideDetails!.userWalletAmount.replaceAll(',', '')) >=
          //                     ((double.parse(state.confirmRideDetails!.fareCharges.replaceAll(',', '')) + double.parse(state.confirmRideDetails!.otherTax.replaceAll(',', ''))) +
          //                         double.parse(tipValue.replaceAll(',', '')))
          //                 ? 'no'
          //                 : 'yes'
          //             : tipType == 'remove'
          //                 ? double.parse(state.confirmRideDetails!.userWalletAmount.replaceAll(',', '')) >=
          //                         ((double.parse(state.confirmRideDetails!.fareCharges.replaceAll(',', '')) +
          //                                 double.parse(state
          //                                     .confirmRideDetails!.otherTax
          //                                     .replaceAll(',', ''))) -
          //                             double.parse(state
          //                                 .confirmRideDetails!.tipAmount
          //                                 .replaceAll(',', '')))
          //                     ? 'no'
          //                     : 'yes'
          //                 : double.parse(state.confirmRideDetails!.userWalletAmount.replaceAll(',', '')) >=
          //                         double.parse(
          //                             state.confirmRideDetails!.grandTotal.replaceAll(',', ''))
          //                     ? 'no'
          //                     : 'yes'
          //         : 'no',
          // isWalletChecked: paymentMode == "COD" ? 'no' : state.isWalletChecked,
          // walletPartPayment: paymentMode == "COD"
          //     ? ''
          //     : tipType == 'add'
          //         ? double.parse(state.confirmRideDetails!.userWalletAmount.replaceAll(',', '')) >= ((double.parse(state.confirmRideDetails!.fareCharges.replaceAll(',', '')) + double.parse(state.confirmRideDetails!.otherTax.replaceAll(',', ''))) + double.parse(tipValue.replaceAll(',', '')))
          //             ? ((double.parse(state.confirmRideDetails!.fareCharges.replaceAll(',', '')) + double.parse(state.confirmRideDetails!.otherTax.replaceAll(',', ''))) + double.parse(tipValue.replaceAll(',', ''))).toStringAsFixed(2)
          //             : state.confirmRideDetails!.userWalletAmount.replaceAll(',', '')
          //         : tipType == 'remove'
          //             ? double.parse(state.confirmRideDetails!.userWalletAmount.replaceAll(',', '')) >= ((double.parse(state.confirmRideDetails!.fareCharges.replaceAll(',', '')) + double.parse(state.confirmRideDetails!.otherTax.replaceAll(',', ''))) - double.parse(state.confirmRideDetails!.tipAmount.replaceAll(',', '')))
          //                 ? (double.parse(state.confirmRideDetails!.fareCharges.replaceAll(',', '')) + double.parse(state.confirmRideDetails!.otherTax.replaceAll(',', ''))).toStringAsFixed(2)
          //                 : state.confirmRideDetails!.userWalletAmount.replaceAll(',', '')
          //             : double.parse(state.confirmRideDetails!.userWalletAmount.replaceAll(',', '')) >= double.parse(state.confirmRideDetails!.grandTotal.replaceAll(',', ''))
          //                 ? state.confirmRideDetails!.grandTotal.replaceAll(',', '')
          //                 : state.confirmRideDetails!.userWalletAmount.replaceAll(',', ''),
          // grandTotal: paymentMode == "COD"
          //     ? ''
          //     : tipType == 'add'
          //         ? double.parse(state.confirmRideDetails!.userWalletAmount.replaceAll(',', '')) >= ((double.parse(state.confirmRideDetails!.fareCharges.replaceAll(',', '')) + double.parse(state.confirmRideDetails!.otherTax.replaceAll(',', ''))) + double.parse(tipValue.replaceAll(',', '')))
          //             ? '0.0'
          //             : (((double.parse(state.confirmRideDetails!.fareCharges.replaceAll(',', '')) + double.parse(state.confirmRideDetails!.otherTax.replaceAll(',', ''))) + double.parse(tipValue.replaceAll(',', ''))) - double.parse(state.confirmRideDetails!.userWalletAmount.replaceAll(',', ''))).toStringAsFixed(2)
          //         : tipType == 'remove'
          //             ? double.parse(state.confirmRideDetails!.userWalletAmount.replaceAll(',', '')) >= (double.parse(state.confirmRideDetails!.fareCharges.replaceAll(',', '')) + double.parse(state.confirmRideDetails!.otherTax.replaceAll(',', '')) - double.parse(state.confirmRideDetails!.tipAmount.replaceAll(',', '')))
          //                 ? '0.0'
          //                 : (double.parse(state.confirmRideDetails!.fareCharges.replaceAll(',', '')) + double.parse(state.confirmRideDetails!.otherTax.replaceAll(',', '')) - double.parse(state.confirmRideDetails!.userWalletAmount.replaceAll(',', ''))).toStringAsFixed(2)
          //             : double.parse(state.confirmRideDetails!.userWalletAmount.replaceAll(',', '')) >= double.parse(state.confirmRideDetails!.grandTotal.replaceAll(',', ''))
          //                 ? '0.0'
          //                 : (double.parse((state.confirmRideDetails!.grandTotal).replaceAll(',', '')) - double.parse(state.confirmRideDetails!.userWalletAmount.replaceAll(',', ''))).toStringAsFixed(2),
          // couponAmount: appFrom == 'changeDrop'
          //     ? ''
          //     : paymentMode != "COD"
          //         ? ''
          //         : state.confirmRideDetails!.couponCode != ''
          //             ? state.confirmRideDetails!.couponCodeDiscount
          //             : ''
        );
        print(paymentChange);
        if (paymentChange == 'valid') {
          fetchRideStatus(rideId, payChange: appFrom);
        } else {
          emit(state.copyWith(paymentLoad: false, paymentSuccess: true));
        }
      } else {
        fetchRideStatus(rideId, payChange: appFrom);
      }
    } catch (e) {
      print('e $e');
      emit(state.copyWith(paymentLoad: false, paymentSuccess: true));
    }
  }

  Future<void> sendSos(rideId, type) async {
    try {
      emit(state.copyWith(
        sosLoad: true,
        sosType: type,
      ));
      final sosRequest =
          await RideConfirmRepository().sosSend(rideId: rideId, type: type);
      print(sosRequest);
      emit(state.copyWith(
        sosType: '',
        sosLoad: false,
      ));

      return;
    } catch (e) {
      if (isClosed) {
        return;
      }
      emit(state.copyWith(
        sosLoad: false,
        sosType: '',
      ));
      return;
    }
  }

  void changeTripStatus(id) async {
    bool hasStartedTracking = false;
    if (state.tripStatus == 'Ride Started' && !hasStartedTracking) {
      startLocationTracking();
      hasStartedTracking = true;
    }
    Stream<List<Marker>> markers = fetchMarkersStream();
    final rideDetails = await rideConfirmRepository.fetchConfirmTripDetails(id);
    // Only emit marker changes if the driver has moved significantly
    if (shouldUpdateMarkers(
        double.parse(rideDetails.deliveryLatitude.toString()),
        double.parse(rideDetails.deliveryLongitude.toString()))) {
      emit(state.copyWith(
        deliveryBoyLat: double.parse(rideDetails.deliveryLatitude.toString()),
        deliveryBoyLon: double.parse(rideDetails.deliveryLongitude.toString()),
        confirmMarkers: markers,
      ));
    }
    emit(state.copyWith(
      tripStatus: rideDetails.status,
    ));
    if (rideDetails.destinationLocations.length > 1) {
      // Emit the new ride details
      emit(state.copyWith(confirmRideDetails: rideDetails));

      // Initialize a variable to store the new trip status
      String newTripStatus = '';

      // Iterate through the destination locations
      for (int i = 0; i < rideDetails.destinationLocations.length; i++) {
        if (rideDetails.destinationLocations[i].status == '1') {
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

  bool shouldUpdateMarkers(double newLat, double newLon) {
    double distance = Geolocator.distanceBetween(
      state.deliveryBoyLat,
      state.deliveryBoyLon,
      newLat,
      newLon,
    );

    return distance > 10; // Update only if driver moves more than 10 meters
  }

  void confirmLoadMarkers() async {
    try {
      // Your logic to load markers here
      Stream<List<Marker>> markers = fetchMarkersStream();

      emit(state.copyWith(
        confirmMarkers: markers,
        loadSuccess: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        errorMessage: "Marker issue ${e.toString()}",
      ));
    }
  }

  Stream<List<Marker>> fetchMarkersStream() async* {
    print("herrrr stream");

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
                  .confirmRideDetails!
                  .destinationLocations[
                      state.confirmRideDetails!.destinationLocations.length - 1]
                  .lat),
              double.parse(state
                  .confirmRideDetails!
                  .destinationLocations[
                      state.confirmRideDetails!.destinationLocations.length - 1]
                  .lng),
            ),
            icon: BitmapDescriptor.fromBytes(dropIcon),
            infoWindow: InfoWindow(
                title: state
                    .confirmRideDetails!
                    .destinationLocations[
                        state.confirmRideDetails!.destinationLocations.length -
                            1]
                    .address)),
      );
      final Uint8List pickupIcon =
          await getBytesFromAssets('assets/taxi_user/pickup.png', 35);
      markers.add(
        Marker(
          markerId: const MarkerId("pickup"),
          position: LatLng(
            double.parse(state.confirmRideDetails!.newLocationModel.isChanged ==
                    false
                ? state.confirmRideDetails!.sourceLatitude
                : state.confirmRideDetails!.newLocationModel.newSourceLatitude),
            double.parse(
                state.confirmRideDetails!.newLocationModel.isChanged == false
                    ? state.confirmRideDetails!.sourceLongitude
                    : state.confirmRideDetails!.newLocationModel
                        .newSourceLongitude),
          ),
          icon: BitmapDescriptor.fromBytes(pickupIcon),
          infoWindow: InfoWindow(title: state.confirmRideDetails!.fromLocation),
        ),
      );

      print('Stream ${state.deliveryBoyLat} ${state.deliveryBoyLon}');

      final Uint8List driverIcon =
          await getBytesFromAssets('assets/taxi_user/bike_taxi.png', 65);

      markers.add(
        Marker(
          markerId: const MarkerId("driver"),
          draggable: false,
          position: LatLng(
            state.deliveryBoyLat,
            state.deliveryBoyLon,
          ),
          flat: true,
          zIndex: 2,
          icon: BitmapDescriptor.fromBytes(driverIcon),
          anchor: const Offset(0.5, 0.5),
          infoWindow: InfoWindow(title: state.confirmRideDetails!.fromLocation),
        ),
      );

      if (state.confirmRideDetails!.destinationLocations.length > 1) {
        for (var i = 0;
            i < state.confirmRideDetails!.destinationLocations.length - 1;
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
                    double.parse(
                        state.confirmRideDetails!.destinationLocations[i].lat),
                    double.parse(
                        state.confirmRideDetails!.destinationLocations[i].lng)),
                icon: BitmapDescriptor.fromBytes(markerIcon),
                infoWindow: InfoWindow(title: "Stop ${i + 1}"),
              ));
            }
          }
        }
      }

      yield markers;
      // Wait for a short duration before updating again

      await Future.delayed(const Duration(seconds: 8));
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

  //polyline
  // Add polyline to map

  void _addPolylineToMap(List<LatLng> polylineCoordinates) {
    emit(state.copyWith(
      confirmPolylineCoordinates: polylineCoordinates,
      loadSuccess: true,
    ));
  }

  void confirmLoadPolyline() async {
    print("hereeee");
    try {
      List<LatLng> polylineCoordinates = [];
      if (state.confirmRideDetails!.destinationLocations.length > 1) {
        List<LatLng> segment2 = await _getPolylineCoordinates(
          double.parse(state.confirmRideDetails!.newLocationModel.isChanged ==
                  false
              ? state.confirmRideDetails!.sourceLatitude
              : state.confirmRideDetails!.newLocationModel.newSourceLatitude),
          double.parse(state.confirmRideDetails!.newLocationModel.isChanged ==
                  false
              ? state.confirmRideDetails!.sourceLongitude
              : state.confirmRideDetails!.newLocationModel.newSourceLongitude),
          double.parse(state.confirmRideDetails!.destinationLocations[0].lat),
          double.parse(state.confirmRideDetails!.destinationLocations[0].lng),
        );
        polylineCoordinates.addAll(segment2);

        for (var i = 0;
            i < state.confirmRideDetails!.destinationLocations.length - 1;
            i++) {
          List<LatLng> segment = await _getPolylineCoordinates(
            double.parse(state.confirmRideDetails!.destinationLocations[i].lat),
            double.parse(state.confirmRideDetails!.destinationLocations[i].lng),
            double.parse(
                state.confirmRideDetails!.destinationLocations[i + 1].lat),
            double.parse(
                state.confirmRideDetails!.destinationLocations[i + 1].lng),
          );
          polylineCoordinates.addAll(segment);
        }
      } else {
        print("i am in else");
        List<LatLng> segment1 = await _getPolylineCoordinates(
          double.parse(state.confirmRideDetails!.newLocationModel.isChanged ==
                  false
              ? state.confirmRideDetails!.sourceLatitude
              : state.confirmRideDetails!.newLocationModel.newSourceLatitude),
          double.parse(state.confirmRideDetails!.newLocationModel.isChanged ==
                  false
              ? state.confirmRideDetails!.sourceLongitude
              : state.confirmRideDetails!.newLocationModel.newSourceLongitude),
          double.parse(state.confirmRideDetails!.destinationLocations[0].lat),
          double.parse(state.confirmRideDetails!.destinationLocations[0].lng),
        );
        print("heeeeee");
        polylineCoordinates.addAll(segment1);
      }

      _addPolylineToMap(polylineCoordinates);
    } catch (e) {
      emit(state.copyWith(
        confirmPolylineCoordinates: [],
      ));
    }
  }

  Future<List<LatLng>> _getPolylineCoordinates(double pickupLatitude,
      double pickupLongitude, double dropLatitude, double dropLongitude) async {
    // final poly.PolylineResult result =
    //     await poly.PolylinePoints().getRouteBetweenCoordinates(
    //   googleAPIKey,
    //   poly.PointLatLng(pickupLatitude, pickupLongitude),
    //   poly.PointLatLng(dropLatitude, dropLongitude),
    //   travelMode: poly.TravelMode.driving,
    // );
    final poly.PolylineResult result = await poly.PolylinePoints()
        .getRouteBetweenCoordinates(
            googleApiKey: routeApi,
            request: poly.PolylineRequest(
                origin: poly.PointLatLng(pickupLatitude, pickupLongitude),
                destination: poly.PointLatLng(dropLatitude, dropLongitude),
                mode: poly.TravelMode.driving));

    if (result.points.isNotEmpty) {
      return result.points
          .map((point) => LatLng(point.latitude, point.longitude))
          .toList();
    } else {
      throw Exception("Failed to fetch polyline coordinates");
    }
  }

  Timer? _apiCooldownTimer;
  bool hasDeviated = false;

  void startLocationTracking() async {
    print('startLocationTracking');
    final currentLatLng = LatLng(state.deliveryBoyLat, state.deliveryBoyLon);
    final isOffRoute = await hasDriverDeviated(currentLatLng);

    // if (isOffRoute) {
    //   // Rider deviated, call the API again to get a new route (increase map billing)
    //   print('Rider is off route');
    //   updatePolylineFromMap(currentLatLng);
    // } else {
    //   updatePolylineLocally(currentLatLng);
    // }
    if (isOffRoute &&
        !hasDeviated &&
        (_apiCooldownTimer == null || !_apiCooldownTimer!.isActive)) {
      // Rider is off-route and we haven't already fetched a new polyline recently
      print('Rider is off route');
      hasDeviated = true;

      // Fetch new polyline from the API increase the bill
      updatePolylineFromMap(currentLatLng);

      // Set a cooldown timer to avoid excessive API calls
      _apiCooldownTimer = Timer(const Duration(seconds: 10), () {
        print('Rider inside off route');
        hasDeviated = false; // Allow new API calls after cooldown
      });
    } else {
      // Update the polyline locally if the driver is on-route
      updatePolylineLocally(currentLatLng);
    }
    // polylineUpdateStream().listen((updatedPolyline) {
    //   emit(state.copyWith(confirmPolylineCoordinates: updatedPolyline));
    // });
  }

  // Stream<List<LatLng>> polylineUpdateStream() async* {
  //   while (true) {
  //     final currentLatLng = LatLng(state.deliveryBoyLat, state.deliveryBoyLon);
  //     final isOffRoute = await hasDriverDeviated(currentLatLng);

  //     if (isOffRoute) {
  //       print('Rider is off route');
  //       updatePolylineFromMap(currentLatLng); // API call to fetch new polyline
  //     } else {
  //       updatePolylineLocally(currentLatLng); // Local update of polyline
  //     }

  //     yield List<LatLng>.from(state.confirmPolylineCoordinates);

  //     // Wait before updating again
  //     await Future.delayed(const Duration(seconds: 2));
  //   }
  // }

  Future<bool> hasDriverDeviated(LatLng currentLatLng) async {
    const double deviationThreshold = 50.0;

    LatLng closestPoint = _findClosestPointOnPolyline(
        currentLatLng, state.confirmPolylineCoordinates);
    double distanceToClosestPoint = Geolocator.distanceBetween(
      currentLatLng.latitude,
      currentLatLng.longitude,
      closestPoint.latitude,
      closestPoint.longitude,
    );

    return distanceToClosestPoint > deviationThreshold;
  }

  // Update the polyline locally with new points (no API call)
  // void updatePolylineLocally(LatLng currentLatLng) {
  //   if (state.tripStatus == 'Ride Started') {
  //     // emit(state.copyWith(
  //     //   confirmPolylineCoordinates: [],
  //     // ));
  //     final updatedPolyline =
  //         List<LatLng>.from(state.confirmPolylineCoordinates)
  //           ..add(currentLatLng);
  //     emit(state.copyWith(confirmPolylineCoordinates: updatedPolyline));
  //   }
  // }

  void updatePolylineLocally(LatLng currentLatLng) async {
    try {
      List<LatLng> currentPolyline =
          List<LatLng>.from(state.confirmPolylineCoordinates);

      if (currentPolyline.isEmpty) return;

      LatLng closestPoint =
          _findClosestPointOnPolyline(currentLatLng, currentPolyline);

      List<LatLng> trimmedPolyline =
          _trimPolylineFromClosestPoint(currentPolyline, closestPoint);
      emit(state.copyWith(confirmPolylineCoordinates: trimmedPolyline));
    } catch (e) {
      print("Error updating polyline: $e");
    }
  }

  LatLng _findClosestPointOnPolyline(
      LatLng currentLatLng, List<LatLng> polyline) {
    LatLng closestPoint = polyline.first;
    double shortestDistance = double.infinity;

    for (LatLng point in polyline) {
      double distance = Geolocator.distanceBetween(
        currentLatLng.latitude,
        currentLatLng.longitude,
        point.latitude,
        point.longitude,
      );
      if (distance < shortestDistance) {
        shortestDistance = distance;
        closestPoint = point;
      }
    }
    return closestPoint;
  }

  List<LatLng> _trimPolylineFromClosestPoint(
      List<LatLng> polyline, LatLng closestPoint) {
    int closestPointIndex = polyline.indexOf(closestPoint);

    List<LatLng> trimmedPolyline = polyline.sublist(closestPointIndex);

    return trimmedPolyline;
  }

  void updatePolylineFromMap(LatLng currentLatLng) async {
    try {
      final destinationLatLng = LatLng(
        double.parse(state.confirmRideDetails!.destinationLocations.last.lat),
        double.parse(state.confirmRideDetails!.destinationLocations.last.lng),
      );

      List<LatLng> newSegment = await _getPolylineCoordinates(
        currentLatLng.latitude,
        currentLatLng.longitude,
        destinationLatLng.latitude,
        destinationLatLng.longitude,
      );

      final updatedPolyline =
          List<LatLng>.from(state.confirmPolylineCoordinates)
            ..clear()
            ..addAll(newSegment);

      emit(state.copyWith(confirmPolylineCoordinates: updatedPolyline));
    } catch (e) {
      print("Error updating polyline: $e");
    }
  }
}
