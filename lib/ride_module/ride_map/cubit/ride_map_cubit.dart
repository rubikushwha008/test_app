import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart' as poly;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';

import '../../../../widgets/theme_toaste.dart';
import '../../book_ride/cubit/select_ride_address_cubit.dart';
import '../model/near_by_riders_model.dart';
import '../repository/ride_map_repository.dart';

part 'ride_map_state.dart';

class RideMapCubit extends Cubit<RideMapState> {
  final RideMapRepository rideMapRepository;

  RideMapCubit(this.rideMapRepository)
      : super(const RideMapState(isLoading: false));

  void initialState() {
    emit(state.copyWith(
        isLoading: false,
        hitRideProceedSucess: false,
        hitRideProceedLoad: false,
        rideConfirmLoader: false,
        rideConfirmSuccessLoader: false,
        errorMessage: '',
        forWhom: 'myself',
        rideDateController: TextEditingController(),
        rideTimeController: TextEditingController(),
        isFuture: 'no'));
  }

  void ridePickDate(BuildContext context) async {
    final startDate = DateTime.now();
    final DateTime? newDate = await showDatePicker(
      context: context,
      initialDate: startDate,
      firstDate: startDate,
      lastDate: DateTime.now().add(const Duration(days: 7)),
    );

    if (newDate != null) {
      // Format the date
      String formattedDate = DateFormat('dd-MM-yyyy').format(newDate);

      // Update the text editing controller for date
      final dateController = TextEditingController(text: formattedDate);

      // Pass the updated date value to the ForPickDateTimeSheet widget
      emit(state.copyWith(rideDateController: dateController));
    }
  }

  // void ridePickTime(BuildContext context) async {
  //   final TimeOfDay? newTime = await showTimePicker(
  //     context: context,
  //     initialTime: TimeOfDay.now(),
  //   );

  //   if (newTime != null) {
  //     // Format the selected time
  //     String formattedTime = rideFormatTime(newTime);

  //     // Update the text editing controller for time
  //     final timeController = TextEditingController(text: formattedTime);

  //     // Pass the updated time value to the ForPickDateTimeSheet widget
  //     emit(state.copyWith(rideTimeController: timeController));
  //   }
  // }

  void ridePickTime(BuildContext context) async {
    final TimeOfDay currentTime = TimeOfDay.now();
    final TimeOfDay? newTime = await showTimePicker(
      context: context,
      initialTime: currentTime,
    );

    if (newTime != null) {
      // Check if the date controller has the current date
      bool isCurrentDate = isDateControllerCurrentDate();

      if (isCurrentDate) {
        // Calculate the minimum allowed time (current time + 15 minutes)
        final now = DateTime.now();
        final minimumAllowedTime =
            TimeOfDay.fromDateTime(now.add(const Duration(minutes: 15)));

        // If the selected time is before the minimum allowed time
        if (newTime.hour < minimumAllowedTime.hour ||
            (newTime.hour == minimumAllowedTime.hour &&
                newTime.minute < minimumAllowedTime.minute)) {
          // Show an error message or handle it accordingly
          ThemeToast.errorToast(
              'Please select a time at least 15 minutes from now');
          return; // Exit the function without updating the state
        }
      }

      // Format the selected time
      String formattedTime = _formatTime(newTime);

      // Update the text editing controller for time
      final timeController = TextEditingController(text: formattedTime);

      // Pass the updated time value to the ForPickDateTimeSheet widget
      emit(state.copyWith(rideTimeController: timeController));
    }
  }

  bool isDateControllerCurrentDate() {
    // Get the selected date from dateController
    DateTime selectedDate =
        DateFormat('dd-MM-yyyy').parse(state.rideDateController!.text);

    // Get current date
    DateTime currentDate = DateTime.now();

    // Check if the selected date is the current date
    return selectedDate.year == currentDate.year &&
        selectedDate.month == currentDate.month &&
        selectedDate.day == currentDate.day;
  }

  String _formatTime(TimeOfDay timeOfDay) {
    String period = timeOfDay.period == DayPeriod.am ? 'AM' : 'PM';
    int hour = timeOfDay.hourOfPeriod;
    String hourStr = (hour % 12).toString().padLeft(2, '0');
    String minuteStr = timeOfDay.minute.toString().padLeft(2, '0');
    return '$hourStr:$minuteStr $period';
  }

  String rideFormatTime(TimeOfDay timeOfDay) {
    String period = timeOfDay.period == DayPeriod.am ? 'AM' : 'PM';
    int hour = timeOfDay.hourOfPeriod;
    String hourStr = (hour % 12).toString().padLeft(2, '0');
    String minuteStr = timeOfDay.minute.toString().padLeft(2, '0');
    return '$hourStr:$minuteStr $period';
  }

  void rideClearDateTime() {
    // Clear both date and time controllers
    state.rideDateController!.clear();
    state.rideTimeController!.clear();
    emit(state.copyWith(
        rideDateController: TextEditingController(),
        rideTimeController: TextEditingController()));
  }

  // void loadMarkers(SelectRideAddressState selectRideAddressState) async {
  //   try {
  //     // Your logic to load markers here
  //     List<Marker> markers = await fetchMarkers(selectRideAddressState);

  //     emit(state.copyWith(
  //       markers: markers,
  //     ));
  //     print(state.isLoading);
  //   } catch (e) {
  //     emit(state.copyWith(errorMessage: "Marker issue ${e.toString()}"));
  //   }
  // }

  Future<Uint8List> getBytesFromAssets(String path, int width) async {
    ByteData data = await rootBundle.load(path);
    ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List(),
        targetWidth: width);
    ui.FrameInfo fi = await codec.getNextFrame();
    return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!
        .buffer
        .asUint8List();
  }

  Future<List<Marker>> fetchMarkers(
      SelectRideAddressState selectRideAddressState) async {
    List<Marker> markers = [];
    if (state.rideMapTrips!.pickUpUserDataModel.userInfo.destinationLatLngAr
            .length >
        1) {
      final Uint8List dropIcon =
          await getBytesFromAssets('assets/taxi_user/drop.png', 45);
      markers.add(
        Marker(
          markerId: const MarkerId("drop"),
          position: LatLng(
            double.parse(state.rideMapTrips!.pickUpUserDataModel.userInfo
                .destinationLatLngAr.last.lat),
            double.parse(state.rideMapTrips!.pickUpUserDataModel.userInfo
                .destinationLatLngAr.last.lng),
          ),
          icon: BitmapDescriptor.fromBytes(dropIcon),
          infoWindow: InfoWindow(
              title: state.rideMapTrips!.pickUpUserDataModel.userInfo
                  .destinationLatLngAr.last.address),
        ),
      );
    } else {
      final Uint8List dropIcon =
          await getBytesFromAssets('assets/taxi_user/drop.png', 45);
      markers.add(
        Marker(
          markerId: const MarkerId("drop"),
          position: LatLng(
            double.parse(state.rideMapTrips!.pickUpUserDataModel.userInfo
                .destinationLatLngAr[0].lat),
            double.parse(state.rideMapTrips!.pickUpUserDataModel.userInfo
                .destinationLatLngAr[0].lng),
          ),
          icon: BitmapDescriptor.fromBytes(dropIcon),
          infoWindow: InfoWindow(
              title: state.rideMapTrips!.pickUpUserDataModel.userInfo
                  .destinationLatLngAr[0].address),
        ),
      );
    }

    final Uint8List pickupIcon =
        await getBytesFromAssets('assets/taxi_user/pickup.png', 35);
    markers.add(
      Marker(
        markerId: const MarkerId("pickup"),
        position: LatLng(
          selectRideAddressState.pickupSelectAddress!.lat,
          selectRideAddressState.pickupSelectAddress!.lng,
        ),
        icon: BitmapDescriptor.fromBytes(pickupIcon),
        infoWindow: InfoWindow(
            title: selectRideAddressState.pickupSelectAddress!.address),
      ),
    );

    for (var i = 0;
        i <
            state.rideMapTrips!.pickUpUserDataModel.deliveryPersonsResults
                .length;
        i++) {
      var deliveryPerson =
          state.rideMapTrips!.pickUpUserDataModel.deliveryPersonsResults[i];
      double lat = double.parse(deliveryPerson.latitude);
      double lng = double.parse(deliveryPerson.longitude);
      LatLng position = LatLng(lat, lng);

      position = addOffset(position, 0.001);

      String? assetPath;
      if ((state.selectedTripType!.cabVehicleNameId ==
              deliveryPerson.cabVehicleNameId) ||
          (state.selectedTripType!.cabVehicleNameId == '1' &&
              deliveryPerson.cabVehicleNameId == '0')) {
        switch (state.selectedTripType!.cabVehicleNameId) {
          case '1':
          case '0':
            assetPath = 'assets/taxi_user/bike.png';
            break;
          case '2':
            assetPath = 'assets/taxi_user/auto.png';
            break;
          case '3':
            assetPath = 'assets/taxi_user/mini.png';
            break;
          case '4':
            assetPath = 'assets/taxi_user/suv.png';
            break;
          default:
            assetPath = null;
        }

        if (assetPath != null) {
          final Uint8List? markerIcon = await getBytesFromAssets(assetPath, 75);
          if (markerIcon != null) {
            markers.add(Marker(
              markerId: MarkerId(deliveryPerson.id),
              position: position,
              icon: BitmapDescriptor.fromBytes(markerIcon),
              infoWindow: InfoWindow(title: deliveryPerson.personName),
            ));
          }
        }
      }
    }

    return markers;
  }

  LatLng addOffset(LatLng original, double offset) {
    final Random random = Random();
    double latOffset = offset *
        (random.nextDouble() -
            0.5); // Random offset between -offset/2 and offset/2
    double lngOffset = offset *
        (random.nextDouble() -
            0.5); // Random offset between -offset/2 and offset/2
    return LatLng(
        original.latitude + latOffset, original.longitude + lngOffset);
  }

  void loadPolyline(SelectRideAddressState selectRideAddress) async {
    try {
      List<LatLng> polylineCoordinates = [];
      List<Marker> markers = await fetchMarkers(selectRideAddress);
      if (state.rideMapTrips!.pickUpUserDataModel.userInfo.destinationLatLngAr
              .length >
          1) {
        List<LatLng> segment2 = await _getPolylineCoordinates(
          selectRideAddress.pickupSelectAddress!.lat,
          selectRideAddress.pickupSelectAddress!.lng,
          double.parse(state.rideMapTrips!.pickUpUserDataModel.userInfo
              .destinationLatLngAr[0].lat),
          double.parse(state.rideMapTrips!.pickUpUserDataModel.userInfo
              .destinationLatLngAr[0].lng),
        );
        polylineCoordinates.addAll(segment2);
        for (var i = 0;
            i <
                state.rideMapTrips!.pickUpUserDataModel.userInfo
                        .destinationLatLngAr.length -
                    1;
            i++) {
          List<LatLng> segment = await _getPolylineCoordinates(
            double.parse(state.rideMapTrips!.pickUpUserDataModel.userInfo
                .destinationLatLngAr[i].lat),
            double.parse(state.rideMapTrips!.pickUpUserDataModel.userInfo
                .destinationLatLngAr[i].lng),
            double.parse(state.rideMapTrips!.pickUpUserDataModel.userInfo
                .destinationLatLngAr[i + 1].lat),
            double.parse(state.rideMapTrips!.pickUpUserDataModel.userInfo
                .destinationLatLngAr[i + 1].lng),
          );
          polylineCoordinates.addAll(segment);
          // Add marker for destination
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
                    double.parse(state.rideMapTrips!.pickUpUserDataModel
                        .userInfo.destinationLatLngAr[i].lat),
                    double.parse(state.rideMapTrips!.pickUpUserDataModel
                        .userInfo.destinationLatLngAr[i].lng)),
                icon: BitmapDescriptor.fromBytes(markerIcon),
                infoWindow: InfoWindow(title: "Stop ${i + 1}"),
              ));
            }
          }
        }
      } else {
        List<LatLng> segment1 = await _getPolylineCoordinates(
          selectRideAddress.pickupSelectAddress!.lat,
          selectRideAddress.pickupSelectAddress!.lng,
          double.parse(state.rideMapTrips!.pickUpUserDataModel.userInfo
              .destinationLatLngAr[0].lat),
          double.parse(state.rideMapTrips!.pickUpUserDataModel.userInfo
              .destinationLatLngAr[0].lng),
        );
        polylineCoordinates.addAll(segment1);
      }
      emit(state.copyWith(
          polylineCoordinates: polylineCoordinates, markers: markers));

      // Update state with concatenated polyline
      // _addPolylineToMap(polylineCoordinates);
    } catch (e) {
      emit(state.copyWith(polylineCoordinates: []));
    }
  }

  Future<List<LatLng>> _getPolylineCoordinates(double pickupLatitude,
      double pickupLongitude, double dropLatitude, double dropLongitude) async {
    try {
      final poly.PolylineResult result = await poly.PolylinePoints()
          .getRouteBetweenCoordinates(
              googleApiKey: Platform.isAndroid ? routeApi : routeApi,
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
    } catch (e) {
      print("poly error $e");
      throw Exception("Failed to fetch polyline coordinates");
    }
  }

  void setTripType(
      {required AvailableVehicleModel type,
      required SelectRideAddressState selectRideAddressState}) {
    print(type);
    final updatedState =
        state.copyWith(selectedTripType: type, hitRideProceedSucess: false);
    emit(updatedState);
    loadPolyline(selectRideAddressState);
  }

  Future<void> fetchRideMapTrips(
      {bool isLoading = true, selectRideAddressState}) async {
    try {
      print("hhhhhh");
      emit(state.copyWith(
          isLoading: true,
          hitRideProceedLoad: true,
          tripSuccessLoaded: false,
          hitRideProceedSucess: false));
      final rideMapTrips =
          await rideMapRepository.fetchRideMapTrips(selectRideAddressState);
      print(rideMapTrips);
      emit(state.copyWith(
          isLoading: false,
          tripSuccessLoaded: true,
          rideMapTrips: rideMapTrips,
          hitRideProceedSucess: true,
          hitRideProceedLoad: false,
          selectedTripType:
              rideMapTrips.pickUpUserDataModel.availableVehicles.isNotEmpty
                  ? rideMapTrips.pickUpUserDataModel.availableVehicles[0]
                  : null));
      if (rideMapTrips.errCode == 'valid') {
        loadPolyline(selectRideAddressState);
      }
    } catch (e) {
      emit(state.copyWith(errorMessage: "Api Issue: ${e.toString()}"));
    }
  }

  setForWhom(type, name, mobile) {
    final nameController = TextEditingController(text: name);
    final mobileController = TextEditingController(text: mobile);
    emit(state.copyWith(
        forWhom: type,
        forWhomName: nameController,
        forWhomMobile: mobileController));
  }

  setScheduleType(
      {rideMapState,
      rideCouponState,
      scheduleType,
      grandTotal,
      walletAmount,
      walletChecked}) {
    print(scheduleType);
    confirmRide(
        rideMapState: rideMapState,
        rideCouponState: rideCouponState,
        scheduleType: scheduleType,
        grandTotal: grandTotal,
        walletAmount: walletAmount,
        walletChecked: walletChecked);
  }

  void setFutureTrip(String value) {
    emit(state.copyWith(
      isFuture: value,
      rideConfirmLoader: true,
    ));
  }

  Future<void> confirmRide(
      {rideMapState,
      rideCouponState,
      scheduleType,
      grandTotal,
      walletAmount,
      walletChecked}) async {
    try {
      print("confirm rideee");
      emit(state.copyWith(
        errorMessage: '',
        rideConfirmLoader: true,
        rideConfirmSuccessLoader: false,
      ));
      print(scheduleType);
      final rideMapTrips = await rideMapRepository.confirmRideMapTrips(
          rideMapState,
          rideCouponState,
          scheduleType,
          grandTotal,
          walletAmount,
          walletChecked);
      print(rideMapTrips);
      emit(state.copyWith(
          confirmMessage: rideMapTrips['message'],
          errorMessage: '',
          rideConfirmLoader: false,
          rideConfirmSuccessLoader: true,
          rideId: rideMapTrips['ride_id'].toString()));
    } catch (e) {
      emit(state.copyWith(
          errorMessage: "Api Issue: ${e.toString()}",
          rideConfirmLoader: false));
    }
  }

  void resetState() {
    emit(state.copyWith());
  }

  setFromHome() {}
}
