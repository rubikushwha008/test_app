import 'dart:io';

import 'package:dio/dio.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:willcartfood/location/models/location_address_with_latlong.dart';
import 'package:willcartfood/location/models/location_by_address_model.dart';
import 'package:willcartfood/location/models/location_by_address_selection_model.dart';
import 'package:willcartfood/location/models/location_by_geocode.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
import 'package:willcartfood/utility/common/helper/custom_exception.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter_google_places_sdk/flutter_google_places_sdk.dart'
    as map;

final places = map.FlutterGooglePlacesSdk(
    Platform.isAndroid ? googleAPIKey : iosGoogleAPIKey);

class LocationServiceRepository {
  final dio = Dio();

  Future<LocationAddressWithLatLngNew> fetchAddressByGPSPosition() async {
    try {
      final position =
          await _fetchDeviceGPSPosition(LocationAccuracy.bestForNavigation);
      return await addressfromPosition(
          latitude: position.latitude, longitude: position.longitude);
    } catch (e) {
      rethrow;
    }
  }

  Future<LocationAddressWithLatLngNew> addressfromPosition({
    required double latitude,
    required double longitude,
  }) async {
    try {
      const String apiKey = "AIzaSyB11D4hfpgHLOAFb_OBc4dimAuSdnUyrSI";
      final String apiUrl =
          "https://maps.googleapis.com/maps/api/geocode/json?latlng=$latitude,$longitude&key=$apiKey";

      // Make an HTTP request using Dio
      Response response = await Dio().get(apiUrl);

      if (response.statusCode == 200) {
        var data = response.data;

        if (data['status'] == 'OK' && data['results'].isNotEmpty) {
          // Extract formatted address from API response
          String formattedAddress = data['results'][0]['formatted_address'];
          formattedAddress = formattedAddress.replaceAllMapped(
            RegExp(r'\b\w+\+\w+\b'), // Regex to match plus code like Q68X+QCC
            (match) => '', // Replace plus code with title
          );

          if (formattedAddress.isNotEmpty && formattedAddress[0] == ',') {
            formattedAddress = formattedAddress.substring(1);
          }
          return LocationAddressWithLatLngNew(
            address: formattedAddress.trim(),
            latitude: latitude,
            longitude: longitude,
          );
        } else {
          throw ("No address found for the provided coordinates.");
        }
      } else {
        throw ("Google Maps API request failed with status: ${response.statusCode}");
      }
    } catch (e) {
      print("ERROR: $e");
      throw ("Unable to fetch data");
    }
  }

  // Future<LocationAddressWithLatLngNew> addressfromPosition({
  //   required double latitude,
  //   required double longitude,
  // }) async {
  //   try {
  //     // Fetch the list of placemarks for the given coordinates
  //     List<Placemark> placemarks =
  //         await placemarkFromCoordinates(latitude, longitude);

  //     if (placemarks.isNotEmpty) {
  //       Placemark place = placemarks.first;
  //       print(place);

  //       // Build the formatted address from placemark data
  //       // String result =
  //       //     "${place.name}, ${place.subLocality}, ${place.locality}, ${place.administrativeArea}, ${place.country}";
  //       // String formattedAddress = result;
  //       // formattedAddress = formattedAddress.replaceAllMapped(
  //       //   RegExp(r'\b\w+\+\w+\b'), // Regex to match plus code like Q68X+QCC
  //       //   (match) => '', // Replace plus code with title
  //       // );

  //       // Trim any leading commas
  //       // if (formattedAddress.isNotEmpty && formattedAddress[0] == ',') {
  //       //   formattedAddress = formattedAddress.substring(1);
  //       // }
  //       String formattedAddress = [
  //         if (place.name != null && place.name!.isNotEmpty) place.name,
  //         if (place.street != null && place.street!.isNotEmpty) place.street,
  //         if (place.subLocality != null && place.subLocality!.isNotEmpty)
  //           place.subLocality,
  //         if (place.locality != null && place.locality!.isNotEmpty)
  //           place.locality,
  //         if (place.subAdministrativeArea != null &&
  //             place.subAdministrativeArea!.isNotEmpty)
  //           place.subAdministrativeArea,
  //         if (place.administrativeArea != null &&
  //             place.administrativeArea!.isNotEmpty)
  //           place.administrativeArea,
  //         if (place.postalCode != null && place.postalCode!.isNotEmpty)
  //           place.postalCode,
  //         if (place.country != null && place.country!.isNotEmpty) place.country,
  //       ].join(", ");

  //       // Trim unwanted spaces or commas
  //       formattedAddress =
  //           formattedAddress.replaceAll(RegExp(r',\s*,+'), ',').trim();

  //       return LocationAddressWithLatLngNew(
  //         address: formattedAddress,
  //         latitude: latitude,
  //         longitude: longitude,
  //       );
  //     } else {
  //       throw ("No address found for the provided coordinates.");
  //     }
  //   } catch (e) {
  //     print("ERROR $e");
  //     throw ("Unable to fetch data");
  //   }
  // }

  Future<LocationAddressWithLatLngNew> fetchAddressByLatLng(
      LatLng latLng) async {
    try {
      const String apiKey = "AIzaSyB11D4hfpgHLOAFb_OBc4dimAuSdnUyrSI";
      final String apiUrl =
          "https://maps.googleapis.com/maps/api/geocode/json?latlng=${latLng.latitude},${latLng.longitude}&key=$apiKey";

      // Make an HTTP request using Dio
      Response response = await Dio().get(apiUrl);

      if (response.statusCode == 200) {
        var data = response.data;

        if (data['status'] == 'OK' && data['results'].isNotEmpty) {
          // Extract formatted address from API response
          String formattedAddress = data['results'][0]['formatted_address'];
          formattedAddress = formattedAddress.replaceAllMapped(
            RegExp(r'\b\w+\+\w+\b'), // Regex to match plus code like Q68X+QCC
            (match) => '', // Replace plus code with title
          );

          if (formattedAddress.isNotEmpty && formattedAddress[0] == ',') {
            formattedAddress = formattedAddress.substring(1);
          }
          return LocationAddressWithLatLngNew(
            address: formattedAddress.trim(),
            latitude: latLng.latitude,
            longitude: latLng.longitude,
          );
        } else {
          throw ("No address found for the provided coordinates.");
        }
      } else {
        throw ("Google Maps API request failed with status: ${response.statusCode}");
      }
    } catch (e) {
      print("ERROR: $e");
      throw ("Unable to fetch data");
    }
  }

  // Future<LocationAddressWithLatLngNew> fetchAddressByLatLng(
  //     LatLng latLng) async {
  //   try {
  //     // Fetch the list of placemarks for the given coordinates
  //     List<Placemark> placemarks =
  //         await placemarkFromCoordinates(latLng.latitude, latLng.longitude);

  //     if (placemarks.isNotEmpty) {
  //       Placemark place = placemarks.first;

  //       // Build the formatted address from placemark data
  //       String result =
  //           "${place.name}, ${place.subLocality}, ${place.locality}, ${place.administrativeArea}, ${place.country}";
  //       String formattedAddress = result;
  //       formattedAddress = formattedAddress.replaceAllMapped(
  //         RegExp(r'\b\w+\+\w+\b'), // Regex to match plus code like Q68X+QCC
  //         (match) => '', // Replace plus code with title
  //       );

  //       // Trim any leading commas
  //       if (formattedAddress.isNotEmpty && formattedAddress[0] == ',') {
  //         formattedAddress = formattedAddress.substring(1);
  //       }
  //       return LocationAddressWithLatLngNew(
  //         address: formattedAddress.trim(),
  //         latitude: latLng.latitude,
  //         longitude: latLng.longitude,
  //       );
  //     } else {
  //       throw ("No address found for the provided coordinates.");
  //     }
  //   } catch (e) {
  //     print("ERROR $e");
  //     throw ("Unable to fetch data");
  //   }
  // }

  Future<Position> _fetchDeviceGPSPosition(
      LocationAccuracy locationAccuracy) async {
    try {
      print('111111111111');
      bool serviceEnabled;
      LocationPermission permission;
      // Test if location services are enabled.
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        print('2222222222');

        // Location services are not enabled don't continue
        // accessing the position and request users of the
        // App to enable the location services.
        //open location setting to enable service
        await Geolocator.openLocationSettings();
        throw ("Retry after enable GPS service");
      } else {
        print('333333333333');

        permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.whileInUse) {
          print('4444444444');

          return await Geolocator.getCurrentPosition(
              desiredAccuracy: locationAccuracy);
        } else {
          print('555555555');

          permission = await Geolocator.requestPermission();
          if (permission == LocationPermission.denied) {
            print('666666666');

            throw ('Location permissions are denied');
          } else if (permission == LocationPermission.deniedForever) {
            print('7777777777');

            // Permissions are denied forever, handle appropriately.
            print('Location deniedForever INside Function');
            throw LocationPermissionDeniedForeverException(
              'Location permission has been permanently denied. Please open the settings to grant the necessary permission.',
            );
          } else if (permission == LocationPermission.whileInUse ||
              permission == LocationPermission.always) {
            print('888888888');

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
            print('999999999');

            if (permission == LocationPermission.always) {
              return await Geolocator.getCurrentPosition(
                  desiredAccuracy: locationAccuracy);
            } else {
              print('99999999');

              throw ('Try again.');
            }
          }
        }
      }
    } catch (e) {
      print('10010010101');

      rethrow;
    }
  }

  Future<List<LocationByAddressModel>> _fetchAddressByQuery({
    required String input,
  }) async {
    final places = map.FlutterGooglePlacesSdk(
        Platform.isAndroid ? googleAPIKey : iosGoogleAPIKey);
    try {
      // Set up location bias or restriction if needed
      // LatLngBounds? locationBias = LatLngBounds(
      //   southwest: LatLng(8.4, 68.7), // Southwest corner of India
      //   northeast: LatLng(37.6, 97.25), // Northeast corner of India
      // );

      final response = await places.findAutocompletePredictions(
        input,
        countries: ['in'], // Restrict to India
        newSessionToken: true, // Generate a new session token
        // locationBias: locationBias, // Optional: Bias results to within India
      );

      if (response.predictions.isNotEmpty) {
        // Map the results to your model
        List<LocationByAddressModel> predictedLocationList =
            response.predictions.map((prediction) {
          return LocationByAddressModel(
            title: prediction.fullText,
            description: prediction.fullText,
            placeId: prediction.placeId,
            reference: prediction.placeId, // Use placeId as reference
          );
        }).toList();

        return predictedLocationList;
      } else {
        throw ("No predictions found");
      }
    } catch (e) {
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

  Future<List<LocationByAddressModel>> getAddressSuggestions(
    String query,
  ) async {
    try {
      List<LocationByAddressModel> addressPredictionList = [];
      if (query.isNotEmpty) {
        print(query);
        addressPredictionList = await _fetchAddressByQuery(input: query);
      }
      return addressPredictionList;
    } catch (e) {
      return [];
    }
  }

  Future<LocationAddressWithLatLngNew> fetchLocationByPlaceId(
    String title,
    String placeId,
  ) async {
    final places = map.FlutterGooglePlacesSdk(
        Platform.isAndroid ? googleAPIKey : iosGoogleAPIKey);
    try {
      final response = await places.fetchPlace(
        placeId,
        fields: [map.PlaceField.Address, map.PlaceField.Location],
      );

      if (response != null && response.place != null) {
        final place = response.place!;

        // Get the formatted address and replace plus codes if needed
        String formattedAddress = place.address ?? '';
        formattedAddress = formattedAddress.replaceAllMapped(
          RegExp(r'\b\w+\+\w+\b'), // Regex to match plus code like Q68X+QCC
          (match) => title, // Replace plus code with title
        );

        // Trim any leading commas
        if (formattedAddress.isNotEmpty && formattedAddress[0] == ',') {
          formattedAddress = formattedAddress.substring(1);
        }

        return LocationAddressWithLatLngNew(
          address: formattedAddress,
          latitude: place.latLng?.lat ?? 0.0,
          longitude: place.latLng?.lng ?? 0.0,
        );
      } else {
        throw ("Unable to fetch data: Place not found or response was null.");
      }
    } catch (e) {
      // Handle exceptions and errors
      throw ("Unable to fetch data: $e");
    }
  }
}
