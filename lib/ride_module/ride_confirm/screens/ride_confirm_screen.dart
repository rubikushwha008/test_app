import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:location/location.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';
import 'package:willcartfood/widgets/theme_text_field.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../widgets/shimmer.dart';
import '../../../../widgets/theme_toaste.dart';
import '../../../main_home/food_module/common_food/Widgets/network_image.dart';
import '../../ride_map/repository/ride_map_repository.dart';
import '../../ride_map/widgets/selected_address_widget.dart';
import '../../ride_success/screens/ride_success_screen.dart';
import '../../ride_wait/screens/ride_wait_screen.dart';
import '../cubit/ride_confirm_cubit.dart';
import '../widgets/more_widget.dart';
import 'ride_chat_screen.dart';

class RideConfirmScreen extends StatefulWidget {
  final String rideId;
  final bool? isHome;

  const RideConfirmScreen(
      {super.key, required this.rideId, required this.isHome});

  static const routeName = 'rideConfirmScreen';

  @override
  State<RideConfirmScreen> createState() => _RideConfirmScreenState();
}

class _RideConfirmScreenState extends State<RideConfirmScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animController;
  final dragController = DraggableScrollableController();
  final double maxScrollHeight = 0.60;
  final double minScrollHeight = 0.45;
  int? selectedTip;
  TextEditingController tipAmountController = TextEditingController();

  // bool partnerLocation = false;
  // bool tripStarted = false;
  Timer? _timer;

  //tracking Data
  BitmapDescriptor? markerIcon;
  Marker? marker;
  GoogleMapController? _controller;
  final ValueNotifier<double> zoom = ValueNotifier<double>(19);
  final ValueNotifier<bool> _addedNotifier = ValueNotifier<bool>(false);
  double bearingValue = 0;
  var i = 0;
  List<LatLng> listOfLatLong = [];
  StreamController<LatLng> streamController = StreamController<LatLng>();
  late Stream<List<Marker>> _markersStream;

  Timer? waitingTimer;
  int elapsedSeconds = 0;
  DateTime? startTime;
  bool waitLoader = false;
  bool startLoader = false;

  @override
  void initState() {
    super.initState();

    // Initialize the animation controller
    _animController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _currentLocation();
    context
        .read<RideConfirmCubit>()
        .fetchRideStatus(widget.rideId, payChange: '');
    // Initialize stream
    final rideConfirmState = context.read<RideConfirmCubit>().state;
    _markersStream = rideConfirmState.confirmMarkers.asBroadcastStream();
    tripStatusTimer();
    print("tripStatusTimer");
  }

  bool _isNavigating = false;

  Future<void> _makePhoneCall(String phoneNumber) async {
    phoneNumber = phoneNumber.replaceAll(" ", "");

    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );

    await launchUrl(launchUri);
  }

  void tripStatusTimer() {
    // Start a periodic timer to call fetchConfirmTripDetails every 2 seconds
    _timer?.cancel(); // Cancel previous timer if exists
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) async {
      context.read<RideConfirmCubit>().changeTripStatus(widget.rideId);
    });
  }

  void _currentLocation() async {
    GoogleMapController? controller = _controller;
    if (controller != null) {
      LocationData? currentLocation;
      var location = Location();
      try {
        currentLocation = await location.getLocation();
      } catch (e) {
        // Couldn't obtain location; abort camera move
        return;
      }

      if (currentLocation == null) return;

      controller.animateCamera(CameraUpdate.newCameraPosition(
        CameraPosition(
          bearing: 0,
          target: LatLng(double.parse(currentLocation.latitude!.toString()),
              double.parse(currentLocation.longitude!.toString())),
          zoom: 16,
        ),
      ));
    }
  }

  Future<void> shareRide(url) async {
    try {
      // Get the application documents directory
      var documentDirectory = await getApplicationDocumentsDirectory();

      // Download the image from the given URL
      var response = await http.get(Uri.parse(
          'https://theridersservices.com/admin_assets/images/login-image.png'));
      if (response.statusCode == 200) {
        // Create the local directory to save the image
        var firstPath = "${documentDirectory.path}/assets/images";
        await Directory(firstPath).create(recursive: true);

        // Define the file path and name
        var filePathAndName = '$firstPath/Gift_box.png';
        File file2 = File(filePathAndName);
        file2.writeAsBytesSync(response.bodyBytes);

        // Share the image along with the description and URL
        await Share.shareXFiles(
          [XFile(filePathAndName)],
          text:
              'Hi, Join me on this ride with Riders! Sharing a ride is cost-effective, convenient, and environmentally friendly. Check out the details here: \n\n$url',
        );
      } else {
        print("Failed to download image: ${response.statusCode}");
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  void _loadTimerState(reachedTime) async {
    print("Loading saved timer state...");

    // Convert UNIX timestamp to DateTime
    DateTime reachedDateTime =
        DateTime.fromMillisecondsSinceEpoch(int.parse(reachedTime) * 1000);

    // Calculate the elapsed time in seconds
    elapsedSeconds = DateTime.now().difference(reachedDateTime).inSeconds;
    print(
        "Reached time loaded: $reachedDateTime, Elapsed: $elapsedSeconds seconds");

    // Start the timer and increment the elapsed time each second
    waitingTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        elapsedSeconds++;
      });
    });
    setState(() {
      waitLoader = true;
    }); // Resume timer with the correct elapsed time
  }

// Clear saved timer state (optional, e.g., when the ride is completed)
  void clearWaitingTimer() {
    // Cancel the waiting timer if it's active
    if (waitingTimer != null) {
      waitingTimer!.cancel();
      waitingTimer = null;
      print("Waiting timer cleared.");
    }

    // Reset the timer-related variables
    setState(() {
      elapsedSeconds = 0;
      waitLoader = false;
      startTime = null;
      startLoader = true;
    });
  }

// Format time in MM:SS
  String _formatTime(int elapsedSeconds) {
    final minutes = (elapsedSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (elapsedSeconds % 60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  @override
  void dispose() {
    _timer?.cancel();
    waitingTimer?.cancel();
    _animController.dispose();
    dragController.dispose();
    // context.read<RideConfirmCubit>().resetMarkerState();
    super.dispose();
  }

  preDispose() {
    context.read<RideConfirmCubit>().resetState();
  }

  LatLngBounds calculateBounds(
      List<LatLng> polylineCoordinates, Set<Marker> markers) {
    double southWestLat = polylineCoordinates
        .map((c) => double.parse(c.latitude.toString()))
        .reduce((a, b) => a < b ? a : b);
    double southWestLng = polylineCoordinates
        .map((c) => double.parse(c.longitude.toString()))
        .reduce((a, b) => a < b ? a : b);
    double northEastLat = polylineCoordinates
        .map((c) => double.parse(c.latitude.toString()))
        .reduce((a, b) => a > b ? a : b);
    double northEastLng = polylineCoordinates
        .map((c) => double.parse(c.longitude.toString()))
        .reduce((a, b) => a > b ? a : b);

    return LatLngBounds(
      southwest: LatLng(southWestLat, southWestLng),
      northeast: LatLng(northEastLat, northEastLng),
    );
  }

  @override
  Widget build(BuildContext context) {
    // // if (listOfLatLong.isNotEmpty) streamController.add(listOfLatLong[i++]);
    // try {
    //   if (listOfLatLong.isNotEmpty && i < listOfLatLong.length) {
    //     streamController.add(listOfLatLong[i++]);
    //   }
    // } catch (e) {
    //   print("Caught error: $e");
    //   // Additional error handling logic here
    // }
    return PopScope(
        canPop: false,
        child: Scaffold(
          backgroundColor: Colors.white,
          body: BlocConsumer<RideConfirmCubit, RideConfirmState>(
              listener: (context, rideConfirmState) {
            if (!_isNavigating &&
                (rideConfirmState.cancelRideSuccess == true)) {
              if (mounted) {
                setState(() {
                  _isNavigating = true;
                });
              } // Set flag to true before navigation
              _timer?.cancel();
              preDispose();
              if (startLoader == false) {
                clearWaitingTimer();
              }
              Navigator.popUntil(context, (route) => route.isFirst);
              if (mounted) {
                setState(() {
                  _isNavigating = false;
                });
              }
            }
            if (!_isNavigating && rideConfirmState.tripStatus == 'Cancelled') {
              setState(() {
                _isNavigating = true;
              }); // Set flag to true before navigation
              _timer?.cancel();
              preDispose();
              Navigator.popUntil(context, (route) => route.isFirst);
              if (mounted) {
                setState(() {
                  _isNavigating = false;
                });
              }
            }
            if (!_isNavigating &&
                (rideConfirmState.tripStatus == 'Ride Completed')) {
              setState(() {
                _isNavigating = true;
              }); // Set flag to true before navigation
              _timer?.cancel();
              preDispose();
              clearWaitingTimer();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RideSuccessScreen(
                      deliveryBoy: rideConfirmState
                          .confirmRideDetails!.deliveryPersonName,
                      bookingId: rideConfirmState.confirmRideDetails!.bokingId,
                      rideId: widget.rideId,
                      isPickUp: false,
                      type: 'cab'),
                ),
              ).then((_) {
                // Reset flag when navigation is complete
                setState(() {
                  _isNavigating = false;
                });
              });
            }
            if (!_isNavigating &&
                (rideConfirmState.tripStatus == 'Ride Created')) {
              setState(() {
                _isNavigating = true;
              }); // Set flag to true before navigation
              _timer?.cancel();
              preDispose();
              clearWaitingTimer();
              context
                  .read<RideMapRepository>()
                  .searchAgain(widget.rideId, 'cab');
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RideWaitScreen(
                    rideId: widget.rideId,
                  ),
                ),
              ).then((_) {
                // Reset flag when navigation is complete
                setState(() {
                  _isNavigating = false;
                });
              });
            }
            if (rideConfirmState.tripStatus ==
                'Rider Reached to your location') {
              if (waitLoader == false) {
                if (rideConfirmState.confirmRideDetails!.reachedTime != '') {
                  _loadTimerState(
                      rideConfirmState.confirmRideDetails!.reachedTime);
                } else {
                  int currentTime =
                      DateTime.now().millisecondsSinceEpoch ~/ 1000;
                  _loadTimerState(currentTime.toString());
                }
              }
            }
            if (rideConfirmState.tripStatus == 'Ride Started') {
              if (startLoader == false) {
                context
                    .read<RideConfirmCubit>()
                    .fetchRideStatus(widget.rideId, payChange: 'fromTip');
                clearWaitingTimer();
              }
            }
          }, builder: (context, rideConfirmState) {
            if (rideConfirmState.addressSuccessLoad == false) {
              return const Center(
                child: ThemeSpinner(),
              );
            } else if (rideConfirmState.errorMessage != '') {
              return Center(
                child: Text(rideConfirmState.errorMessage),
              );
            } else {
              return Stack(
                children: [
                  SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.60,
                      child:
                          // StreamBuilder<LatLng>(
                          //   stream: streamController.stream,
                          //   builder: (context, snapshot) {
                          StreamBuilder<List<Marker>>(
                        stream: _markersStream,
                        builder: (context, snapshot) {
                          if (snapshot.hasData) {
                            final List<Marker> markers = snapshot.data!;

                            rideConfirmState.deliveryBoyLat != 0.0
                                ? _controller?.animateCamera(
                                    CameraUpdate.newLatLng(LatLng(
                                        double.parse(rideConfirmState.deliveryBoyLat
                                            .toString()),
                                        double.parse(rideConfirmState
                                            .deliveryBoyLon
                                            .toString()))))
                                : _controller?.animateCamera(
                                    CameraUpdate.newLatLng(LatLng(
                                        double.parse(rideConfirmState
                                            .confirmRideDetails!.sourceLatitude
                                            .toString()),
                                        double.parse(
                                            rideConfirmState.confirmRideDetails!.sourceLongitude.toString()))));

                            return Stack(
                              children: [
                                GoogleMap(
                                  mapType: MapType.normal,
                                  zoomControlsEnabled: false,
                                  // onMapCreated:
                                  //     (GoogleMapController controller) {
                                  //   if (_controller == null) {
                                  //     _controller = controller;
                                  //     _addedNotifier.value = true;
                                  //   }
                                  // },
                                  onMapCreated:
                                      (GoogleMapController controller) {
                                    // if (rideConfirmState
                                    //         .confirmPolylineCoordinates
                                    //         .isNotEmpty ||
                                    //     markers.isNotEmpty) {
                                    //   LatLngBounds bounds = calculateBounds(
                                    //       rideConfirmState
                                    //           .confirmPolylineCoordinates,
                                    //       Set<Marker>.from(markers));
                                    //   controller.animateCamera(
                                    //       CameraUpdate.newLatLngBounds(
                                    //           bounds,
                                    //           MediaQuery.of(context)
                                    //                   .size
                                    //                   .width *
                                    //               0.40));
                                    // }
                                    if (_controller == null) {
                                      _controller = controller;
                                      _addedNotifier.value = true;
                                    }
                                  },
                                  // padding: EdgeInsets.only(
                                  //   bottom: MediaQuery.of(context)
                                  //           .padding
                                  //           .bottom +
                                  //       50.0, // Adjust the percentage as needed
                                  // ),
                                  myLocationEnabled: true,
                                  myLocationButtonEnabled: false,
                                  initialCameraPosition: CameraPosition(
                                    target: LatLng(
                                        rideConfirmState.confirmRideDetails !=
                                                null
                                            ? double.parse(rideConfirmState
                                                .confirmRideDetails!
                                                .sourceLatitude
                                                .toString())
                                            : 0.0,
                                        rideConfirmState.confirmRideDetails !=
                                                null
                                            ? double.parse(rideConfirmState
                                                .confirmRideDetails!
                                                .sourceLongitude
                                                .toString())
                                            : 0.0),
                                    zoom: 16.5,
                                  ),
                                  minMaxZoomPreference:
                                      MinMaxZoomPreference(12, 16.5),
                                  markers: markers.toSet(),
                                  polylines: rideConfirmState
                                          .confirmPolylineCoordinates.isNotEmpty
                                      ? {
                                          Polyline(
                                            startCap: Cap.roundCap,
                                            endCap: Cap.roundCap,
                                            width: 4,
                                            color: Colors.black,
                                            polylineId:
                                                const PolylineId('polyline'),
                                            points: rideConfirmState
                                                .confirmPolylineCoordinates,
                                          ),
                                        }
                                      : {},
                                ),
                                widget.isHome == true
                                    ? Positioned(
                                        top: 40,
                                        left: 20,
                                        child: GestureDetector(
                                          onTap: () {
                                            if (widget.isHome == true) {
                                              Navigator.popUntil(context,
                                                  (route) => route.isFirst);
                                            }
                                          },
                                          child: Container(
                                              width: 30,
                                              height: 30,
                                              decoration: const BoxDecoration(
                                                  color: Color(0xfff6f6f6)),
                                              child: const Icon(
                                                  Icons.keyboard_arrow_left)),
                                        ),
                                      )
                                    : const SizedBox.shrink(),
                                if (rideConfirmState.tripStatus !=
                                    'Ride Started')
                                  Positioned(
                                    top: 80,
                                    left: 0,
                                    right: 0,
                                    child: Center(
                                      child: Container(
                                        decoration: BoxDecoration(
                                            color: const Color.fromARGB(
                                                255, 255, 212, 132),
                                            borderRadius:
                                                BorderRadius.circular(4)),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5.0, horizontal: 10.0),
                                          child: CommonProximaNovaTextWidget(
                                            text: rideConfirmState.tripStatus ==
                                                    'Ride Accepted'
                                                ? 'Rider on the Way!'
                                                : 'Rider has arrived Pickup Location',
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          } else if (snapshot.hasError) {
                            // Handle error
                            return Center(
                              child: Text(
                                'Something went wrong ${snapshot.error}',
                                style: const TextStyle(
                                  fontFamily:
                                      ApplicationFont.proximaNovaFontFamily,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            );
                            // return Text('Error: ${snapshot.error}');
                          } else {
                            return const Center(
                                child: ThemeSpinner(
                              size: 50,
                            ));
                          }
                        },
                      )),
                  // if (rideConfirmState.tripStatus == 'Ride Started')
                  //   Align(
                  //     alignment: Alignment.bottomRight,
                  //     child: Padding(
                  //         padding: const EdgeInsets.only(top: 10),
                  //         child: InkWell(
                  //           onTap: () async {
                  //             if (rideConfirmState.sosLoad == false) {
                  //               context.read<RideConfirmCubit>().sendSos(
                  //                   rideConfirmState
                  //                       .confirmRideDetails!.bokingId,
                  //                   'emergency');
                  //             }
                  //           },
                  //           child: Container(
                  //             margin: EdgeInsets.only(
                  //                 right: 10,
                  //                 bottom:
                  //                     MediaQuery.sizeOf(context).height * 0.65),
                  //             child: Padding(
                  //                 padding: const EdgeInsets.all(8.0),
                  //                 child: Container(
                  //                     width: 45,
                  //                     height: 45,
                  //                     decoration: const BoxDecoration(
                  //                         color: Colors.red,
                  //                         shape: BoxShape.circle),
                  //                     child:  const Icon(Icons.emergency,
                  //                             color: Colors.white))),
                  //           ),
                  //         )),
                  //   ),
                  if (rideConfirmState.tripStatus == 'Ride Started')
                    Align(
                      alignment: Alignment.bottomRight,
                      child: InkWell(
                        onTap: () {
                          shareRide(rideConfirmState
                              .confirmRideDetails!.trackingLink);
                        },
                        child: Padding(
                            padding: const EdgeInsets.only(top: 10, right: 20),
                            child: Container(
                                margin: EdgeInsets.only(
                                    bottom: MediaQuery.sizeOf(context).height *
                                        0.59),
                                height: 46,
                                width: 46,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.share))),
                      ),
                    ),
                  if (rideConfirmState.tripStatus == 'Ride Started')
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: InkWell(
                            onTap: () async {
                              if (rideConfirmState.sosLoad == false) {
                                // context.read<RideConfirmCubit>().sendSos(
                                //     rideConfirmState
                                //         .confirmRideDetails!.bokingId,
                                //     'sos');
                                showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    // enableDrag: false,
                                    backgroundColor: Colors.transparent,
                                    builder: (BuildContext context) {
                                      return SafeArea(
                                          bottom: true,
                                          child: StatefulBuilder(
                                              builder: (context, setState) {
                                            return SafetyWidget();
                                          }));
                                    });
                              }
                            },
                            child: Container(
                              margin: EdgeInsets.only(
                                  right: 10,
                                  bottom:
                                      MediaQuery.sizeOf(context).height * 0.51),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                    width: 45,
                                    height: 45,
                                    decoration: const BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Image.asset(
                                        'assets/taxi_user/safety.png',
                                        height: 20,
                                        width: 20,
                                      ),
                                    )),
                              ),
                            ),
                          )),
                    ),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: InkWell(
                          onTap: () {
                            _currentLocation();
                          },
                          child: Container(
                            margin: EdgeInsets.only(
                                right: 15,
                                bottom:
                                    MediaQuery.sizeOf(context).height * 0.45),
                            decoration: const BoxDecoration(
                                color: Colors.white, shape: BoxShape.circle),
                            height: 46,
                            width: 46,
                            child: const Icon(Icons.my_location),
                          ),
                        )),
                  ),
                  // if (rideConfirmState.tripStatus != 'Ride Created')
                  //   Align(
                  //     alignment: Alignment.bottomLeft,
                  //     child: Padding(
                  //         padding: const EdgeInsets.only(top: 10, left: 10),
                  //         child: InkWell(
                  //           onTap: () async {
                  //             print(rideConfirmState.confirmRideDetails!.type);
                  //             print("typeeee");
                  //             Navigator.push(
                  //                 context,
                  //                 MaterialPageRoute(
                  //                   builder: (context) => RideChatScreen(
                  //                     rideId: rideConfirmState
                  //                         .confirmRideDetails!.bokingId,
                  //                     loggedInUserId: rideConfirmState
                  //                         .confirmRideDetails!.userId,
                  //                     toUserId: rideConfirmState
                  //                         .confirmRideDetails!.driverId,
                  //                     type: rideConfirmState
                  //                         .confirmRideDetails!.type,
                  //                     // fromName: rideConfirmState
                  //                     //     .confirmRideDetails!.userName,
                  //                     // toName: rideConfirmState
                  //                     //     .confirmRideDetails!
                  //                     //     .deliveryPersonName,
                  //                     // fromImage: rideConfirmState
                  //                     //     .confirmRideDetails!.userProfilePic,
                  //                     // toImage: rideConfirmState
                  //                     //     .confirmRideDetails!.profilePhoto
                  //                   ),
                  //                 ));
                  //           },
                  //           child: Container(
                  //             margin: EdgeInsets.only(
                  //                 right: 15,
                  //                 bottom:
                  //                     MediaQuery.sizeOf(context).height * 0.50),
                  //             decoration: const BoxDecoration(
                  //                 color: Colors.green,
                  //                 borderRadius: BorderRadius.only(
                  //                     topRight: Radius.circular(10),
                  //                     bottomLeft: Radius.circular(10))),
                  //             height: 40,
                  //             width: 45,
                  //             child:
                  //                 const Icon(Icons.chat, color: Colors.white),
                  //           ),
                  //         )),
                  //   ),
                  DraggableScrollableSheet(
                    controller: dragController,
                    initialChildSize: minScrollHeight,
                    minChildSize: minScrollHeight,
                    maxChildSize: maxScrollHeight,
                    snap: true,
                    snapAnimationDuration: const Duration(milliseconds: 150),
                    builder: (BuildContext context,
                        ScrollController scrollController) {
                      dragController.addListener(() {
                        final newSize = dragController.size;

                        final scrollPosition = ((newSize - minScrollHeight) /
                                (maxScrollHeight - minScrollHeight))
                            .clamp(0.0, 1.0);

                        _animController.animateTo(scrollPosition,
                            duration: Duration.zero);
                      });

                      return SizedBox(
                        width: MediaQuery.sizeOf(context).width,
                        child: Stack(
                          children: [
                            Container(
                              padding: const EdgeInsets.fromLTRB(0, 30, 0, 0),
                              decoration: const BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(16),
                                  topRight: Radius.circular(16),
                                ),
                                color: Colors.white,
                              ),
                              child: SingleChildScrollView(
                                controller: scrollController,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 8.0, right: 8.0, bottom: 8.0),
                                  child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: rideConfirmState
                                                      .tripStatus ==
                                                  'Ride Accepted'
                                              ? MainAxisAlignment.spaceBetween
                                              : MainAxisAlignment.start,
                                          children: [
                                            Container(
                                              height: 25,
                                              width: 90,
                                              decoration: ShapeDecoration(
                                                color: Colors.black,
                                                shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            3)),
                                              ),
                                              child: Center(
                                                child:
                                                    CommonProximaNovaTextWidget(
                                                  text:
                                                      'PIN:${rideConfirmState.confirmRideDetails!.pin}',
                                                  color: Colors.white,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                  left: rideConfirmState
                                                              .tripStatus ==
                                                          'Ride Accepted'
                                                      ? 0.0
                                                      : 25.0),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Image.asset(
                                                    "assets/pick_and_drop/sucess_tickpng.png",
                                                    width: 16,
                                                    height: 16,
                                                  ),
                                                  5.pw,
                                                  CommonProximaNovaTextWidget(
                                                      text: rideConfirmState
                                                                  .tripStatus ==
                                                              'Ride Accepted'
                                                          ? "Trip Confirmed!"
                                                          : rideConfirmState
                                                                      .tripStatus ==
                                                                  'Rider Reached to your location'
                                                              ? 'Partner at Location'
                                                              : rideConfirmState
                                                                          .tripStatus ==
                                                                      'Ride Started'
                                                                  ? 'Trip Started'
                                                                  : rideConfirmState
                                                                      .tripStatus,
                                                      // 'Partner at Location'
                                                      // : partnerLocation ==
                                                      //             true &&
                                                      //         tripStarted ==
                                                      //             true
                                                      //     ? 'Trip Started'
                                                      //     : ,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16,
                                                      color: const Color(
                                                          0xff038600)),
                                                ],
                                              ),
                                            ),
                                            if (rideConfirmState.tripStatus ==
                                                'Ride Accepted')
                                              MoreInfoWidget(
                                                type: 'cab',
                                                rideId: rideConfirmState
                                                    .confirmRideDetails!.id,
                                                cancellationAmount:
                                                    rideConfirmState
                                                        .confirmRideDetails!
                                                        .cancellationAmount,
                                              ),
                                          ],
                                        ),
                                        5.ph,
                                        const Divider(),
                                        10.ph,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            CommonProximaNovaTextWidget(
                                              text:
                                                  "Booking ID:${rideConfirmState.confirmRideDetails!.bokingId}",
                                              fontSize: 12,
                                            ),
                                            if (elapsedSeconds > 0)
                                              CommonProximaNovaTextWidget(
                                                text:
                                                    ' ${_formatTime(elapsedSeconds)} mins',
                                                color: Colors.red,
                                                fontWeight: FontWeight.w600,
                                              )
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              flex: 8,
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  CommonProximaNovaTextWidget(
                                                      text:
                                                          // "Bike-AP 31 05 3453",
                                                          rideConfirmState
                                                              .confirmRideDetails!
                                                              .vehicleDetails,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 14,
                                                      color: Colors.black),
                                                  Row(
                                                    children: [
                                                      Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          5.ph,
                                                          Row(
                                                            children: [
                                                              CommonProximaNovaTextWidget(
                                                                  text: rideConfirmState
                                                                      .confirmRideDetails!
                                                                      .deliveryPersonName,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                  fontSize: 12,
                                                                  color: Colors
                                                                      .black),
                                                              5.pw,
                                                              if (rideConfirmState
                                                                      .confirmRideDetails!
                                                                      .averageRating !=
                                                                  '0.0')
                                                                Container(
                                                                    height: 17,
                                                                    decoration: BoxDecoration(
                                                                        color: const Color(
                                                                            0xffF29D00),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                                5)),
                                                                    child:
                                                                        Padding(
                                                                      padding: const EdgeInsets
                                                                          .symmetric(
                                                                          vertical:
                                                                              5.0,
                                                                          horizontal:
                                                                              8.0),
                                                                      child:
                                                                          Row(
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.center,
                                                                        children: [
                                                                          const Icon(
                                                                              Icons.star,
                                                                              size: 7,
                                                                              color: Colors.white),
                                                                          3.pw,
                                                                          Text(
                                                                            rideConfirmState.confirmRideDetails!.averageRating,
                                                                            style:
                                                                                const TextStyle(
                                                                              fontSize: 7,
                                                                              color: Colors.white,
                                                                              fontFamily: ApplicationFont.proximaNovaFontFamily,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ))
                                                            ],
                                                          ),
                                                          5.ph,
                                                          /*    CommonProximaNovaTextWidget(
                                                            text:
                                                                "ID NO : ${rideConfirmState.confirmRideDetails!.id}",
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            fontSize: 12,
                                                          ),*/
                                                        ],
                                                      ),
                                                      InkWell(
                                                        onTap: () async {
                                                          print(rideConfirmState
                                                              .confirmRideDetails!
                                                              .mobileNumber);
                                                          print("numberr");
                                                          await _makePhoneCall(
                                                              rideConfirmState
                                                                  .confirmRideDetails!
                                                                  .mobileNumber);
                                                        },
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  left: 50.0),
                                                          child: Image.asset(
                                                            'assets/taxi_user/call.png',
                                                            width: 30,
                                                            height: 30,
                                                          ),
                                                        ),
                                                      )
                                                    ],
                                                  )
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                              flex: 3,
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  children: [
                                                    NetworkImageWidget(
                                                      image: rideConfirmState
                                                          .confirmRideDetails!
                                                          .vehicleImage,
                                                      width: 36,
                                                      height: 22,
                                                    ),
                                                    10.pw,
                                                    SizedBox(
                                                      width: 30,
                                                      height: 30,
                                                      child: ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(20),
                                                        // Adjust the radius as per your requirement
                                                        child: rideConfirmState
                                                                    .confirmRideDetails!
                                                                    .profilePhoto ==
                                                                ""
                                                            ? const SizedBox(
                                                                height: 0,
                                                                width: 0,
                                                              )
                                                            : NetworkImageWidget(
                                                                image: rideConfirmState
                                                                    .confirmRideDetails!
                                                                    .profilePhoto,
                                                                fit: BoxFit
                                                                    .cover,
                                                                width: 30,
                                                                height: 30,
                                                              ),
                                                      ),
                                                    ),
                                                  ]),
                                            )
                                          ],
                                        ),
                                        const Divider(),
                                        const CommonProximaNovaTextWidget(
                                          text: "Mapping",
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12,
                                          color: Color(0xff585858),
                                        ),
                                        10.ph,
                                        const SelectedAddressWidget(
                                          pageType: 'confirm',
                                        ),
                                        const Divider(),
                                        ListTile(
                                          minVerticalPadding: 0.0,
                                          minLeadingWidth: 5,
                                          dense: true,
                                          contentPadding: EdgeInsets.zero,
                                          visualDensity: const VisualDensity(
                                              vertical: -4.0, horizontal: 0.0),
                                          leading: Image.asset(
                                            "assets/taxi_user/cash.png",
                                            width: 18,
                                            height: 18,
                                          ),
                                          title: RichText(
                                            text: TextSpan(
                                                text:
                                                    '₹ ${rideConfirmState.confirmRideDetails!.grandTotal}',
                                                style: const TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 12,
                                                    fontFamily: ApplicationFont
                                                        .proximaNovaFontFamily,
                                                    fontWeight:
                                                        FontWeight.w600),
                                                children: <TextSpan>[
                                                  if (double.parse(
                                                          rideConfirmState
                                                              .confirmRideDetails!
                                                              .grandTotal) >
                                                      0)
                                                    const TextSpan(
                                                      text: ' ( Pay By Cash )',
                                                      style: TextStyle(
                                                          color: Colors.orange,
                                                          fontFamily:
                                                              ApplicationFont
                                                                  .proximaNovaFontFamily,
                                                          fontSize: 12),
                                                    )
                                                ]),
                                          ),
                                          subtitle: CommonProximaNovaTextWidget(
                                              text: rideConfirmState
                                                  .confirmRideDetails!
                                                  .paymentMode,
                                              fontSize: 10,
                                              fontWeight: FontWeight.w400,
                                              color: const Color(0xff585858)),
                                          trailing: InkWell(
                                            onTap: () {
                                              showModalBottomSheet(
                                                  context: context,
                                                  builder: (context) {
                                                    return ChangePaymentMethod(
                                                      walletAmount:
                                                          rideConfirmState
                                                              .confirmRideDetails!
                                                              .userWalletAmount,
                                                      paymentType:
                                                          rideConfirmState
                                                              .confirmRideDetails!
                                                              .paymentMode,
                                                      onTapOnClose: () {
                                                        Navigator.pop(context);
                                                      },
                                                    );
                                                  });
                                            },
                                            child:
                                                const CommonProximaNovaTextWidget(
                                              text: "Change",
                                              fontSize: 10,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.blue,
                                            ),
                                          ),
                                        ),
                                        const Divider(),
                                        if (rideConfirmState.tripStatus !=
                                            'Ride Accepted')
                                          const CommonProximaNovaTextWidget(
                                            text: "Did he followed Rules",
                                            fontWeight: FontWeight.w600,
                                            fontSize: 12,
                                          ),
                                        if (rideConfirmState.tripStatus !=
                                            'Ride Accepted')
                                          rideConfirmState.followListData !=
                                                  null
                                              ? SizedBox(
                                                  height: 45,
                                                  child: Row(
                                                    children: [
                                                      Expanded(
                                                        child: ListView.builder(
                                                          physics:
                                                              const BouncingScrollPhysics(),
                                                          shrinkWrap: true,
                                                          scrollDirection:
                                                              Axis.horizontal,
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(0),
                                                          itemCount:
                                                              rideConfirmState
                                                                  .followListData!
                                                                  .data
                                                                  .length,
                                                          itemBuilder:
                                                              (context, index) {
                                                            return Row(
                                                              children: [
                                                                Checkbox(
                                                                  value: rideConfirmState
                                                                      .selectedRules
                                                                      .contains(rideConfirmState
                                                                          .followListData!
                                                                          .data[
                                                                              index]
                                                                          .title),
                                                                  onChanged: (bool?
                                                                      isChecked) {
                                                                    context.read<RideConfirmCubit>().setRules(
                                                                        isChecked,
                                                                        rideConfirmState
                                                                            .followListData!
                                                                            .data[
                                                                                index]
                                                                            .title,
                                                                        widget
                                                                            .rideId,
                                                                        rideConfirmState
                                                                            .confirmRideDetails!
                                                                            .tipAmount
                                                                            .toString());
                                                                  },
                                                                ),
                                                                CommonProximaNovaTextWidget(
                                                                    text: rideConfirmState
                                                                        .followListData!
                                                                        .data[
                                                                            index]
                                                                        .title)
                                                              ],
                                                            );
                                                          },
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                )
                                              : const SizedBox.shrink(),
                                        rideConfirmState.tipListData != null
                                            ? Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  if (rideConfirmState
                                                          .tripStatus !=
                                                      'Ride Accepted')
                                                    const Divider(),
                                                  const CommonProximaNovaTextWidget(
                                                    text: "Tip",
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 12,
                                                  ),
                                                  5.ph,
                                                  const CommonProximaNovaTextWidget(
                                                    text:
                                                        "Add Tip to our Riders  to get more Attention. The Tip amount will be directly credited to the Riders",
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 10,
                                                  ),
                                                  rideConfirmState
                                                              .confirmRideDetails!
                                                              .tipAmount
                                                              .toString() ==
                                                          '0'
                                                      ? Column(
                                                          children: [
                                                            SizedBox(
                                                              height: 45,
                                                              width: MediaQuery
                                                                      .sizeOf(
                                                                          context)
                                                                  .width,
                                                              child: Row(
                                                                children: [
                                                                  Expanded(
                                                                    flex: 10,
                                                                    child: ListView
                                                                        .builder(
                                                                      physics:
                                                                          const BouncingScrollPhysics(),
                                                                      shrinkWrap:
                                                                          true,
                                                                      scrollDirection:
                                                                          Axis.horizontal,
                                                                      padding: const EdgeInsets
                                                                          .all(
                                                                          10),
                                                                      itemCount: rideConfirmState
                                                                          .tipListData!
                                                                          .data
                                                                          .length,
                                                                      itemBuilder:
                                                                          (context,
                                                                              index) {
                                                                        return Padding(
                                                                          padding: const EdgeInsets
                                                                              .only(
                                                                              right: 15.0),
                                                                          child:
                                                                              InkWell(
                                                                            onTap:
                                                                                () {
                                                                              if (rideConfirmState.confirmRideDetails!.tipAmount.toString() == '0') {
                                                                                setState(() {
                                                                                  selectedTip = index;
                                                                                });
                                                                              }
                                                                            },
                                                                            child:
                                                                                Container(
                                                                              alignment: Alignment.center,
                                                                              decoration: ShapeDecoration(
                                                                                color: index == selectedTip ? ApplicationColours.mainColor : const Color(0xFFFFFFFF),
                                                                                shape: RoundedRectangleBorder(
                                                                                  side: BorderSide(
                                                                                    width: 0.50,
                                                                                    color: index == selectedTip ? ApplicationColours.mainColor : const Color(0xFFD9D9D9),
                                                                                  ),
                                                                                  borderRadius: BorderRadius.circular(7),
                                                                                ),
                                                                              ),
                                                                              child: Padding(
                                                                                padding: const EdgeInsets.symmetric(horizontal: 18),
                                                                                child: Text(
                                                                                  rideConfirmState.tipListData!.data[index].tipAmount != 'other' ? '₹ ${rideConfirmState.tipListData!.data[index].tipAmount}' : rideConfirmState.tipListData!.data[index].tipAmount,
                                                                                  style: TextStyle(
                                                                                    color: index == selectedTip ? Colors.white : Colors.black,
                                                                                    fontSize: 12,
                                                                                    fontFamily: ApplicationFont.proximaNovaFontFamily,
                                                                                    fontWeight: FontWeight.w400,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        );
                                                                      },
                                                                    ),
                                                                  ),
                                                                  Expanded(
                                                                    flex: 2,
                                                                    child:
                                                                        InkWell(
                                                                      onTap: rideConfirmState.tipAppliedLoad ==
                                                                              true
                                                                          ? () {}
                                                                          : () {
                                                                              if (selectedTip != null) {
                                                                                String tipAmount = rideConfirmState.confirmRideDetails!.tipAmount.toString() == '0'
                                                                                    ? rideConfirmState.tipListData!.data[selectedTip!].tipAmount == 'other'
                                                                                        ? tipAmountController.text
                                                                                        : rideConfirmState.tipListData!.data[selectedTip!].tipAmount
                                                                                    : '0';
                                                                                context.read<RideConfirmCubit>().updateTipRules(widget.rideId, tipAmount, 'tip', tipType: 'add');
                                                                              } else {
                                                                                ThemeToast.errorToast("Please select tip");
                                                                              }
                                                                            },
                                                                      child:
                                                                          Padding(
                                                                        padding: const EdgeInsets
                                                                            .only(
                                                                            left:
                                                                                8.0),
                                                                        child:
                                                                            CommonProximaNovaTextWidget(
                                                                          text: (rideConfirmState.tipAppliedLoad == false)
                                                                              ? "Add Tip"
                                                                              : "Please wait",
                                                                          fontSize: (rideConfirmState.tipAppliedLoad == false)
                                                                              ? 13
                                                                              : 9,
                                                                          fontWeight:
                                                                              FontWeight.w700,
                                                                          color:
                                                                              Colors.blue,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  )
                                                                ],
                                                              ),
                                                            ),
                                                            if (selectedTip !=
                                                                null)
                                                              if (rideConfirmState
                                                                      .tipListData!
                                                                      .data[
                                                                          selectedTip!]
                                                                      .tipAmount ==
                                                                  'other')
                                                                Padding(
                                                                  padding: const EdgeInsets
                                                                      .only(
                                                                      bottom:
                                                                          13.0),
                                                                  child:
                                                                      ThemeTextFormField(
                                                                    controller:
                                                                        tipAmountController,
                                                                    hint:
                                                                        "Enter Tip Amount",
                                                                    readOnly: tipAmountController.text ==
                                                                            rideConfirmState.confirmRideDetails!.tipAmount
                                                                        ? true
                                                                        : false,
                                                                    hintStyle: const TextStyle(
                                                                        fontFamily:
                                                                            ApplicationFont
                                                                                .proximaNovaFontFamily,
                                                                        fontSize:
                                                                            12),
                                                                    inputFormatters: <TextInputFormatter>[
                                                                      FilteringTextInputFormatter
                                                                          .allow(
                                                                              RegExp("[0-9]")),
                                                                      FilteringTextInputFormatter
                                                                          .deny(
                                                                              RegExp('^0+.')),
                                                                      LengthLimitingTextInputFormatter(
                                                                          8),
                                                                      FilteringTextInputFormatter
                                                                          .digitsOnly,
                                                                    ],
                                                                    keyboardType:
                                                                        TextInputType
                                                                            .number,
                                                                  ),
                                                                ),
                                                          ],
                                                        )
                                                      : Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  vertical:
                                                                      8.0),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              CommonProximaNovaTextWidget(
                                                                text:
                                                                    "Thank you for the tip : ₹ ${rideConfirmState.confirmRideDetails!.tipAmount}",
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontSize: 14,
                                                              ),
                                                              InkWell(
                                                                onTap: rideConfirmState
                                                                            .tipAppliedLoad ==
                                                                        true
                                                                    ? () {}
                                                                    : () {
                                                                        setState(
                                                                            () {
                                                                          selectedTip =
                                                                              null;
                                                                        });
                                                                        String
                                                                            tipAmount =
                                                                            '0';
                                                                        tipAmountController.text =
                                                                            '';
                                                                        context.read<RideConfirmCubit>().updateTipRules(
                                                                            widget
                                                                                .rideId,
                                                                            tipAmount,
                                                                            'tip',
                                                                            tipType:
                                                                                'remove');
                                                                      },
                                                                child: Padding(
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .only(
                                                                          left:
                                                                              8.0),
                                                                  child:
                                                                      CommonProximaNovaTextWidget(
                                                                    text: (rideConfirmState.tipAppliedLoad ==
                                                                            false)
                                                                        ? "Remove Tip"
                                                                        : "Please wait",
                                                                    fontSize:
                                                                        (rideConfirmState.tipAppliedLoad ==
                                                                                false)
                                                                            ? 13
                                                                            : 9,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w700,
                                                                    color: Colors
                                                                        .blue,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        )
                                                ],
                                              )
                                            : const SizedBox.shrink(),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 5.0, right: 5.0),
                                          child: Container(
                                              padding: const EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                  boxShadow: const [
                                                    BoxShadow(
                                                      color: Color(0x26000000),
                                                      blurRadius: 4,
                                                      offset: Offset(0, 0),
                                                      spreadRadius: 0,
                                                    ),
                                                  ],
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(5)),
                                              child: Column(
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      const CommonProximaNovaTextWidget(
                                                        text: "Ride Amount",
                                                        fontSize: 12,
                                                        color:
                                                            ApplicationColours
                                                                .blackColor,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                      CommonProximaNovaTextWidget(
                                                        text:
                                                            '₹ ${rideConfirmState.confirmRideDetails!.fareCharges}',
                                                        fontSize: 12,
                                                        color:
                                                            ApplicationColours
                                                                .blackColor,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ],
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 5.0),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        const CommonProximaNovaTextWidget(
                                                          text: "Other Tax",
                                                          fontSize: 12,
                                                          color:
                                                              ApplicationColours
                                                                  .blackColor,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ),
                                                        CommonProximaNovaTextWidget(
                                                          text:
                                                              '₹ ${rideConfirmState.confirmRideDetails!.otherTax}',
                                                          fontSize: 12,
                                                          color:
                                                              ApplicationColours
                                                                  .blackColor,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  if (rideConfirmState
                                                              .confirmRideDetails!
                                                              .nightCharges !=
                                                          '0' &&
                                                      rideConfirmState
                                                              .confirmRideDetails!
                                                              .nightCharges !=
                                                          '')
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              top: 5.0),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          const CommonProximaNovaTextWidget(
                                                            text:
                                                                "Night Charges",
                                                            fontSize: 12,
                                                            color:
                                                                ApplicationColours
                                                                    .blackColor,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                          CommonProximaNovaTextWidget(
                                                            text:
                                                                '₹ ${rideConfirmState.confirmRideDetails!.nightCharges}',
                                                            fontSize: 12,
                                                            color:
                                                                ApplicationColours
                                                                    .blackColor,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  if (rideConfirmState
                                                              .confirmRideDetails!
                                                              .waitingCharges !=
                                                          '' &&
                                                      double.parse(rideConfirmState
                                                              .confirmRideDetails!
                                                              .waitingCharges
                                                              .toString()) >
                                                          0)
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              top: 5.0),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          const CommonProximaNovaTextWidget(
                                                            text:
                                                                "Waiting Charges",
                                                            fontSize: 12,
                                                            color:
                                                                ApplicationColours
                                                                    .blackColor,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                          CommonProximaNovaTextWidget(
                                                            text:
                                                                '₹ ${rideConfirmState.confirmRideDetails!.waitingCharges}',
                                                            fontSize: 12,
                                                            color:
                                                                ApplicationColours
                                                                    .blackColor,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  if (rideConfirmState
                                                              .confirmRideDetails!
                                                              .cancellationAmount !=
                                                          '' &&
                                                      double.parse(rideConfirmState
                                                              .confirmRideDetails!
                                                              .cancellationAmount
                                                              .toString()) >
                                                          0)
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              top: 5.0),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          const CommonProximaNovaTextWidget(
                                                            text:
                                                                "Cancellation Amount",
                                                            fontSize: 12,
                                                            color:
                                                                ApplicationColours
                                                                    .blackColor,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                          CommonProximaNovaTextWidget(
                                                            text:
                                                                '₹ ${rideConfirmState.confirmRideDetails!.cancellationAmount}',
                                                            fontSize: 12,
                                                            color:
                                                                ApplicationColours
                                                                    .blackColor,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  if (rideConfirmState
                                                          .confirmRideDetails!
                                                          .couponCodeDiscount !=
                                                      '0')
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              top: 5.0),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          CommonProximaNovaTextWidget(
                                                            text: rideConfirmState
                                                                .confirmRideDetails!
                                                                .couponCode,
                                                            fontSize: 12,
                                                            color:
                                                                ApplicationColours
                                                                    .blackColor,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                          CommonProximaNovaTextWidget(
                                                            text:
                                                                '- ₹ ${rideConfirmState.confirmRideDetails!.couponCodeDiscount}',
                                                            fontSize: 12,
                                                            color:
                                                                ApplicationColours
                                                                    .blackColor,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  if (rideConfirmState
                                                          .confirmRideDetails!
                                                          .tipAmount !=
                                                      '0')
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              top: 5.0),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          const CommonProximaNovaTextWidget(
                                                            text: "Tip Amount",
                                                            fontSize: 12,
                                                            color:
                                                                ApplicationColours
                                                                    .blackColor,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                          CommonProximaNovaTextWidget(
                                                            text:
                                                                '+ ₹ ${rideConfirmState.confirmRideDetails!.tipAmount}',
                                                            fontSize: 12,
                                                            color:
                                                                ApplicationColours
                                                                    .blackColor,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  if (rideConfirmState
                                                          .confirmRideDetails!
                                                          .isWalletChecked ==
                                                      'yes')
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              top: 5.0),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          const CommonProximaNovaTextWidget(
                                                            text:
                                                                "Wallet Amount",
                                                            fontSize: 12,
                                                            color:
                                                                ApplicationColours
                                                                    .blackColor,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                          CommonProximaNovaTextWidget(
                                                            text: (rideConfirmState
                                                                        .confirmRideDetails!
                                                                        .isWalletChecked ==
                                                                    'yes')
                                                                ? '- ₹ ${rideConfirmState.confirmRideDetails!.walletPartPayment}'
                                                                : '- ₹ ${rideConfirmState.confirmRideDetails!.grandTotal}',
                                                            fontSize: 12,
                                                            color:
                                                                ApplicationColours
                                                                    .blackColor,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 5.0),
                                                    child: (rideConfirmState
                                                                .tipAppliedLoad ==
                                                            true)
                                                        ? Shimmer.fromColors(
                                                            baseColor:
                                                                const Color
                                                                    .fromARGB(
                                                                    255,
                                                                    197,
                                                                    197,
                                                                    199),
                                                            highlightColor:
                                                                const Color
                                                                    .fromARGB(
                                                                    199,
                                                                    191,
                                                                    191,
                                                                    192),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                const CommonProximaNovaTextWidget(
                                                                  text:
                                                                      "Grand Total",
                                                                  fontSize: 12,
                                                                  color: ApplicationColours
                                                                      .blackColor,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                                CommonProximaNovaTextWidget(
                                                                  text:
                                                                      "₹ ${rideConfirmState.confirmRideDetails!.grandTotal}",
                                                                  fontSize: 12,
                                                                  color: ApplicationColours
                                                                      .blackColor,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                              ],
                                                            ),
                                                          )
                                                        : Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              const CommonProximaNovaTextWidget(
                                                                text:
                                                                    "Grand Total",
                                                                fontSize: 12,
                                                                color: ApplicationColours
                                                                    .blackColor,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                              CommonProximaNovaTextWidget(
                                                                text:
                                                                    "₹ ${rideConfirmState.confirmRideDetails!.grandTotal}",
                                                                fontSize: 12,
                                                                color: ApplicationColours
                                                                    .blackColor,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                            ],
                                                          ),
                                                  ),
                                                ],
                                              )),
                                        )
                                      ]),
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.topCenter,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Container(
                                  height: 6,
                                  width: 65,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: const Color(0xffD9D9D9)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              );
            }
          }),
        ));
  }
}

// GoogleMap(
//   markers: {
//     newMarker,
//     Marker(
//       markerId: const MarkerId('pickup'),
//       position: LatLng(
//         double.parse(rideConfirmState
//             .confirmRideDetails!
//             .sourceLatitude),
//         double.parse(rideConfirmState
//             .confirmRideDetails!
//             .sourceLongitude),
//       ),
//       infoWindow: const InfoWindow(
//           title: 'Pickup Location'),
//       icon:
//           BitmapDescriptor.defaultMarkerWithHue(
//               BitmapDescriptor.hueGreen),
//     ),
//     Marker(
//       markerId: const MarkerId('drop'),
//       position: LatLng(
//         double.parse(rideConfirmState
//             .confirmRideDetails!
//             .destinationLocations
//             .last
//             .lat),
//         double.parse(rideConfirmState
//             .confirmRideDetails!
//             .destinationLocations
//             .last
//             .lng),
//       ),
//       infoWindow: const InfoWindow(
//           title: 'Drop Location'),
//       icon:
//           BitmapDescriptor.defaultMarkerWithHue(
//               BitmapDescriptor.hueRed),
//     ),
//   },
//   polylines: rideConfirmState
//           .confirmPolylineCoordinates.isNotEmpty
//       ? {
//           Polyline(
//             startCap: Cap.roundCap,
//             endCap: Cap.roundCap,
//             width: 4,
//             color: Colors.black,
//             polylineId:
//                 const PolylineId('polyline'),
//             points: rideConfirmState
//                 .confirmPolylineCoordinates,
//           ),
//         }
//       : {},
//   initialCameraPosition: CameraPosition(
//     target: snapshot.requireData,
//     zoom: 18.4746,
//   ),
//   onMapCreated:
//       (GoogleMapController controller) {
//     if (_controller == null) {
//       _controller = controller;
//       _addedNotifier.value = true;
//     }
//   },
//   mapType: MapType.normal,
//   zoomControlsEnabled: false,
//   myLocationEnabled: true,
//   myLocationButtonEnabled: true,
//   padding: EdgeInsets.only(
//       top: MediaQuery.of(context).size.height *
//           0.47,
//       right:
//           10 // Adjust the percentage as needed
//       ),
// ),
// void getLocationListFromFirestore(String driverId) {
//   FirebaseFirestore.instance
//       .collection('driver_info')
//       .doc(driverId)
//       .snapshots()
//       .listen((docSnapshot) {
//     if (docSnapshot.exists) {
//       List<dynamic> locationList = docSnapshot.data()!['locationList'];

//       listOfLatLong = locationList
//           .map((location) => LatLng(
//               location['driver_latitude'], location['driver_longitude']))
//           .toList();
//       print("Stream Length ${listOfLatLong.length}");
//       _startTimer();
//     } else {
//       print('Document does not exist');
//     }
//   });
// }

// void _startTimer() {
//   // Set i to the last index of listOfLatLong
//   i = listOfLatLong.length - 2;
//   _markerTimer?.cancel();
//   _markerTimer = Timer.periodic(const Duration(milliseconds: 3000), (_) {
//     try {
//       // Check if i is less than 0, indicating that we have reached the beginning of the list
//       if (i < listOfLatLong.length - 2) {
//         // Reset i to the last index
//         i = listOfLatLong.length;
//       }
//       // Add the LatLng at index i to the stream
//       streamController.add(listOfLatLong[i++]);
//     } catch (e) {
//       print("Caught an error: $e");
//       // Additional error handling logic here
//     }
//   });
// }

// double bearingBetweenLocations(LatLng latLng1, LatLng latLng2) {
//   final lat1 = latLng1.latitude;
//   final lng1 = latLng1.longitude;
//   final lat2 = latLng2.latitude;
//   final lng2 = latLng2.longitude;

//   final fLat = degreeToRadians(lat1);
//   final fLong = degreeToRadians(lng1);
//   final tLat = degreeToRadians(lat2);
//   final tLong = degreeToRadians(lng2);

//   final dLon = tLong - fLong;
//   final degree = radiansToDegree(math.atan2(
//       math.sin(dLon) * math.cos(tLat),
//       math.cos(fLat) * math.sin(tLat) -
//           math.sin(fLat) * math.cos(tLat) * math.cos(dLon)));

//   return degree >= 0 ? degree : degree + 360;
// }

// double degreeToRadians(double latLong) {
//   return math.pi * latLong / 180.0;
// }

// double radiansToDegree(double latLong) {
//   return latLong * 180.0 / math.pi;
// }

// var newMarker = Marker(
//     markerId: const MarkerId('uniqueMarkerId'),
//     position: snapshot.data!,
//     rotation: bearingValue,
//     flat: true,
//     infoWindow:
//         const InfoWindow(title: 'Animated Marker'),
//     icon: markerIcon!);

// if (marker != null) {
//   bearingValue = bearingBetweenLocations(
//       newMarker.position, marker!.position);
// }
// marker =
//     newMarker.copyWith(rotationParam: bearingValue);

//need to uncomment
