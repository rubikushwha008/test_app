import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../utility/api_manager/config/env/env.dart';
import '../repository/location_service.dart';

part 'ride_polyline_state.dart';

class RidePolylineCubit extends Cubit<RidePolylineState> {
  final LocationService _locationService;
  List<LatLng> _originalPolyline; // Store the original polyline
  final double deviationThreshold = 100.0; // Threshold for deviation in meters
  RidePolylineCubit(this._locationService)
      : _originalPolyline = [],
        super(RidePolylineState(polylineCoordinates: []));

  // Fetch the initial polyline from Google Directions API
  Future<void> fetchInitialPolyline(String origin, String destination) async {
    emit(state.copyWith(isLoading: true));
    try {
      final polyline = await fetchPolylineFromGoogle(origin, destination);
      _originalPolyline = polyline; // Store the original polyline
      emit(state.copyWith(polylineCoordinates: polyline, isLoading: false));

      // Start listening to location changes after fetching the initial route
      _startLocationTracking();
    } catch (error) {
      emit(state.copyWith(errorMessage: error.toString(), isLoading: false));
    }
  }

  // Start listening to location updates
  void _startLocationTracking() {
    _locationService.getPositionStream().listen((position) async {
      final currentLatLng = LatLng(position.latitude, position.longitude);

      // Check if the riders deviates from the original route
      final isOffRoute = await _hasDriverDeviated(currentLatLng);

      if (isOffRoute) {
        // Rider deviated, call the API again once to get a new route
        await fetchInitialPolyline(
            "${position.latitude},${position.longitude}", "destination");
      } else {
        // If no deviation, update the polyline locally
        _updatePolylineLocally(currentLatLng);
      }
    });
  }

  // Function to check if the driver has deviated from the route
  Future<bool> _hasDriverDeviated(LatLng currentLatLng) async {
    LatLng? nearestPoint = _findNearestPointOnPolyline(currentLatLng);
    if (nearestPoint == null) return true;

    // Calculate the distance between the current location and the nearest point
    final distanceToPolyline = Geolocator.distanceBetween(
      currentLatLng.latitude,
      currentLatLng.longitude,
      nearestPoint.latitude,
      nearestPoint.longitude,
    );

    return distanceToPolyline > deviationThreshold;
  }

  // Find the nearest point on the polyline
  LatLng? _findNearestPointOnPolyline(LatLng currentLatLng) {
    LatLng? nearestPoint;
    double minDistance = double.infinity;

    for (var point in _originalPolyline) {
      final distance = Geolocator.distanceBetween(
        currentLatLng.latitude,
        currentLatLng.longitude,
        point.latitude,
        point.longitude,
      );

      if (distance < minDistance) {
        minDistance = distance;
        nearestPoint = point;
      }
    }

    return nearestPoint;
  }

  // Update the polyline locally with new points (no API call)
  void _updatePolylineLocally(LatLng currentLatLng) {
    final updatedPolyline = List<LatLng>.from(state.polylineCoordinates)
      ..add(currentLatLng);
    emit(state.copyWith(polylineCoordinates: updatedPolyline));
  }

  Future<List<LatLng>> fetchPolylineFromGoogle(
      String origin, String destination) async {
    final response = await Dio().get(
      'https://maps.googleapis.com/maps/api/directions/json',
      queryParameters: {
        'origin': origin,
        'destination': destination,
        'key': googleAPIKey,
      },
    );

    if (response.statusCode == 200) {
      final points = response.data['routes'][0]['overview_polyline']['points'];
      return decodePolyline(points);
    } else {
      throw Exception('Failed to fetch polyline');
    }
  }

  List<LatLng> decodePolyline(String encoded) {
    List<LatLng> polyline = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;

      polyline.add(LatLng(lat / 1E5, lng / 1E5));
    }
    return polyline;
  }
}
