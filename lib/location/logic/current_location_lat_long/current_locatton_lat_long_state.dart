// Define the states for the location

import 'package:willcartfood/location/models/location_address_with_latlong.dart';

abstract class CurrentLocationServiceState {}

class LocationLoading extends CurrentLocationServiceState {}

class LocationLoaded extends CurrentLocationServiceState {
  final double latitude;
  final double longitude;

  final String address;
  final bool? isAddressFeatched;

  LocationLoaded(this.latitude, this.longitude, this.address,
      {this.isAddressFeatched = false});
}

class LocationFetched extends CurrentLocationServiceState {
  final LocationAddressWithLatLngNew location;
  LocationFetched({
    required this.location,
  });
}

class LocationError extends CurrentLocationServiceState {
  final String error;
  final bool locationPermanentDenied;
  LocationError({
    required this.error,
    this.locationPermanentDenied = false,
  });
}
