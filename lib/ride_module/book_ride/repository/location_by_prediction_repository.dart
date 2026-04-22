import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
import 'package:willcartfood/utility/api_manager/helper/custom_exception.dart';
import '../model/location_by_prediction_model.dart';

class LocationByPredictionRepository {
  final dio = Dio();

  Future<SearchAddressDataModel> fetchAddressByGPSPosition() async {
    try {
      final position = await _fetchDeviceGPSPosition(LocationAccuracy.high);
      return await addressfromPosition(
          latitude: position.latitude, longitude: position.longitude);
    } catch (e) {
      rethrow;
    }
  }

  Future<SearchAddressDataModel> addressfromPosition({
    required double latitude,
    required double longitude,
  }) async {
    try {
      // Fetch the list of placemarks for the given coordinates
      List<Placemark> placemarks =
          await placemarkFromCoordinates(latitude, longitude);

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;

        // Build the formatted address from placemark data
        String result =
            "${place.name}, ${place.subLocality}, ${place.locality}, ${place.administrativeArea}, ${place.country}";
        String formattedAddress = result.replaceAllMapped(
          RegExp(r'\b\w+\+\w+\b'), // Regex to match plus code like Q68X+QCC
          (match) => '', // Replace plus code with empty string
        );

        // Trim any leading commas
        if (formattedAddress.isNotEmpty && formattedAddress[0] == ',') {
          formattedAddress = formattedAddress.substring(1);
        }

        return SearchAddressDataModel(
          address: formattedAddress.trim(),
          lat: latitude,
          lng: longitude,
        );
      } else {
        throw ("No address found for the provided coordinates.");
      }
    } catch (e) {
      print("ERROR $e");
      throw ("Unable to fetch data");
    }
  }

  Future<Position> _fetchDeviceGPSPosition(
      LocationAccuracy locationAccuracy) async {
    try {
      bool serviceEnabled;
      LocationPermission permission;
      // Test if location services are enabled.
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        // Location services are not enabled don't continue
        // accessing the position and request users of the
        // App to enable the location services.
        //open location setting to enable service
        await Geolocator.openLocationSettings();
        throw ("Retry after enable GPS service");
      } else {
        permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.whileInUse) {
          return await Geolocator.getCurrentPosition(
              desiredAccuracy: locationAccuracy);
        } else {
          permission = await Geolocator.requestPermission();
          if (permission == LocationPermission.denied) {
            throw ('Location permissions are denied');
          } else if (permission == LocationPermission.deniedForever) {
            // Permissions are denied forever, handle appropriately.

            throw LocationPermissionDeniedForeverException(
              'Location permission has been permanently denied. Please open the settings to grant the necessary permission.',
            );
          } else if (permission == LocationPermission.whileInUse ||
              permission == LocationPermission.always) {
            return await Geolocator.getCurrentPosition(
                desiredAccuracy: locationAccuracy);
            //Uncomment to active Always On permission
            // permission = await Geolocator.requestPermission();
            // if (permission == LocationPermission.always) {
            //   return await Geolocator.getCurrentPosition();
            // }
            // // Permissions are denied forever, handle appropriately.
            // throw ('Set the location permissions to "Always" and restart the application.');
          } else {
            if (permission == LocationPermission.always) {
              return await Geolocator.getCurrentPosition(
                  desiredAccuracy: locationAccuracy);
            } else {
              throw ('Try again.');
            }
          }
        }
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<RideLocationByAddressModel>> getRideAddressSuggestions(
    String query,
  ) async {
    try {
      List<RideLocationByAddressModel> addressPredictionList = [];
      if (query.isNotEmpty) {
        addressPredictionList = await fetchRideAddressByQuery(input: query);
      }
      return addressPredictionList;
    } catch (e) {
      return [];
    }
  }

  Future<List<RideLocationByAddressModel>> fetchRideAddressByQuery(
      {required String input}) async {
    try {
      final apiKey = googleAPIKey;
      final url =
          'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=${Uri.encodeQueryComponent(input)}&key=$apiKey&components=country:in';

      final Response response = await dio.get(url);
      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == 'OK' &&
            (data['predictions'] as List).isNotEmpty) {
          List<RideLocationByAddressModel> locations =
              (data['predictions'] as List).map((prediction) {
            final structured = prediction['structured_formatting'] ?? {};
            final primary =
                structured['main_text'] ?? prediction['description'] ?? '';
            final full = prediction['description'] ?? '';
            final pid = prediction['place_id'] ?? '';
            return RideLocationByAddressModel(
              title: primary,
              description: full,
              placeId: pid,
              reference: pid,
              addressData: SearchAddressDataModel(
                address: full,
                lat: 0.0,
                lng: 0.0,
              ),
            );
          }).toList();

          return locations;
        } else {
          throw ("No predictions found");
        }
      } else {
        throw ("Unable to fetch data");
      }
    } catch (e) {
      print(e);
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        } else {
          throw ("Unable to fetch data");
        }
      } else {
        rethrow;
      }
    }
  }

  Future<SearchAddressDataModel> fetchLocationByPlaceId(
    String placeId,
    String title,
  ) async {
    // Check cache first
    print("place by id");
    try {
      final apiKey = googleAPIKey;
      final url =
          'https://maps.googleapis.com/maps/api/place/details/json?place_id=${Uri.encodeQueryComponent(placeId)}&fields=formatted_address,geometry&key=$apiKey';

      final Response response = await dio.get(url);
      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == 'OK' && data['result'] != null) {
          final result = data['result'];
          String formattedAddress = result['formatted_address'] ?? title;
          if (formattedAddress.isNotEmpty && formattedAddress[0] == ',') {
            formattedAddress = formattedAddress.substring(1);
          }
          final lat = result['geometry']?['location']?['lat'] ?? 0.0;
          final lng = result['geometry']?['location']?['lng'] ?? 0.0;
          return SearchAddressDataModel(
            address: formattedAddress,
            lat: (lat is num) ? lat.toDouble() : 0.0,
            lng: (lng is num) ? lng.toDouble() : 0.0,
          );
        } else {
          throw Exception(
              "Unable to fetch data: Place not found or response was null.");
        }
      } else {
        throw Exception("Unable to fetch data");
      }
    } catch (e) {
      throw Exception("Unable to fetch data: $e");
    }
  }

  Future<LatLng> getLatLngFromAddress(String address) async {
    try {
      List<Location> locations = await locationFromAddress(address);
      if (locations.isNotEmpty) {
        return LatLng(locations.first.latitude, locations.first.longitude);
      } else {
        throw Exception('No location found for the given address');
      }
    } catch (e) {
      throw Exception('Error getting location: $e');
    }
  }
}
