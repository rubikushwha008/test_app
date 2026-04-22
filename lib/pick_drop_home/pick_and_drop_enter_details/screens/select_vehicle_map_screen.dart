import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:phonepe_payment_sdk/phonepe_payment_sdk.dart';
import 'package:willcartfood/pick_drop_home/pick_and_drop_enter_details/screens/pick_up_waiting_for_driver_screen.dart';
import 'package:willcartfood/pick_drop_home/pick_and_drop_enter_details/screens/selected_vehicle_and_confirm.dart';
import 'package:willcartfood/pick_drop_home/pick_and_drop_enter_details/screens/selected_vehicle_box.dart';
import 'package:willcartfood/pick_drop_home/pick_and_drop_enter_details/screens/sucess_data_screen.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

import '../../../ride_module/ride_map/widgets/no_trips_widget.dart';
import '../../../utility/constant/application_colours.dart';
import '../../../widgets/common_text_widget.dart';
import '../../../widgets/theme_elevated_button.dart';
import '../logic/pick_drop_details/coupons/cubit/featch_pick_up_coupons_cubit.dart';
import '../logic/pick_drop_details/cubit/pick_and_drop_details_cubit.dart';
import '../logic/pick_drop_details/payment_method/cubit/payment_method_cubit.dart';
import '../models/sever_send_data_model.dart';
import '../wedgets/choose_vehicle_widget.dart';
import '../wedgets/coupons_box_widget.dart';
import '../wedgets/pick_date_and_time_widget.dart';
import '../wedgets/sechdule_confirm_pop_widget.dart';
import 'coupon_data_sheet.dart';

class SelectVechileAndMapScreen extends StatefulWidget {
  final double? lat;
  final double? lng;

  const SelectVechileAndMapScreen({super.key, this.lat, this.lng});

  @override
  State<SelectVechileAndMapScreen> createState() =>
      _SelectVechileAndMapScreenState();
}

class _SelectVechileAndMapScreenState extends State<SelectVechileAndMapScreen>
    with SingleTickerProviderStateMixin {
  late DateTime selectedDate;

  late final AnimationController _animController;

// Initialize the DraggableScrollableController.
// This will be used to get and control the state of the sheet
  final dragController = DraggableScrollableController();
  final double maxScrollHeight = 0.70;
  final double minScrollHeight = 0.60;
  int selectedIndex = 0;
  bool _isModalOpened = false;

  String jsonString = "";
  Object? result;
  String packageName = "com.phone_pay.app";
  bool enableLog = true;
  String appSchema = '';

  @override
  void initState() {
    super.initState();
    selectedDate = DateTime.now();
    context.read<PickAndDropDetailsCubit>().clearDateTime();
    context.read<PickAndDropDetailsCubit>().loadPolyline();

    context.read<PickAndDropDetailsCubit>().initialState();
    context.read<FeatchPickUpCouponsCubit>().initialState();
    context.read<PickAndDropDetailsCubit>().setSechduleType('no');
    context.read<FeatchPickUpCouponsCubit>().featchCouponDataList();
    final pickDataState = context.read<PickAndDropDetailsCubit>().state;

    if (pickDataState.pickUpNearByRidersResponseModel!.pickUpUserDataModel
            .userInfo.customerWallet
            .split('.')[0] !=
        '0') {
      context
          .read<PickUpDropPaymentMethodCubit>()
          .updatePaymentMethod("Wallet");
    } else {
      context.read<PickUpDropPaymentMethodCubit>().updatePaymentMethod("COD");
    }
    // Initialize the animation controller
    _animController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

// Dispose the controllers to prevent memory leaks
  @override
  void dispose() {
    _animController.dispose();
    dragController.dispose();

    super.dispose();
  }

  LatLngBounds calculateBoundsFromMarkers(List<Marker> markers) {
    double minLat = double.infinity;
    double minLng = double.infinity;
    double maxLat = -double.infinity;
    double maxLng = -double.infinity;

    for (Marker marker in markers) {
      LatLng position = marker.position;
      minLat = min(minLat, position.latitude);
      minLng = min(minLng, position.longitude);
      maxLat = max(maxLat, position.latitude);
      maxLng = max(maxLng, position.longitude);
    }

    return LatLngBounds(
      southwest: LatLng(minLat, minLng),
      northeast: LatLng(maxLat, maxLng),
    );
  }

  void preDisposeCleanup() {
    context.read<PickAndDropDetailsCubit>().resetState();
    context.read<FeatchPickUpCouponsCubit>().resetState();
  }

  String removeCommas(String value) {
    return value.replaceAll(',', '');
  }

  // Parsing string values to double
  double tryParseDouble(String value) {
    try {
      return double.parse(removeCommas(value));
    } catch (e) {
      print('Error parsing double: $e');
      return 0.0;
    }
  }

  phonepeInit(environmentValue, appId, merchantId, enableLog, callBackUrl,
      orderId, amount, customerId, context, token) {
    print('environmentValue $merchantId');
    PhonePePaymentSdk.init(environmentValue, appId, merchantId, enableLog)
        .then((val) {
      print('val:$val');
      result = 'PhonePe SDK Initialized - $val';
      startTransaction(callBackUrl, packageName, orderId, amount,
          environmentValue, appId, merchantId, customerId, context, token);
      // updateUI();
    }).catchError((error) {
      print('interror$error');
      handleError(error);
    });
  }

  String generateSha256Hash(String input) {
    var bytes = utf8.encode(input);
    var digest = sha256.convert(bytes);
    return digest.toString();
  }

  startTransaction(callbackUrl, packageName, orderId, amount, environmentValue,
      appId, merchantId, customerId, context, token) async {
    final data = {
      "orderId": orderId,
      "merchantId": merchantId,
      "token": token,
      "paymentMode": {"type": "PAY_PAGE"}
    };
    jsonString = jsonEncode(data);
    var saltkey = appId;
    const apiEndPoint = "/pg/v2/pay";
    const saltIndex = "1";
    String base64Data = base64Encode(utf8.encode(jsonString));
    String dataToHash = base64Data + apiEndPoint + saltkey;
    String sHA256 = generateSha256Hash(dataToHash);

    debugPrint(base64Data);
    debugPrint("SHA256>>>>>>>>$sHA256");
    debugPrint("$sHA256###$saltIndex");
    String body = base64Data;
    String checksum = "$sHA256###$saltIndex";

    debugPrint("body>>>>>$body");
    debugPrint("checksum>>>>>$checksum");

    try {
      PhonePePaymentSdk.startTransaction(jsonString, appSchema)
          .then((response) {
        print('response:$response');
        if (response != null) {
          if (response['status'] == 'SUCCESS') {
            print('Status: Success');

            checkPaymentStatus(orderId, 'success');
            // payment_success_Api(order_id);
            print(response['message']);
          } else {
            print('Status: fail');
            checkPaymentStatus(orderId, 'fail');
            //  payment_success_Api(order_id);

            print(response['message']);
          }
        } else {
          result = "Flow Incomplete";
          //  updateUI();
        }
      }).catchError((error) {
        print('error:${error}');
        handleError(error);
      });
    } catch (error) {
      print('erxcror:${error}');
      handleError(error);
    }
  }

  void handleError(error) {
    if (error is Exception) {
      result = error.toString();
      // updateUI();
    } else {
      result = {"error": error};
      //updateUI();
    }
  }

  checkPaymentStatus(orderId, type) async {
    context.read<PickAndDropDetailsCubit>().moneyPickUpdate(orderId, type);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PickAndDropDetailsCubit, PickAndDropDetailsState>(
      listener: (context, pickAndDropDetailsState) {
        if (pickAndDropDetailsState.errorMessage.isNotEmpty) {
          Navigator.of(context).pop();
        }
        if (!_isModalOpened &&
            pickAndDropDetailsState.pickUpNearByRidersResponseModel!
                .pickUpUserDataModel.availableVehicles.isEmpty) {
          // Set flag before showing modal
          setState(() {
            _isModalOpened = true;
          });

          // Show modal
          showModalBottomSheet<void>(
            context: context,
            isDismissible: false,
            builder: (BuildContext context) {
              return NoTripsWidget(
                  message: pickAndDropDetailsState
                      .pickUpNearByRidersResponseModel!.message);
            },
          ).then((_) {
            // Reset flag when modal is dismissed.
            setState(() {
              _isModalOpened = false;
            });
          });
        }
        print(pickAndDropDetailsState.isConfireRideSucess);
        print(pickAndDropDetailsState.sechduleType);
        print("pickAndDropDetailsState.sechduleType");
        if (pickAndDropDetailsState.errType == 'ONLINE') {
          phonepeInit(
              Platform.isAndroid
                  ? pickAndDropDetailsState.phonepeData!.enviroment
                  : pickAndDropDetailsState.phonepeData!.iosEnvironment,
              'saltKey',
              pickAndDropDetailsState.phonepeData!.merchantId,
              enableLog,
              pickAndDropDetailsState.phonepeData!.callbackUrl,
              pickAndDropDetailsState.phonepeData!.rideId,
              (double.parse(pickAndDropDetailsState.phonepeData!.amount))
                  .round()
                  .toString(),
              pickAndDropDetailsState.phonepeData!.customersId,
              context,
              pickAndDropDetailsState.phonepeData!.token);
        }
        if (pickAndDropDetailsState.isConfireRideSucess == true) {
          if (pickAndDropDetailsState.sechduleType == 'no') {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => PickUpWaitingForDriverScreen(
                          isPickAndDrop: true,
                          rideId: pickAndDropDetailsState.rideId,
                        ))).then((_) {
              preDisposeCleanup();
            });
          } else {
            print("elseeeelesee");
            Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => SucessDataScreen(
                            isPickAndDrop: true,
                            rideId: pickAndDropDetailsState.rideId.toString(),
                            message: pickAndDropDetailsState.confirmMessage)))
                .then((_) {
              preDisposeCleanup();
            });
          }
        }
      },
      builder: (context, state) {
        return BlocBuilder<PickAndDropDetailsCubit, PickAndDropDetailsState>(
          builder: (context, pickAndDropDetailsState) {
            return Scaffold(
              backgroundColor: Colors.white,
              body: Stack(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.60,
                    child: GoogleMap(
                      mapType: MapType.normal,
                      zoomControlsEnabled: false,

                      // onMapCreated: (GoogleMapController controller) {
                      //   LatLngBounds bounds = calculateBoundsFromMarkers(
                      //       pickAndDropDetailsState.markers);
                      //   controller.animateCamera(
                      //     CameraUpdate.newLatLngBounds(
                      //       bounds,
                      //       100, // padding value
                      //     ),
                      //   );
                      // },
                      myLocationButtonEnabled: true,
                      myLocationEnabled: true,
                      padding: EdgeInsets.only(
                          top: MediaQuery.of(context).size.height * 0.47,
                          right: 10 // Adjust the percentage as needed
                          ),

                      initialCameraPosition: CameraPosition(
                        target: LatLng(pickAndDropDetailsState.pickUpLatitude!,
                            pickAndDropDetailsState.pickUpLongitude!),
                        zoom: 12.0,
                      ),
                      markers:
                          Set<Marker>.from(pickAndDropDetailsState.markers),
                      polylines: pickAndDropDetailsState
                              .polylineCoordinates.isNotEmpty
                          ? {
                              Polyline(
                                startCap: Cap.roundCap,
                                endCap: Cap.roundCap,
                                width: 4,
                                color: Colors.black,
                                polylineId: const PolylineId('polyline'),
                                points:
                                    pickAndDropDetailsState.polylineCoordinates,
                              ),
                            }
                          : {},
                    ),
                  ),
                  Positioned(
                    top: 40,
                    left: 20,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                          width: 30,
                          height: 30,
                          decoration:
                              const BoxDecoration(color: Color(0xfff6f6f6)),
                          child: const Icon(Icons.keyboard_arrow_left)),
                    ),
                  ),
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

                      return Stack(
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
                              child: Column(
                                children: [
                                  CommonProximaNovaTextWidget(
                                    text:
                                        pickAndDropDetailsState.isFutureTrip ==
                                                false
                                            ? "Choose a Vehicle"
                                            : "Choose a Trip",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                  10.ph,
                                  pickAndDropDetailsState.isFutureTrip == false
                                      ? ListView.builder(
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          padding: EdgeInsets.zero,
                                          itemCount: pickAndDropDetailsState
                                              .pickUpNearByRidersResponseModel!
                                              .pickUpUserDataModel
                                              .availableVehicles
                                              .length,
                                          itemBuilder: (context, index) {
                                            final trip = pickAndDropDetailsState
                                                .pickUpNearByRidersResponseModel!
                                                .pickUpUserDataModel
                                                .availableVehicles;
                                            final confirmData =
                                                pickAndDropDetailsState
                                                    .pickUpNearByRidersResponseModel!;
                                            return Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 6),
                                              child: GestureDetector(
                                                onTap: () async {
                                                  setState(() {
                                                    selectedIndex = index;
                                                  });
                                                  context
                                                      .read<
                                                          PickAndDropDetailsCubit>()
                                                      .storeSelectedVehicle(
                                                          trip[index]);
                                                },
                                                child: TripDataVehiclaWidget(
                                                  availableVehicles: trip,
                                                  index: index,
                                                  selected: selectedIndex,
                                                ),
                                              ),
                                            );
                                          },
                                        )
                                      : Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              SelectedPickUpAddressWidget(
                                                pickUpAddress:
                                                    pickAndDropDetailsState
                                                        .pickUpAddress,
                                                onTapOnPickUpChange: () {
                                                  Navigator.pop(context);
                                                },
                                                onTapOnDropOneChange: () {
                                                  Navigator.pop(context);
                                                },
                                                dropOneAddress:
                                                    pickAndDropDetailsState
                                                        .dropAddress1,
                                                dropTwoAddress:
                                                    pickAndDropDetailsState
                                                        .dropAddress2,
                                                dropThreeAddress:
                                                    pickAndDropDetailsState
                                                        .dropAddress3,
                                                dropFourAddress:
                                                    pickAndDropDetailsState
                                                        .dropAddress4,
                                              ),
                                              10.ph,
                                              Row(
                                                children: [
                                                  const CommonProximaNovaTextWidget(
                                                    text: 'Goods Type : ',
                                                    color: ApplicationColours
                                                        .blackColor,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                  CommonProximaNovaTextWidget(
                                                    text:
                                                        '${pickAndDropDetailsState.goodsType}',
                                                    color: ApplicationColours
                                                        .blackColor,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                  IconButton(
                                                      onPressed: () {
                                                        Navigator.pop(context);
                                                      },
                                                      icon: const Icon(
                                                        Icons.edit,
                                                        size: 18,
                                                        color: ApplicationColours
                                                            .editChangeButtonColor,
                                                      ))
                                                ],
                                              ),
                                              10.ph,
                                              SelectedVechicleBoxWidget(
                                                availableVehicleModel:
                                                    pickAndDropDetailsState
                                                        .availableVehicleModel,
                                              ),
                                              10.ph,
                                              BlocBuilder<
                                                  FeatchPickUpCouponsCubit,
                                                  FeatchPickUpCouponsState>(
                                                builder:
                                                    (context, couponState) {
                                                  return BlocBuilder<
                                                      PickUpDropPaymentMethodCubit,
                                                      PickUpDropPaymentMethodState>(
                                                    builder: (context,
                                                        paymentState) {
                                                      return Column(
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    top: 5.0,
                                                                    left: 8.0,
                                                                    right: 8.0,
                                                                    bottom:
                                                                        20.0),
                                                            child: Row(
                                                                children: [
                                                                  Expanded(
                                                                    child:
                                                                        GestureDetector(
                                                                      onTap:
                                                                          () {
                                                                        context
                                                                            .read<PickUpDropPaymentMethodCubit>()
                                                                            .updatePayAt('Pay at Pickup');
                                                                      },
                                                                      child:
                                                                          Container(
                                                                        decoration: BoxDecoration(
                                                                            border:
                                                                                Border.all(color: paymentState.payAt == 'Pay at Pickup' ? Color(0xff009010) : Colors.black),
                                                                            borderRadius: BorderRadius.circular(6),
                                                                            color: paymentState.payAt == 'Pay at Pickup' ? Color(0xff009010) : Colors.white),
                                                                        padding: const EdgeInsets
                                                                            .symmetric(
                                                                            horizontal:
                                                                                10,
                                                                            vertical:
                                                                                15),
                                                                        child:
                                                                            CommonProximaNovaTextWidget(
                                                                          textAlign:
                                                                              TextAlign.center,
                                                                          color: paymentState.payAt == 'Pay at Pickup'
                                                                              ? Colors.white
                                                                              : Colors.black,
                                                                          text:
                                                                              'Pay at Pickup',
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  SizedBox(
                                                                      width:
                                                                          10),
                                                                  Expanded(
                                                                    child:
                                                                        GestureDetector(
                                                                      onTap:
                                                                          () {
                                                                        context
                                                                            .read<PickUpDropPaymentMethodCubit>()
                                                                            .updatePayAt('Pay at Delivery');
                                                                      },
                                                                      child:
                                                                          Container(
                                                                        decoration: BoxDecoration(
                                                                            border:
                                                                                Border.all(color: paymentState.payAt == 'Pay at Delivery' ? Color(0xff009010) : Colors.black),
                                                                            color: paymentState.payAt == 'Pay at Delivery' ? Color(0xff009010) : Colors.white,
                                                                            borderRadius: BorderRadius.circular(6)),
                                                                        padding: const EdgeInsets
                                                                            .symmetric(
                                                                            horizontal:
                                                                                10,
                                                                            vertical:
                                                                                15),
                                                                        child:
                                                                            CommonProximaNovaTextWidget(
                                                                          text:
                                                                              'Pay at Delivery',
                                                                          textAlign:
                                                                              TextAlign.center,
                                                                          color: paymentState.payAt == 'Pay at Delivery'
                                                                              ? Colors.white
                                                                              : Colors.black,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  )
                                                                ]),
                                                          ),
                                                          BlocBuilder<
                                                              FeatchPickUpCouponsCubit,
                                                              FeatchPickUpCouponsState>(
                                                            builder: (context,
                                                                couponState) {
                                                              return CommonBoxTripButtonWidget(
                                                                  title: couponState.appliedCouponCode == null ||
                                                                          couponState.appliedCouponCode ==
                                                                              ''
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
                                                                          child: BlocBuilder<
                                                                              FeatchPickUpCouponsCubit,
                                                                              FeatchPickUpCouponsState>(
                                                                            builder:
                                                                                (context, featchPickUpCouponsState) {
                                                                              return PickUpCouponSheet(
                                                                                fareTotalAmount: pickAndDropDetailsState.availableVehicleModel!.fareDetails.basicFareAmount,
                                                                                availableVehicleModel: pickAndDropDetailsState.availableVehicleModel,
                                                                              );
                                                                            },
                                                                          ),
                                                                        );
                                                                      },
                                                                    );
                                                                  });
                                                            },
                                                          ),
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    left: 5.0,
                                                                    right: 5.0),
                                                            child: Container(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(8),
                                                                decoration: BoxDecoration(
                                                                    boxShadow: const [
                                                                      BoxShadow(
                                                                        color: Color(
                                                                            0x26000000),
                                                                        blurRadius:
                                                                            4,
                                                                        offset: Offset(
                                                                            0,
                                                                            0),
                                                                        spreadRadius:
                                                                            0,
                                                                      ),
                                                                    ],
                                                                    color: Colors
                                                                        .white,
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            5)),
                                                                child: Column(
                                                                  children: [
                                                                    Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      children: [
                                                                        const CommonProximaNovaTextWidget(
                                                                          text:
                                                                              "Ride Amount",
                                                                          fontSize:
                                                                              12,
                                                                          color:
                                                                              ApplicationColours.blackColor,
                                                                          fontWeight:
                                                                              FontWeight.w400,
                                                                        ),
                                                                        CommonProximaNovaTextWidget(
                                                                          text:
                                                                              '₹ ${pickAndDropDetailsState.availableVehicleModel!.grandTotal}',
                                                                          fontSize:
                                                                              12,
                                                                          color:
                                                                              ApplicationColours.blackColor,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    if (couponState.appliedCouponCode !=
                                                                            '' &&
                                                                        couponState.appliedCoupon !=
                                                                            null)
                                                                      Padding(
                                                                        padding: const EdgeInsets
                                                                            .only(
                                                                            top:
                                                                                5.0),
                                                                        child:
                                                                            Row(
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.spaceBetween,
                                                                          children: [
                                                                            CommonProximaNovaTextWidget(
                                                                              text: couponState.appliedCoupon!.data.couponCode,
                                                                              fontSize: 12,
                                                                              color: ApplicationColours.blackColor,
                                                                              fontWeight: FontWeight.w400,
                                                                            ),
                                                                            CommonProximaNovaTextWidget(
                                                                              text: '- ₹ ${couponState.appliedCoupon!.data.appliedCouponDiscountAmount}',
                                                                              fontSize: 12,
                                                                              color: ApplicationColours.blackColor,
                                                                              fontWeight: FontWeight.w600,
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    if (paymentState
                                                                            .paymentMothodType ==
                                                                        'Wallet')
                                                                      Padding(
                                                                        padding: const EdgeInsets
                                                                            .only(
                                                                            top:
                                                                                5.0),
                                                                        child:
                                                                            Row(
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.spaceBetween,
                                                                          children: [
                                                                            const CommonProximaNovaTextWidget(
                                                                              text: "Wallet Amount",
                                                                              fontSize: 12,
                                                                              color: ApplicationColours.blackColor,
                                                                              fontWeight: FontWeight.w400,
                                                                            ),
                                                                            CommonProximaNovaTextWidget(
                                                                              text: couponState.appliedCouponCode != '' && couponState.appliedCoupon != null
                                                                                  ? tryParseDouble(pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.customerWallet.toString()) >= tryParseDouble(((tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString()) - tryParseDouble(couponState.appliedCoupon!.data.appliedCouponDiscountAmount.toString()))).toStringAsFixed(2))
                                                                                      ? '- ₹ ${((tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString()) - tryParseDouble(couponState.appliedCoupon!.data.appliedCouponDiscountAmount.toString()))).toStringAsFixed(2)}'
                                                                                      : '- ₹ ${pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.customerWallet.toString()}'
                                                                                  : tryParseDouble(pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.customerWallet.toString()) >= tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString())
                                                                                      ? '- ₹ ${pickAndDropDetailsState.availableVehicleModel!.grandTotal}'
                                                                                      : '- ₹ ${pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.customerWallet.toString()}',
                                                                              fontSize: 12,
                                                                              color: ApplicationColours.blackColor,
                                                                              fontWeight: FontWeight.w600,
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    Padding(
                                                                      padding: const EdgeInsets
                                                                          .only(
                                                                          top:
                                                                              5.0),
                                                                      child:
                                                                          Row(
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.spaceBetween,
                                                                        children: [
                                                                          const CommonProximaNovaTextWidget(
                                                                            text:
                                                                                "Payable Amount",
                                                                            fontSize:
                                                                                12,
                                                                            color:
                                                                                ApplicationColours.blackColor,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                          ),
                                                                          CommonProximaNovaTextWidget(
                                                                            text: (paymentState.paymentMothodType == 'COD')
                                                                                ? (couponState.appliedCouponCode != '' && couponState.appliedCoupon != null ? '₹ ${(tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString()) - tryParseDouble(couponState.appliedCoupon!.data.appliedCouponDiscountAmount.toString())).clamp(0.0, double.infinity).toStringAsFixed(2)}' : '₹ ${(tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString())).toStringAsFixed(2)}')
                                                                                : (paymentState.paymentMothodType == 'Wallet')
                                                                                    ? (couponState.appliedCouponCode != '' && couponState.appliedCoupon != null ? '₹ ${(tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString()) - tryParseDouble(couponState.appliedCoupon!.data.appliedCouponDiscountAmount.toString()) - tryParseDouble(pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.customerWallet.toString())).clamp(0.0, double.infinity).toStringAsFixed(2)}' : '₹ ${(tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString()) - tryParseDouble(pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.customerWallet.toString())).clamp(0.0, double.infinity).toStringAsFixed(2)}')
                                                                                    : '₹ ${(tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString())).toStringAsFixed(2)}',
                                                                            fontSize:
                                                                                12,
                                                                            color:
                                                                                ApplicationColours.blackColor,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ],
                                                                )),
                                                          ),
                                                        ],
                                                      );
                                                    },
                                                  );
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                ],
                              ),
                            ),
                          ),
                          BlocBuilder<FeatchPickUpCouponsCubit,
                              FeatchPickUpCouponsState>(
                            builder: (context, couponState) {
                              if (couponState.appliedCouponCode != null &&
                                  couponState.appliedCouponCode != '' &&
                                  couponState.applyCouponLoader == false) {
                                return Align(
                                  alignment: Alignment.topCenter,
                                  child: Container(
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
                                            top: 5.0,
                                            left: 8.0,
                                            right: 8.0,
                                            bottom: 5.0),
                                        child: Text(
                                          couponState.appliedCoupon!.message,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 10),
                                        ),
                                      )),
                                );
                              } else {
                                return Align(
                                  alignment: Alignment.topCenter,
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 10),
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
                  ),
                ],
              ),
              bottomNavigationBar: Padding(
                padding: const EdgeInsets.all(8.0),
                child: BlocBuilder<FeatchPickUpCouponsCubit,
                    FeatchPickUpCouponsState>(
                  builder: (context, state) {
                    return BlocBuilder<PickUpDropPaymentMethodCubit,
                        PickUpDropPaymentMethodState>(
                      builder: (context, paymentState) {
                        return ListTile(
                          minLeadingWidth:
                              paymentState.payAt == 'Pay at Delivery' ? 0 : 10,
                          contentPadding: const EdgeInsets.all(0),
                          leading: paymentState.payAt == 'Pay at Delivery'
                              ? const SizedBox.shrink()
                              : GestureDetector(
                                  onTap: () {
                                    showModalBottomSheet(
                                        context: context,
                                        builder: (context) {
                                          return SelectPaymentMethod(
                                            walletAmount: pickAndDropDetailsState
                                                .pickUpNearByRidersResponseModel!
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
                                        MediaQuery.sizeOf(context).width * 0.20,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                                              text: paymentState
                                                  .paymentMothodType!,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                          title: BlocBuilder<PickAndDropDetailsCubit,
                              PickAndDropDetailsState>(
                            builder: (context, pickAndDropDetailsState) {
                              if (pickAndDropDetailsState.dateController == null ||
                                  pickAndDropDetailsState
                                      .dateController!.text.isEmpty ||
                                  pickAndDropDetailsState.timeController ==
                                      null ||
                                  pickAndDropDetailsState
                                      .timeController!.text.isEmpty) {
                                // If both dateController and timeController are either null or empty
                                return ThemeElevatedButton(
                                  backgroundColor: ApplicationColours.mainColor,
                                  onPressed: pickAndDropDetailsState
                                              .isLoading ||
                                          pickAndDropDetailsState
                                              .confirmRideLoad
                                      ? () {}
                                      : () {
                                          var grandTotal = (paymentState.paymentMothodType ==
                                                  'COD')
                                              ? (state.appliedCouponCode != '' && state.appliedCoupon != null
                                                  ? ((tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString()) - tryParseDouble(state.appliedCoupon!.data.appliedCouponDiscountAmount.toString())).clamp(0.0, double.infinity))
                                                      .toStringAsFixed(2)
                                                  : tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString())
                                                      .toStringAsFixed(2))
                                              : (paymentState.paymentMothodType ==
                                                      'Wallet')
                                                  ? (state.appliedCouponCode != '' && state.appliedCoupon != null
                                                      ? ((tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString()) - tryParseDouble(state.appliedCoupon!.data.appliedCouponDiscountAmount.toString()) - tryParseDouble(pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.customerWallet.toString())).clamp(0.0, double.infinity))
                                                          .toStringAsFixed(2)
                                                      : (tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString()) -
                                                              tryParseDouble(pickAndDropDetailsState
                                                                  .pickUpNearByRidersResponseModel!
                                                                  .pickUpUserDataModel
                                                                  .userInfo
                                                                  .customerWallet
                                                                  .toString()))
                                                          .clamp(0.0, double.infinity)
                                                          .toStringAsFixed(2))
                                                  : tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString()).toStringAsFixed(2);
                                          var walletChecked =
                                              paymentState.paymentMothodType ==
                                                      'Wallet'
                                                  ? 'yes'
                                                  : 'no';
                                          context
                                              .read<PickAndDropDetailsCubit>()
                                              .setFutureTrip(true);

                                          if (pickAndDropDetailsState
                                                  .isFutureTrip ==
                                              true) {
                                            ConfirmRideServerRequestData
                                                confirmRideServerRequestData =
                                                ConfirmRideServerRequestData(
                                              sourceLatitude:
                                                  pickAndDropDetailsState
                                                      .pickUpNearByRidersResponseModel!
                                                      .pickUpUserDataModel
                                                      .userInfo
                                                      .sourceLatitude,
                                              sourceLongitude:
                                                  pickAndDropDetailsState
                                                      .pickUpNearByRidersResponseModel!
                                                      .pickUpUserDataModel
                                                      .userInfo
                                                      .sourceLongitude,
                                              destinationLatitude:
                                                  pickAndDropDetailsState
                                                      .pickUpNearByRidersResponseModel!
                                                      .pickUpUserDataModel
                                                      .userInfo
                                                      .destinationLatitude,
                                              destinationLongitude:
                                                  pickAndDropDetailsState
                                                      .pickUpNearByRidersResponseModel!
                                                      .pickUpUserDataModel
                                                      .userInfo
                                                      .destinationLongitude,
                                              destinationLatLngAr:
                                                  pickAndDropDetailsState
                                                      .dropLocations
                                                      .toString(),
                                              forWhom: 'myself',
                                              someoneMobile: pickAndDropDetailsState
                                                  .pickUpNearByRidersResponseModel!
                                                  .pickUpUserDataModel
                                                  .userInfo
                                                  .mobile,
                                              someoneName: pickAndDropDetailsState
                                                  .pickUpNearByRidersResponseModel!
                                                  .pickUpUserDataModel
                                                  .userInfo
                                                  .customerName,
                                              fromLocation:
                                                  pickAndDropDetailsState
                                                      .pickUpAddress
                                                      .toString(),
                                              vehicleName:
                                                  pickAndDropDetailsState
                                                      .availableVehicleModel!
                                                      .vehicleName,
                                              cabVehicleNameId:
                                                  pickAndDropDetailsState
                                                      .availableVehicleModel!
                                                      .cabVehicleNameId,
                                              //
                                              paymentMode: paymentState
                                                  .paymentMothodType!,
                                              isWalletChecked: walletChecked,
                                              isWalletPartPaymentUsed:
                                                  walletChecked == 'yes'
                                                      ? grandTotal != '0.00'
                                                          ? 'yes'
                                                          : 'no'
                                                      : 'no',
                                              walletPartPayment: walletChecked ==
                                                      'yes'
                                                  ? state.appliedCouponCode != '' &&
                                                          state.appliedCoupon !=
                                                              null
                                                      ? tryParseDouble(pickAndDropDetailsState
                                                                  .pickUpNearByRidersResponseModel!
                                                                  .pickUpUserDataModel
                                                                  .userInfo
                                                                  .customerWallet
                                                                  .toString()) >=
                                                              tryParseDouble(
                                                                  (tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString()) - tryParseDouble(state.appliedCoupon!.data.appliedCouponDiscountAmount.toString()))
                                                                      .toStringAsFixed(
                                                                          2))
                                                          ? (tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString()) - tryParseDouble(state.appliedCoupon!.data.appliedCouponDiscountAmount.toString()))
                                                              .toStringAsFixed(
                                                                  2)
                                                          : pickAndDropDetailsState
                                                              .pickUpNearByRidersResponseModel!
                                                              .pickUpUserDataModel
                                                              .userInfo
                                                              .customerWallet
                                                              .toString()
                                                      : tryParseDouble(pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.customerWallet.toString()) >= tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString())
                                                          ? pickAndDropDetailsState.availableVehicleModel!.grandTotal
                                                          : pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.customerWallet.toString()
                                                  : '',
                                              grandTotal: grandTotal,
                                              tipAmount: '',
                                              scheduleType: 'no',
                                              pickupDate:
                                                  DateFormat('dd-MM-yyyy')
                                                      .format(DateTime.now()),

                                              pickupTime: DateFormat('hh:mm a')
                                                  .format(DateTime.now()),
                                              distance: pickAndDropDetailsState
                                                  .availableVehicleModel!
                                                  .distance,
                                              time: '',
                                              fareCharges:
                                                  pickAndDropDetailsState
                                                      .availableVehicleModel!
                                                      .fareDetails
                                                      .basicFareAmount,
                                              otherTax: pickAndDropDetailsState
                                                  .availableVehicleModel!
                                                  .fareDetails
                                                  .otherCharges,

                                              couponCode: state.appliedCoupon !=
                                                          null &&
                                                      state.appliedCouponCode !=
                                                          ''
                                                  ? state.appliedCouponCode!
                                                  : '',
                                              couponCodeId:
                                                  state.appliedCouponId != null
                                                      ? state.appliedCouponId!
                                                      : '',
                                              couponCodeDiscount: state
                                                              .appliedCoupon !=
                                                          null &&
                                                      state.appliedCouponCode !=
                                                          ''
                                                  ? state.appliedCoupon!.data
                                                      .appliedCouponDiscountAmount
                                                      .toString()
                                                  : '',
                                              goodsType: pickAndDropDetailsState
                                                  .goodsType
                                                  .toString(),
                                            );
                                            context
                                                .read<PickAndDropDetailsCubit>()
                                                .confirmRide(
                                                    confirmRideServerRequestData);
                                            print('trtrtrtr123');
                                          }
                                          print('trtrtrtr');
                                        },
                                  buttonName:
                                      pickAndDropDetailsState.isLoading ||
                                              pickAndDropDetailsState
                                                  .confirmRideLoad
                                          ? "Please wait.."
                                          : "Confirm Request",
                                  textFontSize: 14,
                                );
                              } else {
                                // If both dateController and timeController are not null and not empty
                                return BlocBuilder<PickAndDropDetailsCubit,
                                    PickAndDropDetailsState>(
                                  builder: (context, pickAndDropDetailsState) {
                                    return ThemeElevatedButton(
                                      onPressed: pickAndDropDetailsState
                                              .confirmRideLoad
                                          ? () {}
                                          : () {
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
                                                  return Center(
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              20.0),
                                                      child: Material(
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      20.0),
                                                        ),
                                                        color: Colors.white,
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(20.0),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: <Widget>[
                                                              const CommonProximaNovaTextWidget(
                                                                text:
                                                                    "Confirm Request",
                                                                color: ApplicationColours
                                                                    .blackColor,
                                                                fontSize: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                              const SizedBox(
                                                                  height: 20.0),
                                                              SechduleConfirmPopWidget(
                                                                pickUpAddress:
                                                                    pickAndDropDetailsState
                                                                        .pickUpAddress,
                                                                dropAddress1:
                                                                    pickAndDropDetailsState
                                                                        .dropAddress1,
                                                                dropAddress3:
                                                                    pickAndDropDetailsState
                                                                        .dropAddress1,
                                                                dropAddress2:
                                                                    pickAndDropDetailsState
                                                                        .dropAddress1,
                                                                vechileImage:
                                                                    pickAndDropDetailsState
                                                                        .availableVehicleModel!
                                                                        .vehicleImage,
                                                                vechileType:
                                                                    pickAndDropDetailsState
                                                                        .availableVehicleModel!
                                                                        .vehicleName,
                                                                finalAmount:
                                                                    pickAndDropDetailsState
                                                                        .availableVehicleModel!
                                                                        .grandTotal,
                                                                scheduleDate:
                                                                    '${pickAndDropDetailsState.dateController!.text.trim()} ${pickAndDropDetailsState.timeController!.text.trim()}',
                                                              ),
                                                              const SizedBox(
                                                                height: 10,
                                                              ),
                                                              BlocBuilder<
                                                                  PickAndDropDetailsCubit,
                                                                  PickAndDropDetailsState>(
                                                                builder: (context,
                                                                    pickAndDropDetailsState) {
                                                                  return ThemeElevatedButton(
                                                                    height: 40,
                                                                    width: 140,
                                                                    buttonName: pickAndDropDetailsState
                                                                            .confirmRideLoad
                                                                        ? "Please wait.."
                                                                        : "Confirm",
                                                                    onPressed: pickAndDropDetailsState
                                                                            .confirmRideLoad
                                                                        ? () {}
                                                                        : () {
                                                                            var grandTotal = (paymentState.paymentMothodType == 'COD')
                                                                                ? (state.appliedCouponCode != '' && state.appliedCoupon != null ? (tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString()) - tryParseDouble(state.appliedCoupon!.data.appliedCouponDiscountAmount.toString())).clamp(0.0, double.infinity).toStringAsFixed(2) : tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString()).toStringAsFixed(2))
                                                                                : (paymentState.paymentMothodType == 'Wallet')
                                                                                    ? (state.appliedCouponCode != '' && state.appliedCoupon != null ? (tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString()) - tryParseDouble(state.appliedCoupon!.data.appliedCouponDiscountAmount.toString()) - tryParseDouble(pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.customerWallet.toString())).clamp(0.0, double.infinity).toStringAsFixed(2) : (tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString()) - tryParseDouble(pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.customerWallet.toString())).clamp(0.0, double.infinity).toStringAsFixed(2))
                                                                                    : tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString()).toStringAsFixed(2);
                                                                            var walletChecked = paymentState.paymentMothodType == 'Wallet'
                                                                                ? 'yes'
                                                                                : 'no';
                                                                            context.read<PickAndDropDetailsCubit>().setSechduleType('yes');
                                                                            ConfirmRideServerRequestData confirmRideServerRequestData = ConfirmRideServerRequestData(
                                                                                sourceLatitude: pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.sourceLatitude,
                                                                                sourceLongitude: pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.sourceLongitude,
                                                                                destinationLatitude: pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.destinationLatitude,
                                                                                destinationLongitude: pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.destinationLongitude,
                                                                                destinationLatLngAr: pickAndDropDetailsState.dropLocations.toString(),
                                                                                forWhom: 'myself',
                                                                                someoneMobile: pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.mobile,
                                                                                someoneName: pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.customerName,
                                                                                fromLocation: pickAndDropDetailsState.pickUpAddress.toString(),
                                                                                vehicleName: pickAndDropDetailsState.availableVehicleModel!.vehicleName,
                                                                                cabVehicleNameId: pickAndDropDetailsState.availableVehicleModel!.cabVehicleNameId,
                                                                                //
                                                                                paymentMode: paymentState.paymentMothodType!,
                                                                                isWalletChecked: walletChecked,
                                                                                isWalletPartPaymentUsed: walletChecked == 'yes'
                                                                                    ? grandTotal != '0.00'
                                                                                        ? 'yes'
                                                                                        : 'no'
                                                                                    : 'no',
                                                                                walletPartPayment: walletChecked == 'yes'
                                                                                    ? state.appliedCouponCode != '' && state.appliedCoupon != null
                                                                                        ? tryParseDouble(pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.customerWallet.toString()) >= tryParseDouble(((tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString()) - tryParseDouble(state.appliedCoupon!.data.appliedCouponDiscountAmount.toString()))).toStringAsFixed(2))
                                                                                            ? ((tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString()) - tryParseDouble(state.appliedCoupon!.data.appliedCouponDiscountAmount.toString()))).toStringAsFixed(2)
                                                                                            : pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.customerWallet.toString()
                                                                                        : tryParseDouble(pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.customerWallet.toString()) >= tryParseDouble(pickAndDropDetailsState.availableVehicleModel!.grandTotal.toString())
                                                                                            ? pickAndDropDetailsState.availableVehicleModel!.grandTotal
                                                                                            : pickAndDropDetailsState.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo.customerWallet.toString()
                                                                                    : '',
                                                                                grandTotal: grandTotal,
                                                                                tipAmount: '',
                                                                                scheduleType: 'yes',
                                                                                pickupDate: pickAndDropDetailsState.dateController!.text.trim(),
                                                                                pickupTime: pickAndDropDetailsState.timeController!.text.trim(),
                                                                                distance: pickAndDropDetailsState.availableVehicleModel!.distance,
                                                                                time: pickAndDropDetailsState.timeController!.text.trim(),
                                                                                fareCharges: pickAndDropDetailsState.availableVehicleModel!.fareDetails.basicFareAmount,
                                                                                otherTax: pickAndDropDetailsState.availableVehicleModel!.fareDetails.otherCharges,
                                                                                couponCode: state.appliedCouponCode != null && state.appliedCouponCode != '' ? state.appliedCouponCode! : '',
                                                                                couponCodeId: state.appliedCouponId != null && state.appliedCouponCode != '' ? state.appliedCouponId! : '',
                                                                                couponCodeDiscount: state.appliedCouponCode != null && state.appliedCouponCode != '' ? state.appliedCoupon!.data.appliedCouponDiscountAmount.toString() : '',
                                                                                goodsType: pickAndDropDetailsState.goodsType.toString());
                                                                            context.read<PickAndDropDetailsCubit>().confirmRide(confirmRideServerRequestData);
                                                                            Navigator.pop(context);
                                                                          },
                                                                  );
                                                                },
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                      buttonName: pickAndDropDetailsState
                                              .confirmRideLoad
                                          ? "Please wait.."
                                          : "Confirm Request\n${pickAndDropDetailsState.dateController!.text.trim()}${pickAndDropDetailsState.timeController!.text.trim()}",
                                      textFontSize: 11,
                                    );
                                  },
                                );
                              }
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }

  Set<Marker> _buildMarkers(List<Marker> markers) {
    return markers.map((marker) {
      return Marker(
        markerId: marker.markerId,
        position: marker.position,
        icon: marker.icon,
        infoWindow: InfoWindow(title: marker.infoWindow.title),
      );
    }).toSet();
  }
}

// void showCustomModalPopup(BuildContext context) {
//   showGeneralDialog(
//     context: context,
//     barrierDismissible: true,
//     barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
//     barrierColor: Colors.black.withOpacity(0.5),
//     transitionDuration: const Duration(milliseconds: 200),
//     pageBuilder: (BuildContext buildContext, Animation animation,
//         Animation secondaryAnimation) {
//       return Center(
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Material(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20.0),
//             ),
//             color: Colors.white,
//             child: Container(
//               padding: const EdgeInsets.all(20.0),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: <Widget>[
//                   const CommonProximaNovaTextWidget(
//                     text: "Confirm Request",
//                     color: ApplicationColours.blackColor,
//                     fontSize: 14,
//                     fontWeight: FontWeight.w500,
//                   ),
//                   const SizedBox(height: 20.0),
//                   const SechduleConfirmPopWidget(),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   ThemeElevatedButton(
//                     buttonName: "Confirm",
//                     onPressed: () {
//                       Navigator.pop(context);
//                       Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) => const SucessDataScreen()));
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       );
//     },
//   );
// }
