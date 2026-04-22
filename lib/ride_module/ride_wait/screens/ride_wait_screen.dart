import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';
import '../../../main_home/food_module/common_food/Widgets/network_image.dart';
import '../../ride_confirm/cubit/ride_confirm_cubit.dart';
import '../../ride_confirm/screens/ride_confirm_screen.dart';
import '../../ride_confirm/widgets/more_widget.dart';
import '../../ride_map/repository/ride_map_repository.dart';
import '../widgets/cancel_ride_widget.dart';
import '../widgets/dotted_circle_widget.dart';

class RideWaitScreen extends StatefulWidget {
  final String rideId;
  final bool? isHome;
  final double? latitude;
  final double? longitude;

  const RideWaitScreen(
      {super.key,
      required this.rideId,
      this.isHome,
      this.latitude,
      this.longitude});

  static const routeName = 'rideWaitScreen';

  @override
  State<RideWaitScreen> createState() => _RideWaitScreenState();
}

class _RideWaitScreenState extends State<RideWaitScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  Timer? _timer;
  Timer? _cancelTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration:
          const Duration(seconds: 1), // Adjust animation duration as needed
    )..repeat(reverse: true);
    if (widget.rideId != "0") {
      context.read<RideConfirmCubit>().fetchRideStatus(widget.rideId.toString(),
          payChange: '', fromWait: 'yes');
      context.read<RideConfirmCubit>().getTipList('cab');
      context.read<RideConfirmCubit>().getFollowRulesList('cab');
      startCancelTimer();
      tripStatusTimer();
    }
  }

  bool _isNavigating = false;

  void tripStatusTimer() {
    // Start a periodic timer to call fetchConfirmTripDetails every 2 seconds
    _timer?.cancel(); // Cancel previous timer if exists
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      context.read<RideConfirmCubit>().changeTripStatus(widget.rideId);
    });
  }

  void startCancelTimer() {
    // Start a timer that runs every 3 minutes
    _cancelTimer = Timer.periodic(const Duration(minutes: 1), (timer) {
      // After 3 minutes, show the modal
      cancelRideDialog(context, () {
        _cancelTimer?.cancel();
        Navigator.pop(context);
        startCancelTimer();
      }, () {
        context.read<RideMapRepository>().searchAgain(widget.rideId, 'cab');
        _cancelTimer?.cancel();
        Navigator.pop(context);
        startCancelTimer();
      });
      // // Stop the timer
      _cancelTimer?.cancel();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _cancelTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: widget.isHome == true ? true : false,
      child: Scaffold(
        body: widget.rideId != "0"
            ? BlocConsumer<RideConfirmCubit, RideConfirmState>(
                listener: (context, rideConfirmState) {
                  if (!_isNavigating &&
                      rideConfirmState.addressSuccessLoad == true &&
                      rideConfirmState.cancelRideSuccess == true) {
                    if (mounted) {
                      setState(() {
                        _isNavigating = true;
                      }); // Set flag to true before navigation
                    }
                    _timer?.cancel();
                    _cancelTimer?.cancel();

                    Navigator.popUntil(context, (route) => route.isFirst);
                    if (mounted) {
                      setState(() {
                        _isNavigating = false;
                      });
                    }
                    // });
                  }
                  if (!_isNavigating &&
                      rideConfirmState.addressSuccessLoad == true &&
                      rideConfirmState.tripStatus == 'Cancelled') {
                    if (mounted) {
                      setState(() {
                        _isNavigating = true;
                      }); // Set flag to true before navigation
                    }
                    _timer?.cancel();
                    _cancelTimer?.cancel();

                    Navigator.popUntil(context, (route) => route.isFirst);
                    if (mounted) {
                      setState(() {
                        _isNavigating = false;
                      });
                    }
                    // });
                  }
                  if (!_isNavigating &&
                      rideConfirmState.addressSuccessLoad == true &&
                      (rideConfirmState.tripStatus != 'Ride Created') &&
                      rideConfirmState.tripStatus != 'Cancelled') {
                    if (mounted) {
                      setState(() {
                        _isNavigating = true;
                      });
                    }
                    _timer?.cancel();
                    _cancelTimer?.cancel();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RideConfirmScreen(
                            rideId: widget.rideId, isHome: widget.isHome),
                      ),
                    ).then((_) {
                      // Reset flag when navigation is complete
                      if (mounted) {
                        setState(() {
                          _isNavigating = false;
                        });
                      }
                    });
                  }
                },
                builder: (context, rideConfirmState) {
                  if (rideConfirmState.errorMessage.isNotEmpty) {
                    return Center(
                      child: Text(rideConfirmState.errorMessage),
                    );
                  } else {
                    if (rideConfirmState.addressSuccessLoad == true) {
                      final double sourceLatitudeC = double.parse(
                          rideConfirmState.confirmRideDetails!.sourceLatitude
                              .toString());
                      final double sourceLongitude = double.parse(
                          rideConfirmState.confirmRideDetails!.sourceLongitude);
                      return Stack(
                        children: [
                          GoogleMap(
                            compassEnabled: false,
                            scrollGesturesEnabled: false,
                            mapToolbarEnabled: false,
                            rotateGesturesEnabled: false,
                            zoomGesturesEnabled: false,
                            zoomControlsEnabled: false,
                            liteModeEnabled: true,
                            mapType: MapType.normal,
                            initialCameraPosition: CameraPosition(
                              target: LatLng(sourceLatitudeC, sourceLongitude),
                              zoom: 16.0,
                            ),
                          ),
                          Center(
                            child: CustomPaint(
                              size: const Size(200, 200),
                              painter:
                                  DottedCirclePainter(animation: _controller),
                            ),
                          ),
                          widget.isHome == true
                              ? Positioned(
                                  top: 40,
                                  left: 20,
                                  child: GestureDetector(
                                    onTap: () {
                                      if (widget.isHome == true) {
                                        Navigator.pop(context);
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
                          Positioned(
                            top: 80,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: CommonProximaNovaTextWidget(
                                textAlign: TextAlign.center,
                                text: rideConfirmState
                                            .confirmRideDetails!.scheduleType ==
                                        'yes'
                                    ? 'Rider will notify before 2hours of your pickup scheduled time & If there is no riders available than your ride will be automatically cancelled!'
                                    : 'Searching for Riders!',
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 80,
                            right: 20,
                            child: Container(
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(boxShadow: [
                                BoxShadow(
                                    color: Colors.grey.shade700,
                                    blurRadius: 2,
                                    offset: const Offset(0, 0.4),
                                    spreadRadius: 1)
                              ], shape: BoxShape.circle, color: Colors.white),
                              child: MoreInfoWidget(
                                type: 'cab',
                                rideId: rideConfirmState.confirmRideDetails!.id,
                                cancellationAmount: rideConfirmState
                                    .confirmRideDetails!.cancellationAmount,
                              ),
                            ),
                          ),
                          /* Positioned(
                            bottom: 50,
                            left: 0,
                            right: 0,
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 50.0),
                              child: rideConfirmState.cancelRideLoad == false
                                  ? ThemeElevatedButton(
                                      buttonName: "Cancel Request",
                                      backgroundColor: const Color(0xffFF3D3D),
                                      onPressed: () {
                                        // cancelRideDialog(context);
                                        cancelRideAsk(
                                            context,
                                            rideConfirmState
                                                .confirmRideDetails!.id,
                                            rideConfirmState.confirmRideDetails!
                                                .cancellationAmount,
                                            'cab',
                                            '');
                                      },
                                    )
                                  : const ThemeLoadingButton(
                                      color: Color(0xffFF3D3D)),
                            ),
                          ),*/
                          Center(
                            child: NetworkImageWidget(
                                image: rideConfirmState
                                    .confirmRideDetails!.vehicleImage,
                                width: 80,
                                height: 50,
                                fit: BoxFit.contain),
                          )
                        ],
                      );
                    } else {
                      return const Center(
                        child: ThemeSpinner(),
                      );
                    }
                  }
                },
              )
            : Stack(
                children: [
                  GoogleMap(
                    compassEnabled: false,
                    scrollGesturesEnabled: false,
                    mapToolbarEnabled: false,
                    rotateGesturesEnabled: false,
                    zoomGesturesEnabled: false,
                    zoomControlsEnabled: false,
                    liteModeEnabled: true,
                    mapType: MapType.normal,
                    initialCameraPosition: CameraPosition(
                      target:
                          LatLng(widget.latitude ?? 0, widget.longitude ?? 0),
                      zoom: 17.0,
                    ),
                  ),
                  Center(
                    child: CustomPaint(
                      size: const Size(200, 200),
                      painter: DottedCirclePainter(animation: _controller),
                    ),
                  ),
                  const SizedBox.shrink(),
                  const Positioned(
                    top: 80,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: CommonProximaNovaTextWidget(
                        text: 'Searching for Drivers!',
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Center(
                    child: Image.asset(
                      "assets/images/searching.png",
                      width: 80,
                      height: 50,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
