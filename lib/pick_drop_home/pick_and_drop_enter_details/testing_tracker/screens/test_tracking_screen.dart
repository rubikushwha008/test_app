

import 'dart:async';
import 'dart:math' as math;

import 'package:animated_marker/animated_marker.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TrackingScreenTest extends StatefulWidget {
  const TrackingScreenTest({super.key});

  @override
  State<TrackingScreenTest> createState() => TrackingState();
}

class TrackingState extends State<TrackingScreenTest> {
  // final Completer<GoogleMapController> _controller =
  //     Completer<GoogleMapController>();
  double bearingValue = 0;
  GoogleMap? map;
  GoogleMapController? _controller;
  var i = 0;
  final listOfLatLong = [
    const LatLng(26.905155, 75.778252),
    const LatLng(26.905020, 75.778228),
    const LatLng(26.904884, 75.778196),
    const LatLng(26.904727, 75.778160),
    const LatLng(26.904619, 75.778126),
    const LatLng(26.904505, 75.778111),
    const LatLng(26.904385, 75.778070),
    const LatLng(26.904276, 75.778036),
    const LatLng(26.904144, 75.777998),
    const LatLng(26.904016, 75.777955),
    const LatLng(26.903802, 75.777913),
    const LatLng(26.903634, 75.777850),
    const LatLng(26.903512, 75.777817),
    const LatLng(26.903382, 75.777783),
    const LatLng(26.903289, 75.777928),
    const LatLng(26.903229, 75.778082),
    const LatLng(26.903185, 75.778233),
    const LatLng(26.903115, 75.778469),
    const LatLng(26.902923, 75.778420),
    const LatLng(26.902744, 75.778124),
    const LatLng(26.902633, 75.777980),
    const LatLng(26.902514, 75.777983),
    const LatLng(26.902421, 75.778059),
    const LatLng(26.902281, 75.778153),
    const LatLng(26.902191, 75.778012),
    const LatLng(26.902101, 75.777843),
    const LatLng(26.902250, 75.777728),
    const LatLng(26.902436, 75.777594),
  ];
  final ValueNotifier<double> zoom = ValueNotifier<double>(19);
  final ValueNotifier<bool> _addedNotifier = ValueNotifier<bool>(false);

  @override
  void initState() {
    _startTimer();
    BitmapDescriptor.fromAssetImage(
            ImageConfiguration.empty, 'assets/pick_and_drop/pindriver15.png')
        .then((value) => {markerIcon = value});
    super.initState();
  }

  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(26.905155, 75.778252),
    zoom: 18.4746,
  );

  static const CameraPosition _kLake = CameraPosition(
      bearing: 192.8334901395799,
      target: LatLng(26.905155, 75.778252),
      tilt: 59.440717697143555,
      zoom: 19.151926040649414);

  var streamController = StreamController<LatLng>();
  BitmapDescriptor? markerIcon;
  Marker? marker;

  @override
  void dispose() {
    _controller?.dispose();
    zoom.dispose();
    _addedNotifier.dispose();

    super.dispose();
  }

  // AIzaSyD4lhyRTKK_jidJykSXhWRxui5r0U0ohHk
  @override
  Widget build(BuildContext context) {
    streamController.add(listOfLatLong[i++]);

    return Scaffold(
        appBar: AppBar(
          title: ElevatedButton(
            child: const Text("change"),
            onPressed: () {
              if (i >= listOfLatLong.length - 1) {
                i = 0;
              }
              streamController.add(listOfLatLong[i++]);
            },
          ),
        ),
        body: StreamBuilder<LatLng>(
            stream: streamController.stream,
            builder: (context, snapshot) {
              var newMarker = Marker(
                  markerId: const MarkerId('uniqueMarkerId'),
                  position: snapshot.data!,
                  rotation: bearingValue,
                  flat: true,
                  infoWindow: const InfoWindow(title: 'Animated Marker'),
                  icon: markerIcon!);

              if (marker != null) {
                bearingValue = bearingBetweenLocations(
                    newMarker.position, marker!.position);
              }
              marker = newMarker.copyWith(rotationParam: bearingValue);

              // var bearing = bearingBetweenLocations(
              //       marker!.position, snapshot.requireData);
              //   rotateMarker(bearing);
              _controller
                  ?.animateCamera(CameraUpdate.newLatLng(snapshot.requireData));
              return AnimatedMarker(
                animatedMarkers: {marker!},
                duration: const Duration(seconds: 3),
                builder: (context, animatedMarkers) {
                  return GoogleMap(
                    markers: animatedMarkers,
                    onCameraMove: (position) async {
                      zoom.value = position.zoom;
                    },

                    mapType: MapType.normal,
                    // markers: _markers.toSet(),
                    initialCameraPosition: CameraPosition(
                      target: snapshot.requireData,
                      zoom: 18.4746,
                    ),
                    onMapCreated: (GoogleMapController controller) {
                      if (_controller == null) {
                        _controller = controller;
                        _addedNotifier.value = true;
                      }
                    },
                  );
                },
              );
            }));
  }

  void _startTimer() {
    Timer.periodic(const Duration(milliseconds: 3000), (_) {
      if (i >= listOfLatLong.length - 2) {
        i = 0;
      }
      streamController.add(listOfLatLong[i++]);
    });
  }

  double bearingBetweenLocations(LatLng latLng1, LatLng latLng2) {
    final lat1 = latLng1.latitude;
    final lng1 = latLng1.longitude;
    final lat2 = latLng2.latitude;
    final lng2 = latLng2.longitude;

    final fLat = degreeToRadians(lat1);
    final fLong = degreeToRadians(lng1);
    final tLat = degreeToRadians(lat2);
    final tLong = degreeToRadians(lng2);

    final dLon = tLong - fLong;
    final degree = radiansToDegree(math.atan2(
        math.sin(dLon) * math.cos(tLat),
        math.cos(fLat) * math.sin(tLat) -
            math.sin(fLat) * math.cos(tLat) * math.cos(dLon)));

    return degree >= 0 ? degree : degree + 360;
  }

  double degreeToRadians(double latLong) {
    return math.pi * latLong / 180.0;
  }

  double radiansToDegree(double latLong) {
    return latLong * 180.0 / math.pi;
  }
}













// import 'dart:async';

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

// import '../logic/pick_drop_details/pick_drop_confirm_ride/cubit/pick_drop_confirm_ride_cubit.dart';

// class TrackingTestingScreen extends StatefulWidget {
//   final String? rideId;
//   const TrackingTestingScreen({super.key, required this.rideId});

//   @override
//   State<TrackingTestingScreen> createState() => _TrackingTestingScreenState();
// }

// class _TrackingTestingScreenState extends State<TrackingTestingScreen> {
//   Timer? _timer;

//   @override
//   void initState() {
//     context
//         .read<PickDropConfirmRideCubit>()
//         .fetchPickDropRideStatus(widget.rideId.toString());
//     tripStatusTimer();
//     super.initState();
//   }

//   void tripStatusTimer() {
//     // Start a periodic timer to call fetchConfirmTripDetails every 2 seconds
//     _timer?.cancel(); // Cancel previous timer if exists
//     _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
//       context
//           .read<PickDropConfirmRideCubit>()
//           .changeTripStatus(widget.rideId.toString());
//     });
//   }

  

//   @override
//   Widget build(BuildContext context) {
//     return  Scaffold(
//       body: BlocBuilder<PickDropConfirmRideCubit, PickDropConfirmRideState>(
//         builder: (context, pickDropConfirmRideState) {
//           return StreamBuilder<List<Marker>>(
//             stream: pickDropConfirmRideState.confirmMarkersStream,
//             builder: (context, snapshot) {
//               if (snapshot.hasData) {
//                 final List<Marker> markers = snapshot.data!;
//                 return GoogleMap(
//                   mapType: MapType.normal,
//                   zoomControlsEnabled: false,
//                   initialCameraPosition: CameraPosition(
//                     target: LatLng(
//                         double.parse(pickDropConfirmRideState
//                             .pickUPRideConfirmDataModel!.sourceLatitude),
//                         double.parse(pickDropConfirmRideState
//                             .pickUPRideConfirmDataModel!.sourceLongitude)),
//                     zoom: 15.0,
//                   ),
//                   // Other properties...
//                   markers: markers.toSet(),
//                   polylines: pickDropConfirmRideState
//                           .confirmPolylineCoordinates.isNotEmpty
//                       ? {
//                           Polyline(
//                             startCap: Cap.roundCap,
//                             endCap: Cap.roundCap,
//                             width: 4,
//                             color: Colors.black,
//                             polylineId: const PolylineId('polyline'),
//                             points: pickDropConfirmRideState
//                                 .confirmPolylineCoordinates,
//                           ),
//                         }
//                       : {},
//                        onMapCreated: (GoogleMapController controller) {
//                     pickDropConfirmRideState.controllers.complete(controller);
//                   },

//                   // Other properties...
//                 );
//               } else if (snapshot.hasError) {
//                 // Handle error
//                 return Text('Error: ${snapshot.error}');
//               } else {
//                 // Show loading indicator or default map
//                 return const CircularProgressIndicator();
//               }
//             },
//           );
//         },
//       ),
//     );
//   }
// }
