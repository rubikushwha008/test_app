import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:maps_launcher/maps_launcher.dart';
import 'package:willcartfood/main_home/food_module/food_bottom_bar/bottom_bar/food_bottom_sscreen.dart';
import 'package:willcartfood/main_home/food_module/order_placed/logic/order_placed/OrderPlaced_cubit.dart';
import 'package:willcartfood/main_home/order_details/logic/order_detail/OrderDetails_cubit.dart';
import 'package:willcartfood/main_home/track_order/screen/food_tracking_screen.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/back_button_widget.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/dotted_line_widget.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';
import 'package:url_launcher/url_launcher.dart' as UrlLauncher;

import '../../../main_home_bottom_bar/screens/main_home_bottom_bar.dart';
import '../../../widgets/service_booking_details_widget.dart';
import '../logic/order_detail/payment_cubit.dart';

class UpcomingOrderScreen extends StatefulWidget {
  final String arguments;
  const UpcomingOrderScreen({super.key, required this.arguments});

  @override
  State<UpcomingOrderScreen> createState() => _UpcomingOrderScreenState();
}

class _UpcomingOrderScreenState extends State<UpcomingOrderScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrderDetailsCubit(refId: widget.arguments),
      child: BlocListener<OrderPaymentCubit, OrderPaymentState>(
        listener: (context, state) {
          if (state is OrderPaymentInitiating) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => const Center(
                child: CircularProgressIndicator(),
              ),
            );
          }

          if (state is OrderPaymentSuccess) {
            Navigator.pop(context); // close loader

            // 🔥 REFRESH ORDER DETAILS
            context.read<OrderDetailsCubit>().fetchRepository();
          }

          if (state is OrderPaymentFailed) {
            Navigator.pop(context); // close loader

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: BlocBuilder<OrderDetailsCubit, OrderDetailsState>(
          builder: (context, state) {
            if (state is OrderDetailsLoadedState) {
              return RefreshIndicator(
                backgroundColor: ApplicationColours.mainColor,
                color: Colors.white,
                onRefresh: () async {
                  context.read<OrderDetailsCubit>().fetchRepository();
                },
                child: Scaffold(
                  backgroundColor: ApplicationColours.backgroundColor,
                  appBar: AppBar(
                    backgroundColor: ApplicationColours.mainColor,
                    automaticallyImplyLeading: false,
                    shape: const OutlineInputBorder(
                        borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(25),
                            bottomRight: Radius.circular(25)),
                        borderSide: BorderSide.none),
                    leading: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: BackBtn.backButton(context),
                    ),
                    elevation: 0,
                    titleSpacing: 6,
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'ORDER # ${state.aboutRestaurantModel.refId}',
                          style: const TextStyle(
                            color: ApplicationColours.whiteColor,
                            fontSize: 15,
                            fontFamily: ApplicationFont.manropeFontFamily,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          ' ${state.aboutRestaurantModel.serviceStatus}',
                          style: const TextStyle(
                            color: ApplicationColours.whiteColor,
                            fontSize: 11,
                            fontFamily: ApplicationFont.manropeFontFamily,
                            fontWeight: FontWeight.w400,
                          ),
                        )
                      ],
                    ),
                  ),
                  body: ListView(
                    children: [
                      10.ph,
                      state.aboutRestaurantModel.selfPickAccepted == "no"
                          ? Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 25),
                              child: Column(
                                children: [
                                  IntrinsicHeight(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Transform.translate(
                                              offset: const Offset(-2, 0),
                                              child: Image.asset(
                                                  'assets/images/order_pin.png',
                                                  height: 16,
                                                  width: 16),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 5),
                                              child: Container(
                                                height: 72,
                                                //height: double.infinity,
                                                width: 2,
                                                color: Colors.grey.shade200,
                                              ),
                                            ),
                                            // Container(height: double.infinity ,width: 1.5,color: Colors.grey.,)
                                          ],
                                        ),
                                        5.pw,
                                        if (state.aboutRestaurantModel
                                                .restaurantDetails !=
                                            null)
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Text(
                                                  '${state.aboutRestaurantModel.restaurantDetails!.restaurantName}',
                                                  style: TextStyle(
                                                    color: ApplicationColours
                                                        .headingColor,
                                                    fontSize: 14,
                                                    fontFamily: ApplicationFont
                                                        .manropeFontFamily,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                5.ph,
                                                Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    // const Icon(
                                                    //   Icons.location_on,
                                                    //   color: ApplicationColours
                                                    //       .mainColor,
                                                    //   size: 15,
                                                    // ),
                                                    Expanded(
                                                      // width: 200,
                                                      child: Text(
                                                        state
                                                            .aboutRestaurantModel
                                                            .restaurantDetails!
                                                            .displayAddress
                                                            .toString()
                                                            .trimLeft(),
                                                        maxLines: 3,
                                                        style: const TextStyle(
                                                          color:
                                                              Color(0xFF3A3A3A),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          fontSize: 12,
                                                          fontFamily:
                                                              ApplicationFont
                                                                  .manropeFontFamily,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                                3.ph,
                                                CommonProximaNovaTextWidget(
                                                    text: state
                                                        .aboutRestaurantModel
                                                        .restaurantDetails!
                                                        .mobile),
                                                20.ph,
                                              ],
                                            ),
                                          ),
                                        if (state.aboutRestaurantModel
                                                .restaurantDetails ==
                                            null)
                                          const Text(
                                            "Restaurant not exist",
                                            style: TextStyle(
                                              color: Color(0xFF3A3A3A),
                                              overflow: TextOverflow.ellipsis,
                                              fontSize: 12,
                                              fontFamily: ApplicationFont
                                                  .manropeFontFamily,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  IntrinsicHeight(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            SvgPicture.asset(
                                              SVGAssetsImages.pinIcon,
                                              height: 20,
                                              width: 20,
                                              colorFilter:
                                                  const ColorFilter.mode(
                                                      Colors.red,
                                                      BlendMode.srcIn),
                                            ),
                                            // Padding(
                                            //   padding:
                                            //       const EdgeInsets.only(left: 5),
                                            //   child: Container(
                                            //     height: 60,
                                            //     //height: double.infinity,
                                            //     width: 2,
                                            //     color: Colors.grey.shade200,
                                            //   ),
                                            // ),
                                            // Container(height: double.infinity ,width: 1.5,color: Colors.grey.,)
                                          ],
                                        ),
                                        5.pw,
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                '${state.aboutRestaurantModel.customerDetails.customerName}',
                                                style: TextStyle(
                                                  color: ApplicationColours
                                                      .headingColor,
                                                  fontSize: 14,
                                                  fontFamily: ApplicationFont
                                                      .manropeFontFamily,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              5.ph,
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  // const Icon(
                                                  //   Icons.location_on,
                                                  //   color: ApplicationColours
                                                  //       .mainColor,
                                                  //   size: 15,
                                                  // ),
                                                  Expanded(
                                                    // width: 200,
                                                    child: Text(
                                                      state.aboutRestaurantModel
                                                          .customerAddress
                                                          .toString()
                                                          .trimLeft(),
                                                      style: const TextStyle(
                                                        color:
                                                            Color(0xFF3A3A3A),
                                                        fontSize: 12,
                                                        fontFamily: ApplicationFont
                                                            .manropeFontFamily,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            )
                          : const SizedBox.shrink(),
                      10.ph,
                      state.aboutRestaurantModel.selfPickAccepted == "no"
                          ? Container(
                              height: 40,
                              width: double.infinity,
                              color: const Color(0xffE9E9E9),
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 25),
                                child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      "DETAILS",
                                      style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: "manrope",
                                          color:
                                              ApplicationColours.headingColor),
                                    )),
                              ),
                            )
                          : const SizedBox.shrink(),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          margin: const EdgeInsets.only(top: 4, right: 5),
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                              color: ApplicationColours.greenColor,
                              borderRadius: BorderRadius.circular(3)),
                          child: CommonProximaNovaTextWidget(
                            text:
                                "OTP : ${state.aboutRestaurantModel.deliveryOtp}",
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: ListTile(
                          leading: Image.asset(
                            state.aboutRestaurantModel.serviceStatus ==
                                    "Pending"
                                ? 'assets/food_restaurant/Pending_orderView.png'
                                : state.aboutRestaurantModel.serviceStatus ==
                                            "Waiting For Pickup" ||
                                        state.aboutRestaurantModel
                                                .serviceStatus ==
                                            "Waiting For Delivery Person"
                                    ? 'assets/food_restaurant/Waiting_Deliver_ Person_orderview.png'
                                    : state.aboutRestaurantModel
                                                .serviceStatus ==
                                            "Accepted"
                                        ? 'assets/food_restaurant/Preparing_orderView.png'
                                        : state.aboutRestaurantModel
                                                    .serviceStatus ==
                                                "Ready To Pickup"
                                            ? 'assets/food_restaurant/OrderReady_orderview.png'
                                            : state.aboutRestaurantModel
                                                            .serviceStatus ==
                                                        "Pickedup" &&
                                                    state.aboutRestaurantModel
                                                            .serviceStatus ==
                                                        "Reached Delivery"
                                                ? 'assets/food_restaurant/Out_For_Delivery_orderview.png'
                                                : state.aboutRestaurantModel
                                                            .serviceStatus ==
                                                        "Completed"
                                                    ? 'assets/food_restaurant/Completed_orderview.png'
                                                    : state.aboutRestaurantModel
                                                                .serviceStatus ==
                                                            "Unsuccessful"
                                                        ? 'assets/food_restaurant/Rejected_orderview.png'
                                                        : state.aboutRestaurantModel
                                                                    .serviceStatus ==
                                                                "Out For Delivery"
                                                            ? "assets/food_restaurant/Out_For_Delivery_orderview.png"
                                                            : "assets/images/logo.png",
                            height: 45,
                            width: 45,
                          ),
                          minLeadingWidth: 10,
                          title: Text(
                            state.aboutRestaurantModel.serviceStatus,
                            style: const TextStyle(
                              color: ApplicationColours.darkColor,
                              fontSize: 14,
                              fontFamily: ApplicationFont.manropeFontFamily,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          subtitle: Text(
                            '${state.aboutRestaurantModel.serviceDate}',
                            style: const TextStyle(
                              color: Color(0xFF3A3A3A),
                              fontSize: 13,
                              fontFamily: ApplicationFont.manropeFontFamily,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      state.aboutRestaurantModel.selfPickAccepted == "no"
                          ? const SizedBox.shrink()
                          : Container(
                              height: 40,
                              width: double.infinity,
                              color: const Color(0xffE9E9E9),
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 25),
                                child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      'SELF PICKUP',
                                      style: TextStyle(
                                        color: ApplicationColours.headingColor,
                                        fontSize: 11,
                                        fontFamily:
                                            ApplicationFont.manropeFontFamily,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    )),
                              ),
                            ),
                      state.aboutRestaurantModel.selfPickAccepted == "no"
                          ? const SizedBox.shrink()
                          : (state.aboutRestaurantModel.restaurantDetails !=
                                  null)
                              ? Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${state.aboutRestaurantModel.restaurantDetails!.restaurantName}',
                                            style: const TextStyle(
                                              color:
                                                  ApplicationColours.darkColor,
                                              fontSize: 14,
                                              fontFamily: ApplicationFont
                                                  .manropeFontFamily,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          10.ph,
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Icon(
                                                Icons.location_on,
                                                color: ApplicationColours
                                                    .mainColor,
                                                size: 15,
                                              ),
                                              SizedBox(
                                                width: 200,
                                                child: Text(
                                                  state
                                                      .aboutRestaurantModel
                                                      .restaurantDetails!
                                                      .displayAddress
                                                      .toString()
                                                      .trimLeft(),
                                                  style: const TextStyle(
                                                    color: Color(0xFF3A3A3A),
                                                    fontSize: 13,
                                                    fontFamily: ApplicationFont
                                                        .manropeFontFamily,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                      const SizedBox(
                                        width: 15,
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              InkWell(
                                                onTap: () {
                                                  UrlLauncher.launch(
                                                      'tel:+${state.aboutRestaurantModel.restaurantDetails!.mobile.toString()}');
                                                },
                                                child: Image.asset(
                                                  'assets/home_page/Group 1072.png',
                                                  width: 25,
                                                  height: 25,
                                                ),
                                              ),
                                              const SizedBox(
                                                width: 10,
                                              ),
                                              InkWell(
                                                onTap: () {
                                                  MapsLauncher
                                                      .launchCoordinates(
                                                    double.parse(state
                                                        .aboutRestaurantModel
                                                        .restaurantLat),
                                                    double.parse(state
                                                        .aboutRestaurantModel
                                                        .restaurantLng),
                                                  );
                                                },
                                                child: Image.asset(
                                                  'assets/home_page/Group 1428 (2).png',
                                                  width: 25,
                                                  height: 25,
                                                ),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                )
                              : SizedBox.shrink(),
                      state.aboutRestaurantModel.specialInstructions == ""
                          ? const SizedBox.shrink()
                          : Container(
                              height: 40,
                              width: double.infinity,
                              color: const Color(0xffE9E9E9),
                              child: const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 25),
                                child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      'COOKING INSTRUCTIONS',
                                      style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: "manrope"),
                                    )),
                              ),
                            ),
                      state.aboutRestaurantModel.specialInstructions == ""
                          ? const SizedBox.shrink()
                          : 7.ph,
                      state.aboutRestaurantModel.specialInstructions == ""
                          ? const SizedBox.shrink()
                          : Padding(
                              padding: const EdgeInsets.only(
                                  left: 25, right: 15, bottom: 5),
                              child: Text(
                                '${state.aboutRestaurantModel.specialInstructions}',
                                style: const TextStyle(
                                  color: Color(0xFF3A3A3A),
                                  fontSize: 13,
                                  fontFamily: ApplicationFont.manropeFontFamily,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 25, vertical: 8),
                        child: Column(
                          children: [
                            BookingText(
                              title: 'Order Created',
                              value: state.aboutRestaurantModel.createdAt,
                            ),
                            if (state.aboutRestaurantModel.completedAt != '')
                              BookingText(
                                title: 'Order Completed',
                                value: state.aboutRestaurantModel.completedAt,
                              ),
                          ],
                        ),
                      ),
                      Container(
                        height: 40,
                        width: double.infinity,
                        color: const Color(0xffE9E9E9),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 25),
                          child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'BILL DETAILS',
                                style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: "manrope",
                                    color: ApplicationColours.headingColor),
                              )),
                        ),
                      ),
                      7.ph,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Container(
                          decoration: ShapeDecoration(
                            color: ApplicationColours.whiteColor,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                            shadows: const [
                              BoxShadow(
                                color: Color(0x26000000),
                                blurRadius: 4,
                                offset: Offset(0, 0),
                                spreadRadius: 0,
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                for (int i = 0;
                                    i <
                                        state.aboutRestaurantModel.cartItems
                                            .length;
                                    i++)
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
                                                0.65,
                                            child: Text(
                                              '${state.aboutRestaurantModel.cartItems[i].restaurantFoodItemsName}  X  ${state.aboutRestaurantModel.cartItems[i].qty}',
                                              style: const TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                          ),
                                          Text(
                                            '₹ ${double.parse((double.parse(state.aboutRestaurantModel.cartItems[i].applicablePrice.toString().replaceAll(',', '')) * int.parse(state.aboutRestaurantModel.cartItems[i].qty)).toString()).toStringAsFixed(2)}',
                                            style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500),
                                          ),
                                        ],
                                      ),
                                      state.aboutRestaurantModel.cartItems[i]
                                                  .restaurantFoodItemAddonsNames ==
                                              ""
                                          ? const SizedBox.shrink()
                                          : const Padding(
                                              padding: EdgeInsets.only(
                                                  top: 5.0, bottom: 5.0),
                                              child: Text(
                                                'Addons',
                                                style: TextStyle(
                                                    fontSize: 13,
                                                    fontWeight:
                                                        FontWeight.w500),
                                              ),
                                            ),
                                      state.aboutRestaurantModel.cartItems[i]
                                                  .restaurantFoodItemAddonsNames ==
                                              ""
                                          ? const SizedBox.shrink()
                                          : Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    state
                                                        .aboutRestaurantModel
                                                        .cartItems[i]
                                                        .restaurantFoodItemAddonsNames,
                                                    style: const TextStyle(
                                                        fontSize: 13),
                                                  ),
                                                ),
                                                Text(
                                                  '₹ ${state.aboutRestaurantModel.cartItems[i].addOnsAmount}',
                                                  style: const TextStyle(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w500),
                                                ),
                                              ],
                                            ),
                                    ],
                                  ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 7),
                                  child: CustomPaint(
                                    painter: DottedLinePainter(),
                                    child: const SizedBox(
                                      width: double.infinity,
                                      height: 1,
                                    ),
                                  ),
                                ),
                                5.ph,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'Sub Total',
                                      style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    Text(
                                      '₹ ${state.aboutRestaurantModel.subTotal}',
                                      style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                                if (state.aboutRestaurantModel
                                            .membershipPlanId !=
                                        '' &&
                                    state.aboutRestaurantModel
                                            .membershipPlanId !=
                                        '0')
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          'Membership Plan Amount',
                                          style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500),
                                        ),
                                        Text(
                                          '₹ ${state.aboutRestaurantModel.membershipPlanAmount}',
                                          style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                  ),
                                if (state.aboutRestaurantModel
                                        .appliedDeliveryCharge !=
                                    '0.00')
                                  5.ph,
                                if (state.aboutRestaurantModel
                                        .appliedDeliveryCharge !=
                                    '0.00')
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'Delivery partner fee',
                                        style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      Text(
                                        '₹ ${state.aboutRestaurantModel.appliedDeliveryCharge}',
                                        style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                if (state.aboutRestaurantModel.specialCharges
                                    .isNotEmpty)
                                  ListView.builder(
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemCount: state.aboutRestaurantModel
                                        .specialCharges.length,
                                    itemBuilder: (context, index) {
                                      final tax = state.aboutRestaurantModel
                                          .specialCharges[index];
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 5,
                                        ), // control spacing
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(tax.chargeName ?? "",
                                                style: const TextStyle(
                                                    fontSize: 13,
                                                    fontWeight:
                                                        FontWeight.w500)),
                                            Text(
                                                "₹${tax.appliedSpecialChargeAmount ?? "0"}",
                                                style: const TextStyle(
                                                    fontSize: 14,
                                                    fontWeight:
                                                        FontWeight.w500)),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                if (double.parse(state
                                        .aboutRestaurantModel.tipAmount
                                        .toString()
                                        .replaceAll(',', '')) >
                                    0)
                                  5.ph,
                                if (double.parse(state
                                        .aboutRestaurantModel.tipAmount
                                        .toString()
                                        .replaceAll(',', '')) >
                                    0)
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'Delivery Tip',
                                        style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      Text(
                                        '₹ ${state.aboutRestaurantModel.tipAmount}',
                                        style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                5.ph,
                                state.aboutRestaurantModel
                                                .appliedGstTaxAmount ==
                                            "0" ||
                                        state.aboutRestaurantModel
                                                .appliedGstTaxAmount ==
                                            "0.00"
                                    ? const SizedBox.shrink()
                                    : Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text(
                                            'CGST',
                                            style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500),
                                          ),
                                          Text(
                                            '₹ ${state.aboutRestaurantModel.appliedGstTaxAmount}',
                                            style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500),
                                          ),
                                        ],
                                      ),
                                state.aboutRestaurantModel
                                                .appliedGstTaxAmount ==
                                            "0" ||
                                        state.aboutRestaurantModel
                                                .appliedGstTaxAmount ==
                                            "0.00"
                                    ? const SizedBox.shrink()
                                    : 5.ph,
                                state.aboutRestaurantModel
                                                .appliedSgstTaxAmount ==
                                            "0" ||
                                        state.aboutRestaurantModel
                                                .appliedSgstTaxAmount ==
                                            "0.00"
                                    ? const SizedBox.shrink()
                                    : Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text(
                                            'SGST',
                                            style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500),
                                          ),
                                          Text(
                                            '₹ ${state.aboutRestaurantModel.appliedSgstTaxAmount}',
                                            style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500),
                                          ),
                                        ],
                                      ),
                                state.aboutRestaurantModel
                                                .appliedSgstTaxAmount ==
                                            "0" ||
                                        state.aboutRestaurantModel
                                                .appliedSgstTaxAmount ==
                                            "0.00"
                                    ? const SizedBox.shrink()
                                    : 5.ph,
                                state.aboutRestaurantModel
                                                .appliedOtherTaxAmount ==
                                            "0" ||
                                        state.aboutRestaurantModel
                                                .appliedOtherTaxAmount ==
                                            "0.00"
                                    ? const SizedBox.shrink()
                                    : Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text(
                                            'Other Tax',
                                            style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500),
                                          ),
                                          Text(
                                            '₹ ${state.aboutRestaurantModel.appliedOtherTaxAmount}',
                                            style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500),
                                          ),
                                        ],
                                      ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 7),
                                  child: CustomPaint(
                                    painter: DottedLinePainter(),
                                    child: const SizedBox(
                                      width: double.infinity,
                                      height: 1,
                                    ),
                                  ),
                                ),
                                state.aboutRestaurantModel.couponCode != ""
                                    ? Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text(
                                            'Coupon',
                                            style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500),
                                          ),
                                          Text(
                                            '- ₹ ${state.aboutRestaurantModel.appliedDiscountAmount}',
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                color: ApplicationColours
                                                    .mainColor),
                                          ),
                                        ],
                                      )
                                    : const SizedBox.shrink(),
                                if (double.parse(state
                                        .aboutRestaurantModel.packingFee
                                        .toString()
                                        .replaceAll(',', '')) >
                                    0) ...[
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          'Convenience Fee',
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500),
                                        ),
                                        RichText(
                                            textAlign: TextAlign.end,
                                            text: TextSpan(children: [
                                              TextSpan(
                                                text:
                                                    "₹ ${state.aboutRestaurantModel.packingFee}",
                                                style: TextStyle(
                                                  color: ApplicationColours
                                                      .headingColor,
                                                  fontSize: 14,
                                                  fontFamily: ApplicationFont
                                                      .manropeFontFamily,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              WidgetSpan(
                                                  child: Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: 10),
                                                      child: Text(
                                                        "₹${state.aboutRestaurantModel.packingFeeCutoff}",
                                                        style: const TextStyle(
                                                            color:
                                                                Color.fromARGB(
                                                                    255,
                                                                    0,
                                                                    0,
                                                                    0),
                                                            fontSize: 10,
                                                            fontFamily:
                                                                ApplicationFont
                                                                    .manropeFontFamily,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            decoration:
                                                                TextDecoration
                                                                    .lineThrough),
                                                      )))
                                            ]))
                                      ],
                                    ),
                                  ),
                                ],
                                if (state.aboutRestaurantModel
                                            .throughWalletAmount !=
                                        '' ||
                                    state.aboutRestaurantModel.paymentMode ==
                                        "Wallet")
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          'Used Wallet Amount',
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500),
                                        ),
                                        Text(
                                          state.aboutRestaurantModel
                                                      .paymentMode ==
                                                  "Wallet"
                                              ? '- ₹ ${state.aboutRestaurantModel.grandTotal}'
                                              : '- ₹ ${state.aboutRestaurantModel.throughWalletAmount}',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                              color:
                                                  ApplicationColours.mainColor),
                                        ),
                                      ],
                                    ),
                                  ),
                                if (double.parse(state
                                        .aboutRestaurantModel.balanceAmount
                                        .toString()
                                        .replaceAll(',', '')) >
                                    0)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          state.aboutRestaurantModel
                                                      .paymentMode ==
                                                  "Phonepe"
                                              ? 'Online Paid'
                                              : 'Balance Amount',
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500),
                                        ),
                                        Text(
                                          '₹ ${state.aboutRestaurantModel.balanceAmount}',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                              color:
                                                  ApplicationColours.mainColor),
                                        ),
                                      ],
                                    ),
                                  ),
                                5.ph,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Total',
                                      style: TextStyle(
                                          color:
                                              ApplicationColours.headingColor,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      ' ₹ ${state.aboutRestaurantModel.grandTotal}',
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: ApplicationColours.mainColor),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      state.aboutRestaurantModel.cancelButtonDisplay
                                  .toString() ==
                              "1"
                          ? Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 5),
                              child: MaterialButton(
                                onPressed: () {
                                  print('cancel button tapped');
                                  cancelOrderAsk(context, widget.arguments);
                                },
                                color: Colors.red,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)),
                                minWidth: double.infinity,
                                height: 45,
                                child: const Text(
                                  'CANCEL ORDER',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: ApplicationColours.whiteColor,
                                    fontSize: 12,
                                    fontFamily:
                                        ApplicationFont.manropeFontFamily,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                      if (state.aboutRestaurantModel.serviceStatus !=
                          'Completed')
                        state.aboutRestaurantModel.selfPickAccepted == "no"
                            ? Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 5),
                                child: MaterialButton(
                                  onPressed: () {
                                    print('confirm button tapped');

                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                FoodTrackingScreen(
                                                  refId: widget.arguments,
                                                )));
                                  },
                                  color: ApplicationColours.mainColor,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                  minWidth: double.infinity,
                                  height: 45,
                                  child: const Text(
                                    'TRACK ORDER..',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: ApplicationColours.whiteColor,
                                      fontSize: 12,
                                      fontFamily:
                                          ApplicationFont.manropeFontFamily,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              )
                            : const SizedBox.shrink(),
                      if (state.aboutRestaurantModel.serviceStatus !=
                          'Completed')
                        state.aboutRestaurantModel.paymentMode ==
                                    "Pay On Delivery" &&
                                state.aboutRestaurantModel.paymentStatus ==
                                    'Pending'
                            ? Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 5),
                                child: Column(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: ApplicationColours.mainColor
                                            .withOpacity(0.05),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: ApplicationColours.mainColor
                                              .withOpacity(0.2),
                                        ),
                                      ),
                                      child: Column(
                                        children: [
                                          // ℹ️ Info Row
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.info_outline,
                                                size: 16,
                                                color: ApplicationColours
                                                    .mainColor,
                                              ),
                                              const SizedBox(width: 6),
                                              Expanded(
                                                child: Text(
                                                  'Avoid delivery issues — pay online for faster confirmation.',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.grey.shade700,
                                                    fontFamily: ApplicationFont
                                                        .manropeFontFamily,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),

                                          const SizedBox(height: 12),

                                          // 🔵 Pay Online Button
                                          BlocBuilder<OrderPaymentCubit,
                                              OrderPaymentState>(
                                            builder: (context, state) {
                                              final bool isProcessing = state
                                                  is OrderPaymentInitiating;

                                              return MaterialButton(
                                                onPressed: isProcessing
                                                    ? null // 🚫 disables multiple clicks
                                                    : () {
                                                        context
                                                            .read<
                                                                OrderPaymentCubit>()
                                                            .payOnline(
                                                              refId: widget
                                                                  .arguments,
                                                              context: context,
                                                            );
                                                      },
                                                color: ApplicationColours
                                                    .headingColor,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                minWidth: double.infinity,
                                                height: 45,
                                                elevation: isProcessing ? 0 : 2,
                                                child: isProcessing
                                                    ? SizedBox(
                                                        height: 22,
                                                        width: 22,
                                                        child:
                                                            CircularProgressIndicator(
                                                          strokeWidth: 2,
                                                          color:
                                                              ApplicationColours
                                                                  .headingColor,
                                                        ),
                                                      )
                                                    : const Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          Icon(
                                                            Icons.payment,
                                                            size: 18,
                                                            color:
                                                                ApplicationColours
                                                                    .whiteColor,
                                                          ),
                                                          SizedBox(width: 8),
                                                          Text(
                                                            'PAY ONLINE',
                                                            style: TextStyle(
                                                              color:
                                                                  ApplicationColours
                                                                      .whiteColor,
                                                              fontSize: 13,
                                                              fontFamily:
                                                                  ApplicationFont
                                                                      .manropeFontFamily,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                              );
                                            },
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ))
                            : const SizedBox.shrink()
                    ],
                  ),
                ),
              );
            } else if (state is OrderDetailsLoadingState) {
              return Scaffold(
                backgroundColor: ApplicationColours.backgroundColor,
                appBar: AppBar(
                  backgroundColor: ApplicationColours.backColor,
                  automaticallyImplyLeading: false,
                  shape: const OutlineInputBorder(
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(25),
                          bottomRight: Radius.circular(25)),
                      borderSide: BorderSide.none),
                  leading: Transform.scale(
                    scale: 0.55,
                    child: BackBtn.backButton(context),
                  ),
                  elevation: 0,
                  titleSpacing: 6,
                ),
                body: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: ListTile(
                        leading: buildSimmer1(
                          height: 45,
                          width: 45,
                        ),
                        minLeadingWidth: 10,
                        title: buildSimmer1(
                          height: 10,
                          width: 150,
                        ),
                        subtitle: buildSimmer1(
                          height: 19,
                          width: 180,
                        ),
                        trailing: buildSimmer1(
                          width: 73,
                          height: 16,
                        ),
                      ),
                    ),
                    Container(
                      height: 40,
                      width: double.infinity,
                      color: const Color(0xffE9E9E9),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: buildSimmer1(
                            width: 73,
                            height: 16,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              buildSimmer1(
                                width: 100,
                                height: 16,
                              ),
                              10.ph,
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  buildSimmer1(
                                    width: 15,
                                    height: 20,
                                  ),
                                  SizedBox(
                                    width: 200,
                                    child: buildSimmer1(
                                      width: 100,
                                      height: 45,
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                          const SizedBox(
                            width: 15,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              buildSimmer1(
                                width: 50,
                                height: 20,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 40,
                      width: double.infinity,
                      color: const Color(0xffE9E9E9),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: buildSimmer1(
                            width: 150,
                            height: 20,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 8),
                        child: buildSimmer1(
                          width: double.infinity,
                          height: 200,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            } else if (state is OrderDetailsErrorState) {
              return Scaffold(
                body: Center(
                  child: SizedBox(
                    height: 20,
                    width: 20,
                    child: Text(state.error),
                  ),
                ),
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }

  bool? hideCancelButton = false;

  Future<dynamic> cancelOrderAsk(BuildContext context, refId) {
    // Timer t = startTimer();
    // print(t);
    // t.cancel();
    return showModalBottomSheet(
      enableDrag: false,
      isDismissible: false,
      backgroundColor: const Color(0xFFF1F0F5),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      context: context,
      builder: (context) {
        return SizedBox(
          height: 177,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(
                        Icons.close,
                        size: 20,
                        color: Colors.red,
                      ),
                    )),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 18),
                child: Text(
                  'Are you sure you want to cancel\nthe order?',
                  style: TextStyle(
                    color: ApplicationColours.blackColor,
                    fontSize: 20,
                    fontFamily: ApplicationFont.manropeFontFamily,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        child: Text(
                          "Cancel Order",
                          style: TextStyle(
                            color: ApplicationColours.mainColor,
                            fontSize: 16,
                            fontFamily: ApplicationFont.manropeFontFamily,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                          cancelOrder(context, refId);
                        },
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: MaterialButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        minWidth: double.infinity,
                        color: ApplicationColours.mainColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6)),
                        child: const Text(
                          'Don\'t Cancel',
                          style: TextStyle(
                            color: ApplicationColours.whiteColor,
                            fontSize: 14,
                            fontFamily: ApplicationFont.manropeFontFamily,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Future<dynamic> cancelOrder(BuildContext context, refId) {
    TextEditingController cancelReason = TextEditingController();
    List<String> reason = [
      'I Changed my Mind',
      'The Rate is too Heavy',
      'My Issue has been resolved',
      'I found another restuarant',
      'I want another order',
    ];
    final ValueNotifier<int> selectedRadio = ValueNotifier<int>(0);
    return showModalBottomSheet(
      enableDrag: false,
      backgroundColor: const Color(0xFFF1F0F5),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      context: context,
      builder: (context) {
        return SizedBox(
          // height: 371,
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                      left: 15, right: 15, top: 15, bottom: 13),
                  child: Row(
                    children: [
                      const Text(
                        'Cancel Order',
                        style: TextStyle(
                          color: ApplicationColours.blackColor,
                          fontSize: 20,
                          fontFamily: ApplicationFont.manropeFontFamily,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          width: 25,
                          height: 25,
                          decoration: const ShapeDecoration(
                            color: Colors.white,
                            shape: OvalBorder(),
                            shadows: [
                              BoxShadow(
                                color: Color(0x3F000000),
                                blurRadius: 4,
                                offset: Offset(0, 0),
                                spreadRadius: 0,
                              )
                            ],
                          ),
                          child: const Icon(
                            Icons.close,
                            size: 18,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                CustomPaint(
                  painter: DottedLinePainter(),
                  child: const SizedBox(
                    width: double.infinity,
                    height: 1,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 7, left: 15),
                  child: Text(
                    'Reason for Cancellation',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: ApplicationFont.manropeFontFamily,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                5.ph,
                ListView.builder(
                  itemCount: reason.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return SizedBox(
                      height: 38,
                      child: Row(
                        children: [
                          ValueListenableBuilder<int>(
                            valueListenable: selectedRadio,
                            builder: (context, selectedValue, _) {
                              cancelReason.text = reason[index];
                              return Radio<int>(
                                value: index,
                                groupValue: selectedValue,
                                onChanged: (int? newValue) {
                                  selectedRadio.value = newValue!;
                                  print(selectedRadio.value);
                                  print(reason[selectedRadio.value]);
                                },
                              );
                            },
                          ),
                          Text(
                            reason[index],
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontFamily: ApplicationFont.manropeFontFamily,
                              fontWeight: FontWeight.w400,
                            ),
                          )
                        ],
                      ),
                    );
                  },
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 21, vertical: 15),
                  child: Text(
                    'Note: Delivery partner fee cannot be return ',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 10,
                      fontFamily: ApplicationFont.manropeFontFamily,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: BlocListener<OrderPlacedCubit, OrderPlacedState>(
                    listener: (context, state) {
                      if (state is OrderPlacedError) {
                        print("muralii...");
                        Fluttertoast.showToast(
                            msg: state.error.toString(),
                            toastLength: Toast.LENGTH_SHORT,
                            gravity: ToastGravity.BOTTOM,
                            timeInSecForIosWeb: 1,
                            backgroundColor: Colors.red,
                            textColor: Colors.white,
                            fontSize: 16.0);
                        // FlutterToast.show(context, state.error);
                      }
                      if (state is OrderPlacedFound) {
                        print("muralii...");
                        Fluttertoast.showToast(
                            msg: state.message.toString(),
                            toastLength: Toast.LENGTH_SHORT,
                            gravity: ToastGravity.BOTTOM,
                            timeInSecForIosWeb: 1,
                            backgroundColor: Colors.red,
                            textColor: Colors.white,
                            fontSize: 16.0);

                        Navigator.of(context)
                            .popUntil((route) => route.isFirst);
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const MainHomeBottomBarScreen(),
                          ),
                          (route) => false,
                        );
                        print("Hello Boss");
                        // FlutterToast.show(context, state.error);
                      }
                      // TODO: implement listener
                    },
                    child: BlocBuilder<OrderPlacedCubit, OrderPlacedState>(
                      builder: (context, state) {
                        if (state is OrderPlacedLoading) {
                          print('loading state');
                          return MaterialButton(
                              elevation: 0,
                              onPressed: () {},
                              color: ApplicationColours.mainColor,
                              minWidth: double.infinity,
                              height: 43,
                              shape: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5),
                                borderSide: BorderSide.none,
                              ),
                              child: const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                    color: Colors.white, strokeWidth: 2),
                              ));
                        } else {
                          return MaterialButton(
                              onPressed: () {
                                print('object');
                                print(refId);
                                print(reason[selectedRadio.value]);

                                if (hideCancelButton == true) {
                                  Fluttertoast.showToast(
                                      msg: "Order cancellation time out! ",
                                      toastLength: Toast.LENGTH_SHORT,
                                      gravity: ToastGravity.BOTTOM,
                                      timeInSecForIosWeb: 1,
                                      backgroundColor: Colors.black,
                                      textColor: Colors.white,
                                      fontSize: 12.0);
                                } else {
                                  print("cancell reason submitted");
                                  final bloc =
                                      BlocProvider.of<OrderPlacedCubit>(
                                          context);
                                  bloc.cancelOrder(
                                      refId: refId.toString(),
                                      reason: reason[selectedRadio.value]
                                          .toString());
                                }
                              },
                              color: ApplicationColours.mainColor,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6)),
                              minWidth: double.infinity,
                              height: 45,
                              child: const Text(
                                'SUBMIT',
                                style: TextStyle(
                                  color: ApplicationColours.whiteColor,
                                  fontSize: 16,
                                  fontFamily: ApplicationFont.manropeFontFamily,
                                  fontWeight: FontWeight.w600,
                                ),
                              ));
                        }
                      },
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
