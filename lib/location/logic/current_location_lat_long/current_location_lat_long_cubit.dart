// Define the cubit
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:willcartfood/location/logic/current_location_lat_long/current_locatton_lat_long_state.dart';
import 'package:willcartfood/location/models/location_address_with_latlong.dart';
import 'package:willcartfood/location/repository/location_repository.dart';
import 'package:willcartfood/utility/common/helper/custom_exception.dart';

class CurrentLocationServiceCubit extends Cubit<CurrentLocationServiceState> {
  CurrentLocationServiceCubit() : super(LocationLoading());

  Future<LocationAddressWithLatLngNew?> locationFetchByDeviceGPS() async {
    try {
      await HapticFeedback.lightImpact();
      emit(LocationLoading());
      final location =
          await LocationServiceRepository().fetchAddressByGPSPosition();
      renderLocationCurrent(location: location, isAddressFeatched: true);

      return location;
    } catch (e) {
      if (e is LocationPermissionDeniedForeverException) {
        emit(LocationError(error: e.toString(), locationPermanentDenied: true));
      } else {
        Fluttertoast.showToast(msg: e.toString());
        emit(LocationError(error: e.toString()));
      }
    }
    return null;
  }

  // Function to get the current location
  Future<void> getLocation() async {
    try {
      emit(LocationLoading());

      // Check and request location permissions
      // if (await _checkLocationPermission()) {
      // Position position = await Geolocator.getCurrentPosition(
      //     desiredAccuracy: LocationAccuracy.high);

      final location =
          await LocationServiceRepository().fetchAddressByGPSPosition();

      emit(LocationLoaded(
          location.latitude, location.longitude, location.address,
          isAddressFeatched: true));

      // } else {
      //   throw Exception("Location permission denied by the user.");
      // }
    } catch (e) {
      // emit(LocationError(error: "Failed to fetch location: $e"));
      print('Hello Catch Location');
      await Geolocator.openLocationSettings();
      emit(LocationError(error: e.toString()));

      if (e is LocationPermissionDeniedForeverException) {
        print('LocationPermissionDeniedForeverException');

        emit(LocationError(error: e.toString(), locationPermanentDenied: true));
      } else {
        Fluttertoast.showToast(msg: e.toString());
        emit(LocationError(error: e.toString()));
      }
    }
  }

  // Function to check and request location permissions
  // Future<bool> _checkLocationPermission() async {
  //   PermissionStatus permission = await Permission.location.reques t();
  //   return permission == PermissionStatus.granted;
  // }

  Future<LocationAddressWithLatLngNew?> getLocationByPlaceId(
      {required String placeId,
      bool emitLocation = true,
      required String title}) async {
    try {
      if (emitLocation) {
        emit(LocationLoading());
      }
      // final location = await makeIsolateApiCallWithInternetCheck(
      //     LocationServiceRepository().fetchLocationByPlaceId, placeId);

      final location = await LocationServiceRepository()
          .fetchLocationByPlaceId(title, placeId);

      if (emitLocation) {
        renderLocation(location: location);
      }
      return location;
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
      emit(LocationError(error: e.toString()));

      return null;
    }
  }

  void renderLocation({required LocationAddressWithLatLngNew location}) {
    emit(LocationLoading());
    emit(LocationFetched(location: location));
  }

  void renderLocationCurrent(
      {required LocationAddressWithLatLngNew location,
      required bool isAddressFeatched}) {
    emit(LocationLoading());
    emit(LocationFetched(location: location));
    emit(LocationLoaded(location.latitude, location.longitude, location.address,
        isAddressFeatched: isAddressFeatched));
  }
}
