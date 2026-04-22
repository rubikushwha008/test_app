import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

import '../../../main_home/food_module/common_food/Widgets/network_image.dart';
import '../../../pick_drop_home/pick_and_drop_enter_details/screens/show_vehicle_info_widget.dart';
import '../../../pick_drop_home/pick_and_drop_enter_details/wedgets/pick_date_and_time_widget.dart';
import '../../book_ride/cubit/select_ride_address_cubit.dart';
import '../../payment_method/cubit/payment_method_cubit.dart';
import '../../ride_wait/screens/ride_wait_screen.dart';
import '../cubit/ride_coupons_cubit.dart';
import '../cubit/ride_map_cubit.dart';
import '../model/near_by_riders_model.dart';
import '../widgets/common_trip_button_widget.dart';
import '../widgets/ride_date_time_widget.dart';
import '../widgets/ride_map_screen_widget.dart';
import '../widgets/schedule_trip_widget.dart';
import '../widgets/selected_address_widget.dart';
import 'schedule_success_screen.dart';

class RideMapScreen extends StatefulWidget {
  RideMapScreen({super.key, this.lat, this.lng});

  double? lat;
  double? lng;
  static const routeName = 'rideMapScreen';

  @override
  State<RideMapScreen> createState() => _RideMapScreenState();
}

class _RideMapScreenState extends State<RideMapScreen>
    with SingleTickerProviderStateMixin {
// Initialize the DraggableScrollableController.
// This will be used to get and control the state of the sheet
  late final AnimationController _animController;
  final dragController = DraggableScrollableController();
  final double maxScrollHeight = 0.60;
  final double minScrollHeight = 0.45;
  bool tripSelected = false;
  bool _isModalOpened = false;

  // String forWhomSelected = 'Myself';

  @override
  void initState() {
    super.initState();
    setState(() {
      _isModalOpened = false;
    });

    // Initialize the animation controller
    _animController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    final selectRideAddressState = context.read<SelectRideAddressCubit>().state;
    context.read<RideMapCubit>().loadPolyline(selectRideAddressState);
    context.read<RideMapCubit>().initialState();
    context.read<RideCouponsCubit>().initialState();
    context.read<RideCouponsCubit>().fetchRideCoupons(showLoading: true);
    final rideMapState = context.read<RideMapCubit>().state;

    if (rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet
            .split('.')[0] !=
        '0') {
      context.read<PaymentMethodCubit>().updatePaymentMethod("Wallet");
    } else {
      context.read<PaymentMethodCubit>().updatePaymentMethod("COD");
    }
  }

// Dispose the controllers to prevent memory leaks

  void preDisposeCleanup() {
    context.read<RideMapCubit>().resetState();
    context.read<RideCouponsCubit>().resetState();
    context.read<SelectRideAddressCubit>().resetState();
  }

  @override
  void dispose() {
    _animController.dispose();
    dragController.dispose();
    super.dispose();
  }

  String removeCommas(String value) {
    return value.replaceAll(',', '');
  }

  double tryParseDouble(String value) {
    try {
      return double.parse(removeCommas(value));
    } catch (e) {
      print('Error parsing double: $e');
      return 0.0;
    }
  }

  LatLngBounds calculateBounds(
      List<LatLng> polylineCoordinates, Set<Marker> markers) {
    double southWestLat = polylineCoordinates
        .map((c) => c.latitude)
        .reduce((a, b) => a < b ? a : b);
    double southWestLng = polylineCoordinates
        .map((c) => c.longitude)
        .reduce((a, b) => a < b ? a : b);
    double northEastLat = polylineCoordinates
        .map((c) => c.latitude)
        .reduce((a, b) => a > b ? a : b);
    double northEastLng = polylineCoordinates
        .map((c) => c.longitude)
        .reduce((a, b) => a > b ? a : b);

    return LatLngBounds(
      southwest: LatLng(southWestLat, southWestLng),
      northeast: LatLng(northEastLat, northEastLng),
    );
  }

  @override
  Widget build(BuildContext context) {
    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () async {
        // This method is called when the user tries to navigate back.
        if (tripSelected) {
          // If tripSelected is true, change its state to false and do not pop the screen.
          setState(() {
            tripSelected = false;
          });
          // Returning false prevents the screen from being popped.
          return false;
        } else {
          // If tripSelected is false, allow the screen to be popped.
          return true;
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<RideMapCubit, RideMapState>(
          listener: (context, rideMapState) {
            // Correct approach: Schedule the setState call.
            // if (!_isModalOpened &&
            //     rideMapState.tripSuccessLoaded == true &&
            //     rideMapState.rideMapTrips!.pickUpUserDataModel.availableVehicles
            //         .isEmpty) {
            //   // Set flag before showing modal
            //   setState(() {
            //     _isModalOpened = true;
            //   });

            //   // Show modal
            //   showModalBottomSheet<void>(
            //     context: context,
            //     isDismissible: false,
            //     builder: (BuildContext context) {
            //       return NoTripsWidget(
            //           message: rideMapState.rideMapTrips!.message);
            //     },
            //   ).then((_) {
            //     // Reset flag when modal is dismissed.
            //     setState(() {
            //       _isModalOpened = false;
            //     });
            //   });
            // }
          },
          builder: (context, rideMapState) {
            if (rideMapState.isLoading == true) {
              return const ThemeSpinner();
            } else if (rideMapState.errorMessage.isNotEmpty) {
              return Center(
                child: Text(rideMapState.errorMessage),
              );
            } else if (rideMapState.tripSuccessLoaded == true) {
              return BlocBuilder<SelectRideAddressCubit,
                  SelectRideAddressState>(
                builder: (context, selectRideAddress) {
                  // print(selectRideAddress.dropSelectAddress);
                  return Stack(
                    children: [
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.60,
                        child: GoogleMap(
                          mapType: MapType.normal,
                          zoomControlsEnabled: false,
                          // onMapCreated: (GoogleMapController controller) {
                          //   if (rideMapState.polylineCoordinates.isNotEmpty ||
                          //       rideMapState.markers.isNotEmpty) {
                          //     LatLngBounds bounds = calculateBounds(
                          //         rideMapState.polylineCoordinates,
                          //         Set<Marker>.from(rideMapState.markers));
                          //     controller.animateCamera(
                          //       CameraUpdate.newLatLngBounds(bounds,
                          //           MediaQuery.of(context).size.width * 0.40),
                          //     );
                          //   }
                          // },
                          myLocationEnabled: true,
                          myLocationButtonEnabled: true,
                          // padding: EdgeInsets.only(
                          //     top: MediaQuery.of(context).size.height * 0.40,
                          //     right: 10 // Adjust the percentage as needed
                          //     ),
                          initialCameraPosition: CameraPosition(
                            target: LatLng(
                                selectRideAddress.pickupSelectAddress!.lat,
                                selectRideAddress.pickupSelectAddress!.lng),
                            zoom: 16.5,
                          ),
                          minMaxZoomPreference: MinMaxZoomPreference(12, 16.5),
                          markers: Set<Marker>.from(rideMapState.markers),
                          polylines: rideMapState.polylineCoordinates.isNotEmpty
                              ? {
                                  Polyline(
                                    startCap: Cap.roundCap,
                                    endCap: Cap.roundCap,
                                    width: 4,
                                    color: Colors.black,
                                    polylineId: const PolylineId('polyline'),
                                    points: rideMapState.polylineCoordinates,
                                  ),
                                }
                              : {},
                        ),
                      ),
                      if (_isModalOpened == false)
                        DraggableScrollableSheet(
                          controller: dragController,
                          initialChildSize: minScrollHeight,
                          minChildSize: minScrollHeight,
                          maxChildSize: maxScrollHeight,
                          snap: true,
                          snapAnimationDuration:
                              const Duration(milliseconds: 150),
                          builder: (BuildContext context,
                              ScrollController scrollController) {
                            dragController.addListener(() {
                              final newSize = dragController.size;

                              final scrollPosition =
                                  ((newSize - minScrollHeight) /
                                          (maxScrollHeight - minScrollHeight))
                                      .clamp(0.0, 1.0);

                              _animController.animateTo(scrollPosition,
                                  duration: Duration.zero);
                            });

                            return Stack(
                              children: [
                                Container(
                                  padding:
                                      const EdgeInsets.fromLTRB(0, 30, 0, 0),
                                  decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(16),
                                      topRight: Radius.circular(16),
                                    ),
                                    color: Colors.white,
                                  ),
                                  child: SingleChildScrollView(
                                    controller: scrollController,
                                    child: Column(
                                      children: [
                                        5.ph,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                                height: 40,
                                                width: 40,
                                                color: Colors.transparent),
                                            const CommonProximaNovaTextWidget(
                                              text: "Choose a Vehicle",
                                              fontWeight: FontWeight.w600,
                                              fontSize: 16,
                                            ),
                                            InkWell(
                                              onTap: () {
                                                showModalBottomSheet(
                                                  context: context,
                                                  isScrollControlled: true,
                                                  enableDrag: false,
                                                  isDismissible: false,
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  builder:
                                                      (BuildContext context) {
                                                    return SafeArea(
                                                      bottom: true,
                                                      child: StatefulBuilder(
                                                          builder: (context,
                                                              myState) {
                                                        return RidePickDateTimeSheet(
                                                          onTapOnClose: () {
                                                            context
                                                                .read<
                                                                    RideMapCubit>()
                                                                .rideClearDateTime();
                                                            Navigator.pop(
                                                                context);
                                                          },
                                                          onTapTime: () async {
                                                            context
                                                                .read<
                                                                    RideMapCubit>()
                                                                .ridePickTime(
                                                                    context);
                                                          },
                                                          onTapDate: () async {
                                                            context
                                                                .read<
                                                                    RideMapCubit>()
                                                                .ridePickDate(
                                                                    context);
                                                          },
                                                        );
                                                      }),
                                                    );
                                                  },
                                                );
                                              },
                                              child: Container(
                                                margin: const EdgeInsets.only(
                                                    right: 10, top: 10),
                                                height: 40,
                                                width: 40,
                                                decoration: ShapeDecoration(
                                                  color: Colors.white,
                                                  shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              9)),
                                                  shadows: const [
                                                    BoxShadow(
                                                      color: Color(0x19000000),
                                                      blurRadius: 3,
                                                      offset: Offset(0, 0),
                                                      spreadRadius: 1,
                                                    )
                                                  ],
                                                ),
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Image.asset(
                                                    'assets/pick_and_drop/schedule.png',
                                                    height: 20,
                                                    width: 30,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        10.ph,
                                        tripSelected == false
                                            ? ListView.builder(
                                                physics:
                                                    const NeverScrollableScrollPhysics(),
                                                shrinkWrap: true,
                                                padding: EdgeInsets.zero,
                                                itemCount: rideMapState
                                                    .rideMapTrips!
                                                    .pickUpUserDataModel
                                                    .availableVehicles
                                                    .length,
                                                itemBuilder: (context, index) {
                                                  AvailableVehicleModel trip =
                                                      rideMapState
                                                              .rideMapTrips!
                                                              .pickUpUserDataModel
                                                              .availableVehicles[
                                                          index];
                                                  return Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(vertical: 6),
                                                    child: GestureDetector(
                                                      onTap: () async {
                                                        context.read<RideMapCubit>().setTripType(
                                                            type: rideMapState
                                                                    .rideMapTrips!
                                                                    .pickUpUserDataModel
                                                                    .availableVehicles[
                                                                index],
                                                            selectRideAddressState:
                                                                selectRideAddress);
                                                      },
                                                      child: TripDataWidget(
                                                        data: trip,
                                                        index: trip.id,
                                                        selected: rideMapState
                                                            .selectedTripType!
                                                            .id,
                                                      ),
                                                    ),
                                                  );
                                                },
                                              )
                                            : Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    const SelectedAddressWidget(),
                                                    10.ph,
                                                    Container(
                                                      decoration: BoxDecoration(
                                                          border: Border.all(
                                                              color:
                                                                  Colors.black),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(6)),
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal:
                                                                    10.0),
                                                        child: ListTile(
                                                          minLeadingWidth: 10,
                                                          dense: true,
                                                          contentPadding:
                                                              EdgeInsets.zero,
                                                          visualDensity:
                                                              const VisualDensity(
                                                                  vertical: 2.0,
                                                                  horizontal:
                                                                      0.0),
                                                          leading:
                                                              NetworkImageWidget(
                                                            image: rideMapState
                                                                .selectedTripType!
                                                                .vehicleImage,
                                                            width: 55,
                                                            height: 34,
                                                            fit: BoxFit.contain,
                                                          ),
                                                          title:
                                                              CommonProximaNovaTextWidget(
                                                            text: rideMapState
                                                                .selectedTripType!
                                                                .vehicleName,
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                          subtitle: Row(
                                                            children: [
                                                              Image.asset(
                                                                'assets/taxi_user/person.png',
                                                                width: 10,
                                                                height: 10,
                                                              ),
                                                              CommonProximaNovaTextWidget(
                                                                  text:
                                                                      ' ${rideMapState.selectedTripType!.maxNumberOfPersons} person',
                                                                  fontSize: 9,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                  color: const Color(
                                                                      0xff3A3A3A)),
                                                              if (rideMapState
                                                                      .selectedTripType!
                                                                      .estimatedTimeMinutes !=
                                                                  '')
                                                                CommonProximaNovaTextWidget(
                                                                    text:
                                                                        ' ${rideMapState.selectedTripType!.estimatedTimeMinutes} away',
                                                                    fontSize: 9,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    color: const Color(
                                                                        0xff3A3A3A))
                                                            ],
                                                          ),
                                                          trailing: SizedBox(
                                                            width: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width *
                                                                0.30,
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .end,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .center,
                                                              children: [
                                                                CommonProximaNovaTextWidget(
                                                                  text:
                                                                      '₹ ${rideMapState.selectedTripType!.fareDetails.grandTotal} ',
                                                                  fontSize: 16,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                                GestureDetector(
                                                                  onTap: () {
                                                                    showDialog(
                                                                      context:
                                                                          context,
                                                                      builder:
                                                                          (BuildContext
                                                                              context) {
                                                                        return ShowVechicleInfoWdget(
                                                                          fareDetails: rideMapState
                                                                              .selectedTripType!
                                                                              .fareDetails,
                                                                        );
                                                                      },
                                                                    );
                                                                  },
                                                                  child:
                                                                      const Icon(
                                                                    Icons
                                                                        .info_outline,
                                                                    color: Color(
                                                                        0xffF29D00),
                                                                    size: 15,
                                                                  ),
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        CommonTripButtonWidget(
                                                            title: rideMapState
                                                                        .forWhom ==
                                                                    'someone'
                                                                ? 'Someone'
                                                                : 'Ride for Myself',
                                                            image: rideMapState
                                                                        .forWhom ==
                                                                    'Someone'
                                                                ? 'assets/taxi_user/someone.png'
                                                                : 'assets/taxi_user/human.png',
                                                            onTap: () {
                                                              showModalBottomSheet(
                                                                isDismissible:
                                                                    false,
                                                                context:
                                                                    context,
                                                                isScrollControlled:
                                                                    true,
                                                                enableDrag:
                                                                    false,
                                                                backgroundColor:
                                                                    Colors
                                                                        .transparent,
                                                                builder:
                                                                    (BuildContext
                                                                        context) {
                                                                  return SafeArea(
                                                                    bottom:
                                                                        true,
                                                                    child: StatefulBuilder(builder:
                                                                        (context,
                                                                            myState) {
                                                                      return const ForWhomSheet();
                                                                    }),
                                                                  );
                                                                },
                                                              );
                                                            }),
                                                        BlocBuilder<
                                                            RideCouponsCubit,
                                                            RideCouponsState>(
                                                          builder: (context,
                                                              couponState) {
                                                            return CommonTripButtonWidget(
                                                                type: 'Coupons',
                                                                title: couponState
                                                                        .appliedCouponCode!
                                                                        .isEmpty
                                                                    ? 'Coupons'
                                                                    : couponState
                                                                        .appliedCouponCode!,
                                                                image:
                                                                    'assets/images/discount.png',
                                                                onTap: () {
                                                                  showModalBottomSheet(
                                                                    context:
                                                                        context,
                                                                    isScrollControlled:
                                                                        true,
                                                                    backgroundColor:
                                                                        Colors
                                                                            .transparent,
                                                                    enableDrag:
                                                                        false,
                                                                    builder:
                                                                        (BuildContext
                                                                            context) {
                                                                      return SafeArea(
                                                                        bottom:
                                                                            true,
                                                                        child: StatefulBuilder(builder:
                                                                            (context,
                                                                                setState) {
                                                                          return const CouponSheet();
                                                                        }),
                                                                      );
                                                                    },
                                                                  );
                                                                });
                                                          },
                                                        ),
                                                      ],
                                                    ),
                                                    if (rideMapState.forWhom ==
                                                        'someone')
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 8.0,
                                                                bottom: 8.0),
                                                        child: RichText(
                                                            textAlign: TextAlign
                                                                .center,
                                                            text: TextSpan(
                                                                children: [
                                                                  const WidgetSpan(
                                                                      child:
                                                                          CommonProximaNovaTextWidget(
                                                                    text:
                                                                        "Booking For :",
                                                                    fontSize:
                                                                        12,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                  )),
                                                                  WidgetSpan(
                                                                      child:
                                                                          CommonProximaNovaTextWidget(
                                                                    text:
                                                                        "  ${rideMapState.forWhomName!.text}-${rideMapState.forWhomMobile!.text}",
                                                                    fontSize:
                                                                        12,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  )),
                                                                  WidgetSpan(
                                                                      child:
                                                                          InkWell(
                                                                    onTap: () {
                                                                      showModalBottomSheet(
                                                                        context:
                                                                            context,
                                                                        isScrollControlled:
                                                                            true,
                                                                        isDismissible:
                                                                            false,
                                                                        enableDrag:
                                                                            false,
                                                                        backgroundColor:
                                                                            Colors.transparent,
                                                                        builder:
                                                                            (BuildContext
                                                                                context) {
                                                                          return SafeArea(
                                                                            bottom:
                                                                                true,
                                                                            child:
                                                                                StatefulBuilder(builder: (context, myState) {
                                                                              return const ForSomeoneSheet();
                                                                            }),
                                                                          );
                                                                        },
                                                                      );
                                                                    },
                                                                    child:
                                                                        const Padding(
                                                                      padding: EdgeInsets.only(
                                                                          left:
                                                                              5.0),
                                                                      child:
                                                                          Icon(
                                                                        Icons
                                                                            .edit,
                                                                        color: Color(
                                                                            0xff4763FF),
                                                                        size:
                                                                            14,
                                                                      ),
                                                                    ),
                                                                  ))
                                                                ])),
                                                      ),
                                                    BlocBuilder<
                                                        RideCouponsCubit,
                                                        RideCouponsState>(
                                                      builder: (context,
                                                          couponState) {
                                                        {
                                                          return BlocBuilder<
                                                              PaymentMethodCubit,
                                                              PaymentMethodState>(
                                                            builder: (context,
                                                                paymentState) {
                                                              return Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .only(
                                                                        left:
                                                                            5.0,
                                                                        right:
                                                                            5.0),
                                                                child:
                                                                    Container(
                                                                        padding: const EdgeInsets
                                                                            .all(
                                                                            8),
                                                                        decoration: BoxDecoration(
                                                                            boxShadow: const [
                                                                              BoxShadow(
                                                                                color: Color(0x26000000),
                                                                                blurRadius: 4,
                                                                                offset: Offset(0, 0),
                                                                                spreadRadius: 0,
                                                                              ),
                                                                            ],
                                                                            color: Colors
                                                                                .white,
                                                                            borderRadius: BorderRadius.circular(
                                                                                5)),
                                                                        child:
                                                                            Column(
                                                                          children: [
                                                                            Row(
                                                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                              children: [
                                                                                const CommonProximaNovaTextWidget(
                                                                                  text: "Ride Amount",
                                                                                  fontSize: 12,
                                                                                  color: ApplicationColours.blackColor,
                                                                                  fontWeight: FontWeight.w400,
                                                                                ),
                                                                                CommonProximaNovaTextWidget(
                                                                                  text: '₹ ${rideMapState.selectedTripType!.fareDetails.grandTotal}',
                                                                                  fontSize: 12,
                                                                                  color: ApplicationColours.blackColor,
                                                                                  fontWeight: FontWeight.w600,
                                                                                ),
                                                                              ],
                                                                            ),
                                                                            if (couponState.appliedCouponCode != '' &&
                                                                                couponState.appliedCoupon != null)
                                                                              Padding(
                                                                                padding: const EdgeInsets.only(top: 5.0),
                                                                                child: Row(
                                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                  children: [
                                                                                    CommonProximaNovaTextWidget(
                                                                                      text: couponState.appliedCoupon!.data!.couponCode,
                                                                                      fontSize: 12,
                                                                                      color: ApplicationColours.blackColor,
                                                                                      fontWeight: FontWeight.w400,
                                                                                    ),
                                                                                    CommonProximaNovaTextWidget(
                                                                                      text: '- ₹ ${couponState.appliedCoupon!.data!.appliedCouponDiscountAmount}',
                                                                                      fontSize: 12,
                                                                                      color: ApplicationColours.blackColor,
                                                                                      fontWeight: FontWeight.w600,
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                              ),
                                                                            if (paymentState.paymentMothodType ==
                                                                                'Wallet')
                                                                              Padding(
                                                                                padding: const EdgeInsets.only(top: 5.0),
                                                                                child: Row(
                                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                  children: [
                                                                                    const CommonProximaNovaTextWidget(
                                                                                      text: "Wallet Amount",
                                                                                      fontSize: 12,
                                                                                      color: ApplicationColours.blackColor,
                                                                                      fontWeight: FontWeight.w400,
                                                                                    ),
                                                                                    // CommonProximaNovaTextWidget(
                                                                                    //   text: couponState.appliedCouponCode != '' && couponState.appliedCoupon != null
                                                                                    //       ? double.parse(rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString()) >= double.parse(((double.parse(rideMapState.selectedTripType!.grandTotal.toString()) - double.parse(couponState.appliedCoupon!.data!.appliedCouponDiscountAmount.toString()))).toStringAsFixed(2))
                                                                                    //           ? '- ₹ ${((double.parse(rideMapState.selectedTripType!.grandTotal.toString()) - double.parse(couponState.appliedCoupon!.data!.appliedCouponDiscountAmount.toString()))).toStringAsFixed(2)}'
                                                                                    //           : '- ₹ ${double.parse(rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString())}'
                                                                                    //       : double.parse(rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString()) >= double.parse(rideMapState.selectedTripType!.grandTotal.toString())
                                                                                    //           ? '- ₹ ${double.parse(rideMapState.selectedTripType!.grandTotal.toString())}'
                                                                                    //           : '- ₹ ${double.parse(rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString())}',
                                                                                    CommonProximaNovaTextWidget(
                                                                                      text: couponState.appliedCouponCode != '' && couponState.appliedCoupon != null
                                                                                          ? tryParseDouble(rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString()) >= tryParseDouble((tryParseDouble(rideMapState.selectedTripType!.grandTotal.toString()) - tryParseDouble(couponState.appliedCoupon!.data!.appliedCouponDiscountAmount.toString())).toStringAsFixed(2))
                                                                                              ? '- ₹ ${(tryParseDouble(rideMapState.selectedTripType!.grandTotal.toString()) - tryParseDouble(couponState.appliedCoupon!.data!.appliedCouponDiscountAmount.toString())).toStringAsFixed(2)}'
                                                                                              : '- ₹ ${removeCommas(rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString())}'
                                                                                          : tryParseDouble(rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString()) >= tryParseDouble(rideMapState.selectedTripType!.grandTotal.toString())
                                                                                              ? '- ₹ ${removeCommas(rideMapState.selectedTripType!.grandTotal.toString())}'
                                                                                              : '- ₹ ${removeCommas(rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString())}',
                                                                                      fontSize: 12,
                                                                                      color: ApplicationColours.blackColor,
                                                                                      fontWeight: FontWeight.w600,
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                              ),
                                                                            if (rideMapState.rideMapTrips!.pickUpUserDataModel.availableVehicles.isNotEmpty &&
                                                                                double.parse(rideMapState.selectedTripType!.fareDetails.cancellationAmount.toString()) > 0 &&
                                                                                rideMapState.selectedTripType!.fareDetails.cancellationAmount != '')
                                                                              Padding(
                                                                                padding: const EdgeInsets.only(top: 5.0),
                                                                                child: Row(
                                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                  children: [
                                                                                    const CommonProximaNovaTextWidget(
                                                                                      text: "Cancellation Amount",
                                                                                      fontSize: 12,
                                                                                      color: Colors.red,
                                                                                      fontWeight: FontWeight.w500,
                                                                                    ),
                                                                                    CommonProximaNovaTextWidget(
                                                                                      text: '₹ ${removeCommas(rideMapState.selectedTripType!.fareDetails.cancellationAmount.toString())}',
                                                                                      fontSize: 12,
                                                                                      color: Colors.red,
                                                                                      fontWeight: FontWeight.bold,
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                              ),
                                                                            Padding(
                                                                              padding: const EdgeInsets.only(top: 5.0),
                                                                              child: Row(
                                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                children: [
                                                                                  const CommonProximaNovaTextWidget(
                                                                                    text: "Payable Amount",
                                                                                    fontSize: 12,
                                                                                    color: ApplicationColours.blackColor,
                                                                                    fontWeight: FontWeight.bold,
                                                                                  ),
                                                                                  CommonProximaNovaTextWidget(
                                                                                    text: (paymentState.paymentMothodType == 'COD')
                                                                                        ? (couponState.appliedCouponCode != '' && couponState.appliedCoupon != null ? '₹ ${((tryParseDouble(rideMapState.selectedTripType!.grandTotal.toString()) - tryParseDouble(couponState.appliedCoupon!.data!.appliedCouponDiscountAmount.toString())).clamp(0.0, double.infinity)).toStringAsFixed(2)}' : '₹ ${(tryParseDouble(rideMapState.selectedTripType!.grandTotal.toString())).toStringAsFixed(2)}')
                                                                                        : (paymentState.paymentMothodType == 'Wallet')
                                                                                            ? (couponState.appliedCouponCode != '' && couponState.appliedCoupon != null ? '₹ ${((tryParseDouble(rideMapState.selectedTripType!.grandTotal.toString()) - tryParseDouble(couponState.appliedCoupon!.data!.appliedCouponDiscountAmount.toString()) - tryParseDouble(rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString())).clamp(0.0, double.infinity)).toStringAsFixed(2)}' : '₹ ${((tryParseDouble(rideMapState.selectedTripType!.grandTotal.toString()) - tryParseDouble(rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString())).clamp(0.0, double.infinity)).toStringAsFixed(2)}')
                                                                                            : '₹ ${(tryParseDouble(rideMapState.selectedTripType!.grandTotal.toString())).toStringAsFixed(2)}',
                                                                                    fontSize: 12,
                                                                                    color: ApplicationColours.blackColor,
                                                                                    fontWeight: FontWeight.bold,
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        )),
                                                              );
                                                            },
                                                          );
                                                        }
                                                      },
                                                    ),
                                                  ],
                                                ),
                                              )
                                      ],
                                    ),
                                  ),
                                ),
                                BlocBuilder<RideCouponsCubit, RideCouponsState>(
                                  builder: (context, couponState) {
                                    if (couponState
                                            .appliedCouponCode!.isNotEmpty &&
                                        couponState.appliedCouponCode != '' &&
                                        couponState.applyCouponLoader ==
                                            false) {
                                      return Align(
                                        alignment: Alignment.topCenter,
                                        child: Container(
                                            width: MediaQuery.sizeOf(context)
                                                .width,
                                            decoration: const BoxDecoration(
                                              borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(10),
                                                // Radius for the top-left corner
                                                topRight: Radius.circular(
                                                    10), // Radius for the top-right corner
                                              ),
                                              color: Color(0xff098B09),
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 8.0,
                                                  left: 8.0,
                                                  right: 8.0,
                                                  bottom: 8.0),
                                              child: Text(
                                                couponState
                                                    .appliedCoupon!.message,
                                                textAlign: TextAlign.center,
                                                style: const TextStyle(
                                                    fontFamily: ApplicationFont
                                                        .proximaNovaFontFamily,
                                                    color: Colors.white,
                                                    fontSize: 10),
                                              ),
                                            )),
                                      );
                                    } else {
                                      return Align(
                                        alignment: Alignment.topCenter,
                                        child: Padding(
                                          padding:
                                              const EdgeInsets.only(top: 10),
                                          child: Container(
                                            height: 6,
                                            width: 65,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: const Color(0xffD9D9D9)),
                                          ),
                                        ),
                                      );
                                    }
                                  },
                                ),
                              ],
                            );
                          },
                        )
                    ],
                  );
                },
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
        bottomNavigationBar: _isModalOpened == false
            ? BlocConsumer<RideMapCubit, RideMapState>(
                listener: (context, rideMapState) async {
                  if (rideMapState.rideConfirmLoader) {
                    showDialog(
                        context: context,
                        builder: (context) {
                          return RideWaitScreen(
                            rideId: "0",
                            latitude: widget.lat,
                            longitude: widget.lng,
                          );
                        });
                  }
                  if (rideMapState.errorMessage.isNotEmpty) {
                    Navigator.of(context).pop();
                  }
                  if (rideMapState.rideConfirmSuccessLoader == true) {
                    print(rideMapState.rideId!);

                    print("Scheduleddd ${rideMapState.isFuture}");
                    if (rideMapState.isFuture == 'yes') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ScheduleMapSuccessScreen(
                            rideId: rideMapState.rideId!,
                            message: rideMapState.confirmMessage,
                          ),
                        ),
                      ).then((_) {
                        preDisposeCleanup();
                      });
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RideWaitScreen(
                            rideId: rideMapState.rideId!,
                          ),
                        ),
                      ).then((_) {
                        preDisposeCleanup();
                      });
                    }
                  }
                },
                builder: (context, rideMapState) {
                  return BlocBuilder<RideCouponsCubit, RideCouponsState>(
                    builder: (context, couponState) {
                      return BlocBuilder<PaymentMethodCubit,
                          PaymentMethodState>(
                        builder: (context, paymentState) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ListTile(
                              minLeadingWidth: 10,
                              contentPadding: const EdgeInsets.all(0),
                              leading: GestureDetector(
                                onTap: () {
                                  showModalBottomSheet(
                                      context: context,
                                      builder: (context) {
                                        return SelectPaymentMethod(
                                          walletAmount: rideMapState
                                              .rideMapTrips!
                                              .pickUpUserDataModel
                                              .userInfo
                                              .customerWallet,
                                          onTapOnClose: () {
                                            Navigator.pop(context);
                                          },
                                        );
                                      });
                                },
                                child: SizedBox(
                                  width:
                                      MediaQuery.sizeOf(context).width * 0.18,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      const CommonProximaNovaTextWidget(
                                        text: "Pay via ⌄",
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      5.ph,
                                      Row(
                                        children: [
                                          Image.asset(
                                            paymentState.paymentMothodType ==
                                                    'Wallet'
                                                ? 'assets/images/wallet.png'
                                                : "assets/taxi_user/cash.png",
                                            width: 18,
                                            height: 18,
                                          ),
                                          3.pw,
                                          CommonProximaNovaTextWidget(
                                            text:
                                                paymentState.paymentMothodType!,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              title: rideMapState.rideConfirmLoader == true
                                  ? const ThemeLoadingButton()
                                  : (rideMapState.rideDateController == null ||
                                          rideMapState.rideDateController!.text
                                              .isEmpty ||
                                          rideMapState.rideTimeController ==
                                              null ||
                                          rideMapState
                                              .rideTimeController!.text.isEmpty)
                                      ?
                                      // If both dateController and timeController are either null or empty
                                      ThemeElevatedButton(
                                          onPressed: () {
                                            if (tripSelected == true) {
                                              if (rideMapState.isFuture ==
                                                  'no') {
                                                context
                                                    .read<RideMapCubit>()
                                                    .setFutureTrip('no');

                                                context
                                                    .read<RideMapCubit>()
                                                    .confirmRide(
                                                      rideMapState:
                                                          rideMapState,
                                                      rideCouponState:
                                                          couponState,
                                                      scheduleType: "no",
                                                      grandTotal: (paymentState
                                                                  .paymentMothodType ==
                                                              'COD')
                                                          ? (couponState.appliedCouponCode != '' &&
                                                                  couponState.appliedCoupon !=
                                                                      null
                                                              ? ((tryParseDouble(rideMapState.selectedTripType!.grandTotal.toString()) - tryParseDouble(couponState.appliedCoupon!.data!.appliedCouponDiscountAmount.toString())).clamp(0.0, double.infinity))
                                                                  .toStringAsFixed(
                                                                      2)
                                                              : (tryParseDouble(rideMapState.selectedTripType!.grandTotal.toString()))
                                                                  .toStringAsFixed(
                                                                      2))
                                                          : (paymentState.paymentMothodType ==
                                                                  'Wallet')
                                                              ? (couponState.appliedCouponCode != '' &&
                                                                      couponState.appliedCoupon !=
                                                                          null
                                                                  ? ((tryParseDouble(rideMapState.selectedTripType!.grandTotal.toString()) - tryParseDouble(couponState.appliedCoupon!.data!.appliedCouponDiscountAmount.toString()) - tryParseDouble(rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString())).clamp(0.0, double.infinity))
                                                                      .toStringAsFixed(2)
                                                                  : ((tryParseDouble(rideMapState.selectedTripType!.grandTotal.toString()) - tryParseDouble(rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString())).clamp(0.0, double.infinity)).toStringAsFixed(2))
                                                              : (tryParseDouble(rideMapState.selectedTripType!.grandTotal.toString())).toStringAsFixed(2),
                                                      walletAmount: couponState.appliedCouponCode != '' &&
                                                              couponState.appliedCoupon !=
                                                                  null
                                                          ? tryParseDouble(rideMapState
                                                                      .rideMapTrips!
                                                                      .pickUpUserDataModel
                                                                      .userInfo
                                                                      .customerWallet
                                                                      .toString()) >=
                                                                  tryParseDouble(((tryParseDouble(rideMapState.selectedTripType!.grandTotal.toString()) - tryParseDouble(couponState.appliedCoupon!.data!.appliedCouponDiscountAmount.toString()))).toStringAsFixed(
                                                                      2))
                                                              ? ((tryParseDouble(rideMapState.selectedTripType!.grandTotal.toString()) - tryParseDouble(couponState.appliedCoupon!.data!.appliedCouponDiscountAmount.toString())))
                                                                  .toStringAsFixed(
                                                                      2)
                                                              : removeCommas(rideMapState
                                                                  .rideMapTrips!
                                                                  .pickUpUserDataModel
                                                                  .userInfo
                                                                  .customerWallet
                                                                  .toString())
                                                          : tryParseDouble(rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet) >= tryParseDouble(rideMapState.selectedTripType!.grandTotal)
                                                              ? removeCommas(rideMapState.selectedTripType!.grandTotal.toString())
                                                              : removeCommas(rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString()),
                                                      walletChecked: paymentState
                                                                  .paymentMothodType ==
                                                              'Wallet'
                                                          ? 'yes'
                                                          : 'no',
                                                    );
                                              }
                                            } else {
                                              setState(() {
                                                tripSelected = true;
                                              });
                                            }
                                          },
                                          buttonName: "Confirm Request",
                                          textFontSize: 14,
                                        )
                                      : ThemeElevatedButton(
                                          buttonName:
                                              "Confirm Request\n${rideMapState.rideDateController!.text.trim()} , ${rideMapState.rideTimeController!.text.trim()}",
                                          onPressed: () {
                                            if (tripSelected == true) {
                                              showGeneralDialog(
                                                  context: context,
                                                  barrierDismissible: true,
                                                  barrierLabel:
                                                      MaterialLocalizations.of(
                                                              context)
                                                          .modalBarrierDismissLabel,
                                                  barrierColor: Colors.black
                                                      .withOpacity(0.5),
                                                  transitionDuration:
                                                      const Duration(
                                                          milliseconds: 200),
                                                  pageBuilder: (BuildContext
                                                          buildContext,
                                                      Animation animation,
                                                      Animation
                                                          secondaryAnimation) {
                                                    return ScheduleRideWidget(
                                                        dateTime:
                                                            '${rideMapState.rideDateController!.text.trim()} , ${rideMapState.rideTimeController!.text.trim()}',
                                                        onConfirm: () {
                                                          context
                                                              .read<
                                                                  RideMapCubit>()
                                                              .setFutureTrip(
                                                                  'yes');
                                                          Navigator.pop(
                                                              context);
                                                          context
                                                              .read<
                                                                  RideMapCubit>()
                                                              .setScheduleType(
                                                                  rideMapState:
                                                                      rideMapState,
                                                                  rideCouponState:
                                                                      couponState,
                                                                  scheduleType:
                                                                      'yes',
                                                                  grandTotal: (paymentState
                                                                              .paymentMothodType ==
                                                                          'COD')
                                                                      ? (couponState.appliedCouponCode !=
                                                                                  '' &&
                                                                              couponState.appliedCoupon !=
                                                                                  null
                                                                          ? ((double.parse(rideMapState.selectedTripType!.grandTotal.toString().replaceAll(',', '')) - double.parse(couponState.appliedCoupon!.data!.appliedCouponDiscountAmount.toString().replaceAll(',', ''))).clamp(0.0, double.infinity)).toStringAsFixed(
                                                                              2)
                                                                          : (double.parse(rideMapState.selectedTripType!.grandTotal.toString().replaceAll(',', ''))).toStringAsFixed(
                                                                              2))
                                                                      : (paymentState.paymentMothodType ==
                                                                              'Wallet')
                                                                          ? (couponState.appliedCouponCode != '' && couponState.appliedCoupon != null
                                                                              ? ((double.parse(rideMapState.selectedTripType!.grandTotal.toString().replaceAll(',', '')) - double.parse(couponState.appliedCoupon!.data!.appliedCouponDiscountAmount.toString().replaceAll(',', '')) - double.parse(rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString().replaceAll(',', ''))).clamp(0.0, double.infinity)).toStringAsFixed(2)
                                                                              : ((double.parse(rideMapState.selectedTripType!.grandTotal.toString().replaceAll(',', '')) - double.parse(rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString().replaceAll(',', ''))).clamp(0.0, double.infinity)).toStringAsFixed(2))
                                                                          : (double.parse(rideMapState.selectedTripType!.grandTotal.toString().replaceAll(',', ''))).toStringAsFixed(2),
                                                                  walletAmount: couponState.appliedCouponCode != '' && couponState.appliedCoupon != null
                                                                      ? double.parse(rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString().replaceAll(',', '')) >= double.parse(((double.parse(rideMapState.selectedTripType!.grandTotal.toString().replaceAll(',', '')) - double.parse(couponState.appliedCoupon!.data!.appliedCouponDiscountAmount.toString().replaceAll(',', '')))).toStringAsFixed(2))
                                                                          ? ((double.parse(rideMapState.selectedTripType!.grandTotal.toString().replaceAll(',', '')) - double.parse(couponState.appliedCoupon!.data!.appliedCouponDiscountAmount.toString().replaceAll(',', '')))).toStringAsFixed(2)
                                                                          : rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString().replaceAll(',', '')
                                                                      : double.parse(rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString().replaceAll(',', '')) >= double.parse(rideMapState.selectedTripType!.grandTotal.toString().replaceAll(',', ''))
                                                                          ? rideMapState.selectedTripType!.grandTotal.toString().replaceAll(',', '')
                                                                          : rideMapState.rideMapTrips!.pickUpUserDataModel.userInfo.customerWallet.toString().replaceAll(',', ''),
                                                                  walletChecked: paymentState.paymentMothodType == 'Wallet' ? 'yes' : 'no');
                                                        });
                                                  });
                                            } else {
                                              setState(() {
                                                tripSelected = true;
                                              });
                                            }
                                          },
                                          textFontSize: 11,
                                        ),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              )
            : const SizedBox.shrink(),
      ),
    );
  }
}
