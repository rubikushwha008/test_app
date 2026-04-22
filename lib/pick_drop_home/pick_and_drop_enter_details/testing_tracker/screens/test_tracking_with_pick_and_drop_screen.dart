import 'dart:async';
import 'dart:math' as math;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../../../utility/api_manager/config/env/env.dart';

class TestingWithPickDropModulecreen extends StatefulWidget {
  final String? rideId;
  const TestingWithPickDropModulecreen({super.key, required this.rideId});

  @override
  State<TestingWithPickDropModulecreen> createState() =>
      _TestingWithPickDropModulecreenState();
}

class _TestingWithPickDropModulecreenState
    extends State<TestingWithPickDropModulecreen> {
  var streamController = StreamController<LatLng>();

  var i = 0;
  // final List<LatLng> listOfLatLong = [
  //   const LatLng(17.7284051, 83.3055235),
  // ];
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
  final LatLng pickupLocation = const LatLng(17.7284051, 83.3055235);
  final LatLng dropLocation =
      const LatLng(17.73680475708444, 83.33451747894287);
  double bearingValue = 0;
  BitmapDescriptor? markerIcon;
  Marker? marker;
  GoogleMapController? _controller;
  final ValueNotifier<double> zoom = ValueNotifier<double>(19);
  final ValueNotifier<bool> _addedNotifier = ValueNotifier<bool>(false);
  List<LatLng> polylineCoordinates = [];
  StreamSubscription<DocumentSnapshot>? _subscription;

  @override
  void initState() {
    _startTimer();
    BitmapDescriptor.fromAssetImage(
            ImageConfiguration.empty, 'assets/pick_and_drop/pindriver15.png')
        .then((value) => {markerIcon = value});
    addPolyline();
    super.initState();
  }

  // void getLocationListFromFirestore(String driverId) {
  //   print('HELLOOOOOO FIRE BASE DATA');
  //   _subscription?.cancel(); // Cancel the previous subscription
  //   _subscription = FirebaseFirestore.instance
  //       .collection('driver_info')
  //       .doc(driverId)
  //       .snapshots()
  //       .listen((docSnapshot) {
  //         print('((((999999999999))))');
  //         print(docSnapshot.metadata);
  //     if (docSnapshot.exists) {
  //       List<dynamic> locationList = docSnapshot.data()!['locationList'];
  //       setState(() {
  //         listOfLatLong.clear();
  //         listOfLatLong.addAll(locationList
  //             .map((location) => LatLng(
  //                 location['driver_latitude'], location['driver_longitude']))
  //             .toList());
  //       });
  //       print("Stream Length ${listOfLatLong.length}");

  //       _startTimer();
  //     } else {
  //       print('Document does not exist');
  //     }
  //   });
  // }

  void getLocationListFromFirestore(String driverId) {
    FirebaseFirestore.instance
        .collection('driver_info')
        .doc(driverId)
        .snapshots()
        .listen((docSnapshot) {
      if (docSnapshot.exists) {
        List<dynamic> locationList = docSnapshot.data()!['locationList'];

        if (mounted) {
          setState(() {
            listOfLatLong.clear();
            listOfLatLong.addAll(locationList
                .map((location) => LatLng(
                    location['driver_latitude'], location['driver_longitude']))
                .toList());
            //  locationList
            //     .map((location) => LatLng(
            //         location['driver_latitude'], location['driver_longitude']))
            //     .toList();
          });
        }
        print("Stream Length ${listOfLatLong.length}");
        _startTimer();
      } else {
        print('Document does not exist');
      }
    });
  }

  // void _startTimer() {
  //   // Set i to the last index of listOfLatLong
  //   i = listOfLatLong.length - 1;

  //   Timer.periodic(const Duration(milliseconds: 3000), (_) {
  //     // Check if i is less than 0, indicating that we have reached the beginning of the list
  //     if (i >= listOfLatLong.length - 2) {
  //       // Reset i to the last index
  //       i = listOfLatLong.length - 1;
  //     }
  //     // Add the LatLng at index i to the stream
  //     streamController.add(listOfLatLong[i++]);
  //   });
  // }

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

  Future<void> addPolyline() async {
    try {
      polylineCoordinates = await getPolylineCoordinates(
          pickupLocation.latitude,
          pickupLocation.longitude,
          dropLocation.latitude,
          dropLocation.longitude);

      if (mounted) {
        setState(() {});
      }
    } catch (e) {
      print('Error fetching polyline coordinates: $e');
    }
  }

  Future<List<LatLng>> getPolylineCoordinates(double pickupLatitude,
      double pickupLongitude, double dropLatitude, double dropLongitude) async {
    /*final PolylineResult result =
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
      body: Column(
        children: [
          //with poli line
          Expanded(
            flex: 7,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.transparent,
              ),
              child: StreamBuilder<LatLng>(
                  stream: streamController.stream,
                  builder: (context, snapshot) {
                    var newMarker = Marker(
                        markerId: const MarkerId('uniqueMarkerId'),
                        position: snapshot.data!,
                        rotation: bearingValue,
                        flat: true,
                        infoWindow: const InfoWindow(title: 'Animated Marker'),
                        icon: markerIcon!);
                    // getLocationListFromFirestore('1714566677');
                    if (marker != null) {
                      bearingValue = bearingBetweenLocations(
                          newMarker.position, marker!.position);
                    }
                    marker = newMarker.copyWith(rotationParam: bearingValue);

                    _controller?.animateCamera(
                        CameraUpdate.newLatLng(snapshot.requireData));

                    // Define polyline points
                    final List<LatLng> polylinePoints = [
                      pickupLocation,
                      dropLocation
                    ];

                    return Stack(
                      children: [
                        GoogleMap(
                          markers: {
                            newMarker,
                            Marker(
                              markerId: const MarkerId('pickup'),
                              position: pickupLocation,
                              infoWindow:
                                  const InfoWindow(title: 'Pickup Location'),
                              icon: BitmapDescriptor.defaultMarkerWithHue(
                                  BitmapDescriptor.hueGreen),
                            ),
                            Marker(
                              markerId: const MarkerId('drop'),
                              position: dropLocation,
                              infoWindow:
                                  const InfoWindow(title: 'Drop Location'),
                              icon: BitmapDescriptor.defaultMarkerWithHue(
                                  BitmapDescriptor.hueRed),
                            ),
                          },
                          polylines: {
                            Polyline(
                              startCap: Cap.roundCap,
                              endCap: Cap.roundCap,
                              polylineId: const PolylineId('pickup_drop_route'),
                              points: polylineCoordinates,
                              color: Colors.black,
                              width: 5,
                            ),
                          },
                          mapType: MapType.normal,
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
                        ),
                        // Add other widgets if needed on top of the map
                      ],
                    );
                  }),
            ),
          ),

          Expanded(
            flex: 5,
            child: Container(),
          ),
        ],
      ),
    );
  }
}
