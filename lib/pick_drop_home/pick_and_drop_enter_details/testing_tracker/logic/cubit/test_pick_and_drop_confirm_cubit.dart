import 'dart:async';
import 'dart:math' as math;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../../../../utility/api_manager/config/env/env.dart';
import '../../../models/pick_up_confirm_ride_details_data_model.dart';
import '../../../repository/pick_drop_ride_confirm_repository.dart';

part 'test_pick_and_drop_confirm_state.dart';

class TestPickAndDropConfirmCubit extends Cubit<TestPickAndDropConfirmState> {
  final PickDropRideConfirmRepository pickDropRideConfirmRepository;

  TestPickAndDropConfirmCubit(this.pickDropRideConfirmRepository)
      : super(const TestPickAndDropConfirmState(i: 0));

  Future<void> fetchPickDropRideStatus(String rideId) async {
    try {
      emit(state.copyWith(loadSuccess: false, dataLoaing: true));
      final pickUPRideConfirmDataModel = await pickDropRideConfirmRepository
          .fetchpickAndDropConfirmTripDetails(rideId);
      print("Fetch${pickUPRideConfirmDataModel.status}");

      emit(state.copyWith(
        pickUPRideConfirmDataModel: pickUPRideConfirmDataModel,
        loadSuccess: true,
        deliveryBoyLat: double.parse(
            pickUPRideConfirmDataModel.deliveryLatitude.toString()),
        deliveryBoyLon: double.parse(
            pickUPRideConfirmDataModel.deliveryLongitude.toString()),
      ));
      addPolyline();

      /// getAddressLatLng();
    } catch (e) {
      print('ERRORRRRRR $e');
    }
  }

  var streamController = StreamController<LatLng>();

  List<LatLng> listOfLatLong = [];

  void getLocationListFromFirestore(String driverId) {
    FirebaseFirestore.instance
        .collection('driver_info')
        .doc(driverId)
        .snapshots()
        .listen((docSnapshot) {
      if (docSnapshot.exists) {
        List<dynamic> locationList = docSnapshot.data()!['locationList'];

        listOfLatLong = locationList
            .map((location) => LatLng(
                location['driver_latitude'], location['driver_longitude']))
            .toList();
        print("Stream Length ${listOfLatLong.length}");
      } else {
        print('Document does not exist');
      }
    });
  }

  Future<void> addPolyline() async {
    try {
      polylineCoordinates = await getPolylineCoordinates(
          double.parse(state.pickUPRideConfirmDataModel!.sourceLatitude),
          double.parse(state.pickUPRideConfirmDataModel!.sourceLongitude),
          double.parse(state
              .pickUPRideConfirmDataModel!.pickUpDestinationLocation[0].lat),
          double.parse(state
              .pickUPRideConfirmDataModel!.pickUpDestinationLocation[0].lng));

      final LatLng dropLocation = LatLng(
          double.parse(state
              .pickUPRideConfirmDataModel!.pickUpDestinationLocation[0].lat),
          double.parse(state
              .pickUPRideConfirmDataModel!.pickUpDestinationLocation[0].lng));
    } catch (e) {
      print('Error fetching polyline coordinates: $e');
    }
  }

  Future<List<LatLng>> getPolylineCoordinates(double pickupLatitude,
      double pickupLongitude, double dropLatitude, double dropLongitude) async {
    /* final PolylineResult result =
        await PolylinePoints().getRouteBetweenCoordinates(
      googleAPIKey, // Replace with your own Google Maps API key
      PointLatLng(pickupLatitude, pickupLongitude),
      PointLatLng(dropLatitude, dropLongitude),
      travelMode: TravelMode.driving,
    );*/
    final PolylineResult result = await PolylinePoints()
        .getRouteBetweenCoordinates(
            googleApiKey: routeApi,
            request: PolylineRequest(
                origin: PointLatLng(pickupLatitude, pickupLongitude),
                destination: PointLatLng(dropLatitude, dropLongitude),
                mode: TravelMode.driving));
    if (result.points.isNotEmpty) {
      return result.points
          .map((point) => LatLng(point.latitude, point.longitude))
          .toList();
    } else {
      throw Exception("Failed to fetch polyline coordinates");
    }
  }

  double bearingValue = 0;
  BitmapDescriptor? markerIcon;
  Marker? marker;

  List<LatLng> polylineCoordinates = [];
}
