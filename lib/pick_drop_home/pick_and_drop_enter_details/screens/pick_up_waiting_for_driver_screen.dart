import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:willcartfood/pick_drop_home/pick_and_drop_enter_details/screens/pick_drop_confirm_screen.dart';

import '../../../../../widgets/theme_spinner.dart';
import '../../../main_home/food_module/common_food/Widgets/network_image.dart';
import '../../../ride_module/ride_confirm/cubit/ride_confirm_cubit.dart';
import '../../../ride_module/ride_confirm/widgets/more_widget.dart';
import '../../../ride_module/ride_map/repository/ride_map_repository.dart';
import '../../../ride_module/ride_wait/widgets/cancel_reason_widget.dart';
import '../../../ride_module/ride_wait/widgets/cancel_ride_widget.dart';
import '../../../ride_module/ride_wait/widgets/dotted_circle_widget.dart';
import '../../../utility/constant/application_colours.dart';
import '../../../widgets/common_text_widget.dart';
import '../../../widgets/theme_elevated_button.dart';
import '../logic/pick_drop_details/cubit/tips/cubit/tips_and_rules_cubit.dart';
import '../logic/pick_drop_details/pick_drop_confirm_ride/cubit/pick_drop_confirm_ride_cubit.dart';
import '../wedgets/dotted_line.dart';

class PickUpWaitingForDriverScreen extends StatefulWidget {
  final bool? isPickAndDrop;
  final bool? isHome;
  final double? lat;
  final double? lng;
  final int? rideId;

  const PickUpWaitingForDriverScreen(
      {super.key,
      this.isPickAndDrop,
      this.isHome,
      this.rideId,
      this.lat,
      this.lng});

  @override
  State<PickUpWaitingForDriverScreen> createState() =>
      _PickUpWaitingForDriverScreenState();
}

class _PickUpWaitingForDriverScreenState
    extends State<PickUpWaitingForDriverScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  Timer? _timer;
  Timer? _cancelTimer;

  @override
  void initState() {
    super.initState();
    if (widget.isHome == true) {
      /*  context
          .read<RideConfirmCubit>()
          .fetchRideStatus(widget.rideId.toString(), payChange: '');*/
      //   print('Hello ONjsb');
    }
    _controller = AnimationController(
      vsync: this,
      duration:
          const Duration(seconds: 2), // Adjust animation duration as needed
    )..repeat(reverse: true);
    print("widget.rideId ${widget.rideId}");
    if (widget.rideId != 0) {
      context
          .read<PickDropConfirmRideCubit>()
          .fetchPickDropRideStatus(widget.rideId.toString(), payChange: '')
          .then((value) {});

      startCancelTimer();

      context.read<TipsAndRulesCubit>().getTipList('pickup_and_drop');
      context.read<TipsAndRulesCubit>().getFollowRulesList('pickup_and_drop');
      tripStatusTimer();
    }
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
        context
            .read<RideMapRepository>()
            .searchAgain(widget.rideId, 'pickanddrop');
        _cancelTimer?.cancel();
        Navigator.pop(context);
        startCancelTimer();
      });
      // Stop the timer
      _cancelTimer?.cancel();
    });
  }

  bool _isNavigating = false;

  void tripStatusTimer() {
    // Start a periodic timer to call fetchConfirmTripDetails every 2 seconds
    _timer?.cancel(); // Cancel previous timer if exists
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      context
          .read<PickDropConfirmRideCubit>()
          .changeTripStatus(widget.rideId.toString());
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    _cancelTimer?.cancel();
    super.dispose();
  }

  void _showPopup() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Popup Title'),
          content: const Text('Your timer has ended.'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Restart Timer'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: widget.isHome == true ? true : false,
      child: Scaffold(
        body: widget.rideId != 0
            ? BlocConsumer<PickDropConfirmRideCubit, PickDropConfirmRideState>(
                listener: (context, pickDropConfirmRideState) {
                  print('*8*******************************');
                  print(pickDropConfirmRideState.tripStatus);
                  print('*8*******************************');

                  if (!_isNavigating &&
                      pickDropConfirmRideState.tripStatus == 'Ride Cancelled') {
                    print("Cancel Success");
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
                      pickDropConfirmRideState.tripStatus != 'Ride Created' &&
                      pickDropConfirmRideState.tripStatus != 'Ride Cancelled') {
                    setState(() {
                      _isNavigating = true;
                    }); // Set flag to true before navigation
                    _timer?.cancel();
                    _cancelTimer?.cancel();
                    Navigator.of(context).pop();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PickAndDropRideConfirmScreen(
                            rideId: widget.rideId.toString(),
                            isHome: widget.isHome),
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
                  if (rideConfirmState.errorMessage != null &&
                      rideConfirmState.errorMessage!.isNotEmpty) {
                    return Center(
                      child: Text(rideConfirmState.errorMessage!),
                    );
                  } else {
                    if (rideConfirmState.addressSuccessLoad == true) {
                      final double sourceLatitudeC = double.parse(
                          rideConfirmState
                              .pickUPRideConfirmDataModel!.sourceLatitude
                              .toString());
                      final double sourceLongitude = double.parse(
                          rideConfirmState
                              .pickUPRideConfirmDataModel!.sourceLongitude);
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
                              zoom: 17.0,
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
                                      } else {
                                        Navigator.popUntil(
                                            context, (route) => route.isFirst);
                                      }
                                    },
                                    child: Container(
                                        width: 30,
                                        height: 30,
                                        decoration: const BoxDecoration(
                                            color: Color.fromARGB(
                                                255, 227, 224, 224)),
                                        child: const Icon(
                                            Icons.keyboard_arrow_left)),
                                  ),
                                )
                              : const SizedBox.shrink(),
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
                          // Positioned(
                          //   top: 80,
                          //   right: 20,
                          //   child: Container(
                          //     padding: const EdgeInsets.all(5),
                          //     decoration: BoxDecoration(boxShadow: [
                          //       BoxShadow(
                          //           color: Colors.grey.shade700,
                          //           blurRadius: 2,
                          //           offset: const Offset(0, 0.4),
                          //           spreadRadius: 1)
                          //     ], shape: BoxShape.circle, color: Colors.white),
                          //     child: MoreInfoWidget(
                          //       type: 'pick_drop',
                          //       rideId: rideConfirmState
                          //           .pickUPRideConfirmDataModel!.id,
                          //       cancellationAmount: rideConfirmState
                          //           .pickUPRideConfirmDataModel!
                          //           .cancellationAmount,
                          //     ),
                          //   ),
                          // ),
                          Center(
                            child: NetworkImageWidget(
                              image: rideConfirmState
                                  .pickUPRideConfirmDataModel!.vehicleImage,
                              width: 80,
                              height: 50,
                            ),
                          ),
                          BlocConsumer<RideConfirmCubit, RideConfirmState>(
                            listener: (context, state) {
                              if (state.cancelRideSuccess == true) {
                                _cancelTimer?.cancel();
                                Navigator.popUntil(
                                    context, (route) => route.isFirst);
                              }
                            },
                            builder: (context, state) {
                              return Positioned(
                                bottom: 50,
                                left: 20,
                                right: 20,
                                child: Align(
                                  alignment: Alignment.center,
                                  child: InkWell(
                                      child: ThemeElevatedButton(
                                    buttonName: "Cancel Request",
                                    backgroundColor: const Color(0xffFF3D3D),
                                    onPressed: () {
                                      if (widget.isHome == true) {
                                        if (state.confirmRideDetails != null) {
                                          print("object1231");

                                          cancelRideAsk(
                                              context,
                                              widget.rideId.toString(),
                                              "0",
                                              'pick_drop',
                                              '');
                                        }
                                      } else {
                                        cancelRideAsk(
                                            context,
                                            rideConfirmState
                                                .pickUPRideConfirmDataModel!.id,
                                            "0",
                                            'pick_drop',
                                            '');
                                      }
                                    },
                                  )),
                                ),
                              );
                            },
                          ),
                          DraggableScrollableSheet(
                            initialChildSize: 100 /
                                MediaQuery.of(context)
                                    .size
                                    .height, // Set initial height around 100
                            minChildSize:
                                0.1, // Minimum height ratio when fully collapsed
                            maxChildSize:
                                0.3, // Maximum height ratio when fully expanded
                            builder: (BuildContext context,
                                ScrollController scrollController) {
                              return SingleChildScrollView(
                                controller: scrollController,
                                child: Container(
                                  color: Colors.white,
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 8),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const SizedBox(
                                        height: 5,
                                      ),
                                      Container(
                                        height: 5,
                                        width: 150,
                                        margin: const EdgeInsets.symmetric(
                                            horizontal: 120),
                                        decoration: BoxDecoration(
                                            color: ApplicationColours.backColor,
                                            borderRadius:
                                                BorderRadius.circular(5)),
                                      ),
                                      const SizedBox(
                                        height: 5,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/pick_and_drop/sucess_tickpng.png",
                                            width: 16,
                                            height: 16,
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          CommonProximaNovaTextWidget(
                                            text: 'Trip Booked!',
                                            fontSize: 14,
                                            fontWeight: FontWeight.w700,
                                            color:
                                                ApplicationColours.greenColor,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 6,
                                      ),
                                      const Align(
                                        alignment: Alignment.center,
                                        child: CommonProximaNovaTextWidget(
                                          text: 'Searching for the Driver.....',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const Divider(
                                        height: 0.5,
                                        thickness: 0.5,
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      // Align(
                                      //   alignment: Alignment.center,
                                      //   child: TweenAnimationBuilder<Duration>(
                                      //     duration: _timerDuration,
                                      //     // tween: Tween(
                                      //     //   begin: _timerDuration,
                                      //     //   end: Duration.zero,
                                      //     // ),
                                      //     onEnd: () {
                                      //       print('Timer ended');
                                      //       _showPopup();
                                      //     },
                                      //     builder: (BuildContext context,
                                      //         Duration value, Widget? child) {
                                      //       final minutes = value.inMinutes;
                                      //       final seconds = value.inSeconds % 60;
                                      //       return Padding(
                                      //         padding: const EdgeInsets.symmetric(
                                      //             vertical: 5),
                                      //         child: Text(
                                      //           seconds < 10
                                      //               ? 'Booking Can be cancelled within 0$minutes : 0$seconds Seconds'
                                      //               : 'Booking Can be cancelled within 0$minutes : $seconds Seconds',
                                      //         ),
                                      //       );
                                      //     },
                                      //   ),
                                      // ),
                                      CommonProximaNovaTextWidget(
                                        text:
                                            'OrderId : ${rideConfirmState.pickUPRideConfirmDataModel!.bookingId}',
                                        color: ApplicationColours.blackColor,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      const SizedBox(
                                        height: 6,
                                      ),
                                      const CommonProximaNovaTextWidget(
                                        text: 'Mapping',
                                        color: ApplicationColours.blackColor,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                      ),
                                      const SizedBox(
                                        height: 6,
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              SvgPicture.asset(
                                                  'assets/pick_and_drop/svg_data/pickL.svg',
                                                  height: 20,
                                                  width: 22),
                                              SizedBox(
                                                height: 20,
                                                width: 1,
                                                child: CustomPaint(
                                                    size: const Size(
                                                        1, double.infinity),
                                                    painter:
                                                        DashedLineVerticalPainter()),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Flexible(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                CommonProximaNovaTextWidget(
                                                  text:
                                                      '${rideConfirmState.pickUPRideConfirmDataModel!.contactName} - ${rideConfirmState.pickUPRideConfirmDataModel!.contactNumber}',
                                                  fontSize: 12,
                                                  color: ApplicationColours
                                                      .blackColor,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                                CommonProximaNovaTextWidget(
                                                  text: rideConfirmState
                                                      .pickUPRideConfirmDataModel!
                                                      .fromLocation,
                                                  fontSize: 12,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      ListView.builder(
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          padding: const EdgeInsets.all(0),
                                          shrinkWrap: true,
                                          itemCount: rideConfirmState
                                              .pickUPRideConfirmDataModel!
                                              .pickUpDestinationLocation
                                              .length,
                                          itemBuilder: (BuildContext context,
                                              int index) {
                                            return Column(
                                              children: [
                                                Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        SvgPicture.asset(
                                                            'assets/pick_and_drop/svg_data/dropL.svg',
                                                            height: 20,
                                                            width: 20),
                                                        index ==
                                                                rideConfirmState
                                                                        .pickUPRideConfirmDataModel!
                                                                        .pickUpDestinationLocation
                                                                        .length -
                                                                    1
                                                            ? const SizedBox(
                                                                height: 0,
                                                              )
                                                            : SizedBox(
                                                                height: 20,
                                                                width: 1,
                                                                child: CustomPaint(
                                                                    size: const Size(
                                                                        1,
                                                                        double
                                                                            .infinity),
                                                                    painter:
                                                                        DashedLineVerticalPainter()),
                                                              ),
                                                      ],
                                                    ),
                                                    const SizedBox(
                                                      width: 10,
                                                    ),
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          CommonProximaNovaTextWidget(
                                                            text:
                                                                '${rideConfirmState.pickUPRideConfirmDataModel!.pickUpDestinationLocation[index].personname} - ${rideConfirmState.pickUPRideConfirmDataModel!.pickUpDestinationLocation[index].personNumber}',
                                                            fontSize: 12,
                                                            color:
                                                                ApplicationColours
                                                                    .blackColor,
                                                            fontWeight:
                                                                FontWeight.w700,
                                                          ),
                                                          CommonProximaNovaTextWidget(
                                                            text: rideConfirmState
                                                                .pickUPRideConfirmDataModel!
                                                                .pickUpDestinationLocation[
                                                                    index]
                                                                .address,
                                                            fontSize: 12,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            );
                                          }),
                                      const SizedBox(
                                        height: 6,
                                      ),
                                      const Divider(
                                        height: 0.5,
                                        thickness: 0.5,
                                      ),
                                      const SizedBox(
                                        height: 6,
                                      ),
                                      Wrap(
                                        children: [
                                          const CommonProximaNovaTextWidget(
                                            text: 'Goods Type : ',
                                            fontSize: 12,
                                          ),
                                          CommonProximaNovaTextWidget(
                                            text: rideConfirmState
                                                .pickUPRideConfirmDataModel!
                                                .goodsType,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      BlocConsumer<RideConfirmCubit,
                                          RideConfirmState>(
                                        listener: (context, state) {
                                          if (state.cancelRideSuccess == true) {
                                            _cancelTimer?.cancel();
                                            Navigator.popUntil(context,
                                                (route) => route.isFirst);
                                          }
                                        },
                                        builder: (context, state) {
                                          return Align(
                                            alignment: Alignment.center,
                                            child: InkWell(
                                              onTap: () {
                                                if (widget.isHome == true) {
                                                  if (state
                                                          .confirmRideDetails !=
                                                      null) {
                                                    print("object1231");

                                                    cancelRideAsk(
                                                        context,
                                                        widget.rideId
                                                            .toString(),
                                                        "0",
                                                        'pick_drop',
                                                        '');
                                                  }
                                                } else {
                                                  cancelRideAsk(
                                                      context,
                                                      rideConfirmState
                                                          .pickUPRideConfirmDataModel!
                                                          .id,
                                                      "0",
                                                      'pick_drop',
                                                      '');
                                                }
                                              },
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.all(10),
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                    border: Border.all(
                                                        color:
                                                            ApplicationColours
                                                                .blackColor,
                                                        width: 1)),
                                                child:
                                                    const CommonProximaNovaTextWidget(
                                                  text: 'Cancel Ride',
                                                  color: ApplicationColours
                                                      .redTextColor,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                      const SizedBox(
                                        height: 20,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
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
                      target: LatLng(widget.lat ?? 0, widget.lng ?? 0),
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
                      "assets/images/Search here.png",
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
