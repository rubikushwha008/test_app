import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/services.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart' as poly;
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../utility/api_manager/config/env/env.dart';
import '../../model/delivery_boy_tracking_model.dart';
import '../../repository/DriverTrackingRepository.dart';

part 'delivery_boy_tracking_state.dart';

class DeliveryBoyTrackingCubit extends Cubit<DeliveryBoyTrackingState> {
  DriverTrackingRepository driverTrackingRepository;
  DeliveryBoyTrackingCubit(this.driverTrackingRepository)
      : super(_initialState());

  static DeliveryBoyTrackingState _initialState() {
    // Initialize the stream with an empty list of markers or provide your initial markers here
    final Stream<List<Marker>> initialMarkerStream = Stream.value([]);

    return DeliveryBoyTrackingState(
      confirmMarkers: initialMarkerStream,
      // Provide other initial values for your state properties
    );
  }

  Future<void> fetchDeliveryBoyStatus(refId) async {
    print('WOW');
    Stream<List<Marker>> markers = fetchMarkersStream();

    try {
      emit(state.copyWith(dataLoading: true, errorMessage: ''));
      final deliveryBoyTrackingModel =
          await driverTrackingRepository.loadDriverLocationData(refId: refId);
      print('UUUUUUUUUUUUUU');
      print(deliveryBoyTrackingModel.deliveryboyLocation.latitude);

      emit(state.copyWith(
        deliveryBoyTrackingModel: deliveryBoyTrackingModel,
        confirmMarkers: markers,
        deliveryBoyLat:
            double.parse(deliveryBoyTrackingModel.deliveryboyLocation.latitude),
        deliveryBoyLon: double.parse(
            deliveryBoyTrackingModel.deliveryboyLocation.longitude),
      ));

      confirmLoadMarkers();

      confirmLoadPolyline();

      // getAddressLatLng();
    } catch (e) {
      emit(state.copyWith(
        errorMessage: "Api Issue: ${e.toString()}",
      ));
    }
  }

  void confirmLoadMarkers() async {
    try {
      // Your logic to load markers here
      Stream<List<Marker>> markers = fetchMarkersStream();

      emit(state.copyWith(
        confirmMarkers: markers,
        loadSucess: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        errorMessage: "Marker issue ${e.toString()}",
      ));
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

  Stream<List<Marker>> fetchMarkersStream() async* {
    while (true) {
      // Your logic to fetch markers and update their positions
      List<Marker> markers = [];

      final Uint8List pickupIcon =
          await getBytesFromAssets('assets/taxi_user/pickup.png', 35);
      markers.add(
        Marker(
          markerId: const MarkerId("pickup"),
          position: LatLng(
            double.parse(
                state.deliveryBoyTrackingModel!.customerLocation.deliveryLat),
            double.parse(
                state.deliveryBoyTrackingModel!.customerLocation.deliveryLng),
          ),
          icon: BitmapDescriptor.fromBytes(pickupIcon),
        ),
      );

      final Uint8List driverIcon =
          await getBytesFromAssets('assets/pick_and_drop/driverpin.png', 55);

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
        ),
      );
      yield markers;
      // Wait for a short duration before updating again
      await Future.delayed(const Duration(seconds: 5));
    }
  }

  // Add polyline to map
  void _addPolylineToMap(List<LatLng> polylineCoordinates) {
    emit(state.copyWith(
      confirmPolylineCoordinates: polylineCoordinates,
      loadSucess: true,
    ));
  }

  void confirmLoadPolyline() async {
    print("hereeee");
    try {
      List<LatLng> polylineCoordinates = await _getPolylineCoordinates(
        state.deliveryBoyLat!,
        state.deliveryBoyLon!,
        double.parse(
            state.deliveryBoyTrackingModel!.customerLocation.deliveryLat),
        double.parse(
            state.deliveryBoyTrackingModel!.customerLocation.deliveryLng),
      );
      _addPolylineToMap(polylineCoordinates);
    } catch (e) {
      emit(state.copyWith(
        confirmPolylineCoordinates: [],
      ));
    }
  }

  Future<List<LatLng>> _getPolylineCoordinates(double pickupLatitude,
      double pickupLongitude, double dropLatitude, double dropLongitude) async {
    print("Coordinates");
    final poly.PolylineResult result =
        await poly.PolylinePoints().getRouteBetweenCoordinates(
      googleApiKey: Platform.isAndroid ? googleAPIKey : iosGoogleAPIKey,
      request: poly.PolylineRequest(
        origin: poly.PointLatLng(pickupLatitude, pickupLongitude),
        destination: poly.PointLatLng(dropLatitude, dropLongitude), // ✅ FIXED
        mode: poly.TravelMode.driving,
      ),
    );

    if (result.points.isNotEmpty) {
      return result.points
          .map((point) => LatLng(point.latitude, point.longitude))
          .toList();
    } else {
      print("Error fetching polyline: ${result.errorMessage}");
      throw Exception("Failed to fetch polyline coordinates");
    }
  }

  Future<void> changeDeliveryBoyPossition(refId) async {
    print('WOW');
    try {
      emit(state.copyWith(dataLoading: false, errorMessage: ''));

      final deliveryBoyTrackingModel =
          await driverTrackingRepository.loadDriverLocationData(refId: refId);
      emit(state.copyWith(
        deliveryBoyTrackingModel: deliveryBoyTrackingModel,
        deliveryBoyLat:
            double.parse(deliveryBoyTrackingModel.deliveryboyLocation.latitude),
        deliveryBoyLon: double.parse(
            deliveryBoyTrackingModel.deliveryboyLocation.longitude),
      ));
      startLocationTracking();
      // getAddressLatLng();
    } catch (e) {
      emit(state.copyWith(
        errorMessage: "Api Issue: ${e.toString()}",
      ));
    }
  }

  Timer? _apiCooldownTimer;
  bool hasDeviated = false;

  void startLocationTracking() async {
    print('startLocationTracking');
    final currentLatLng = LatLng(state.deliveryBoyLat!, state.deliveryBoyLon!);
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
      print('Update polyline $currentLatLng');
      // Update the polyline locally if the driver is on-route
      updatePolylineLocally(currentLatLng);
    }
    // polylineUpdateStream().listen((updatedPolyline) {
    //   emit(state.copyWith(confirmPolylineCoordinates: updatedPolyline));
    // });
  }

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
          double.parse(
              state.deliveryBoyTrackingModel!.customerLocation.deliveryLat),
          double.parse(
              state.deliveryBoyTrackingModel!.customerLocation.deliveryLng));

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
