import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/main_home/order_details/logic/order_detail/OrderDetails_cubit.dart';
import 'package:willcartfood/main_home/track_order/screen/food_tracking_screen.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/back_button_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/dotted_line_widget.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';
import 'package:url_launcher/url_launcher.dart' as UrlLauncher;

import '../../../widgets/service_booking_details_widget.dart';

class PastOrderViewScreen extends StatefulWidget {
  final String arguments;
  const PastOrderViewScreen({super.key, required this.arguments});

  @override
  State<PastOrderViewScreen> createState() => _PastOrderViewScreenState();
}

class _PastOrderViewScreenState extends State<PastOrderViewScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrderDetailsCubit(refId: widget.arguments),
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
                  backgroundColor: ApplicationColours.backColor,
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
                        state.aboutRestaurantModel.selfPickAccepted == "no"
                            ? 'ORDER # ${state.aboutRestaurantModel.refId}'
                            : 'ORDER # ${state.aboutRestaurantModel.refId}(Selfpick)',
                        style: const TextStyle(
                          color: ApplicationColours.darkColor,
                          fontSize: 15,
                          fontFamily: ApplicationFont.manropeFontFamily,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        ' ${state.aboutRestaurantModel.serviceStatus}',
                        style: const TextStyle(
                          color: ApplicationColours.darkColor,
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
                            padding: const EdgeInsets.symmetric(horizontal: 25),
                            child: Column(
                              children: [
                                // Row(
                                //   crossAxisAlignment: CrossAxisAlignment.start,
                                //   children: [
                                //     Column(
                                //       crossAxisAlignment:
                                //           CrossAxisAlignment.start,
                                //       mainAxisAlignment:
                                //           MainAxisAlignment.start,
                                //       children: [
                                //         Transform.translate(
                                //           offset: Offset(-2, 0),
                                //           child: Image.asset(
                                //               'assets/images/order_pin.png',
                                //               height: 16,
                                //               width: 16),
                                //         ),
                                //         Padding(
                                //           padding:
                                //               const EdgeInsets.only(left: 5),
                                //           child: Container(
                                //             height: 72,
                                //             //height: double.infinity,
                                //             width: 2,
                                //             color: Colors.grey.shade200,
                                //           ),
                                //         ),
                                //         // Container(height: double.infinity ,width: 1.5,color: Colors.grey.,)
                                //       ],
                                //     ),
                                //     3.pw,
                                //     if (state.aboutRestaurantModel
                                //             .restaurantDetails !=
                                //         null)
                                //       Expanded(
                                //         // width: 200,
                                //         child: Column(
                                //           crossAxisAlignment:
                                //               CrossAxisAlignment.start,
                                //           children: [
                                //             Text(
                                //               '${state.aboutRestaurantModel.restaurantDetails!.restaurantName}',
                                //               style: const TextStyle(
                                //                 color: ApplicationColours
                                //                     .darkColor,
                                //                 fontSize: 14,
                                //                 fontFamily: ApplicationFont
                                //                     .manropeFontFamily,
                                //                 fontWeight: FontWeight.w600,
                                //               ),
                                //             ),
                                //             3.ph,
                                //             Text(
                                //               state
                                //                   .aboutRestaurantModel
                                //                   .restaurantDetails!
                                //                   .displayAddress
                                //                   .toString()
                                //                   .trimLeft(),
                                //               maxLines: 3,
                                //               style: const TextStyle(
                                //                 color: Colors.black,
                                //                 overflow: TextOverflow.ellipsis,
                                //                 fontSize: 13,
                                //                 height: 1.4,
                                //                 fontFamily: ApplicationFont
                                //                     .manropeFontFamily,
                                //                 fontWeight: FontWeight.w400,
                                //               ),
                                //             ),
                                //           ],
                                //         ),
                                //       ),
                                //     if (state.aboutRestaurantModel
                                //             .restaurantDetails ==
                                //         null)
                                //       const Text(
                                //         "Restaurant not exist",
                                //         style: TextStyle(
                                //           color: Color(0xFF3A3A3A),
                                //           overflow: TextOverflow.ellipsis,
                                //           fontSize: 12,
                                //           fontFamily:
                                //               ApplicationFont.manropeFontFamily,
                                //           fontWeight: FontWeight.w400,
                                //         ),
                                //       ),

                                //   ],
                                // ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SvgPicture.asset(
                                      SVGAssetsImages.pinIcon,
                                      height: 20,
                                      width: 20,
                                      colorFilter: const ColorFilter.mode(
                                          Colors.red, BlendMode.srcIn),
                                    ),
                                    3.pw,
                                    Expanded(
                                      // width: 200,
                                      child: Text(
                                        state.aboutRestaurantModel
                                            .customerAddress
                                            .toString()
                                            .trimLeft(),
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 13,
                                          height: 1.4,
                                          fontFamily:
                                              ApplicationFont.manropeFontFamily,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    )
                                  ],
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
                                        color: ApplicationColours.headingColor),
                                  )),
                            ),
                          )
                        : const SizedBox.shrink(),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: Container(
                        alignment: Alignment.center,
                        child: ListTile(
                          leading: Image.asset(
                            state.aboutRestaurantModel.serviceStatus ==
                                    "Pending"
                                ? 'assets/food_restaurant/Pending_orderView.png'
                                : state.aboutRestaurantModel.serviceStatus ==
                                            "Waiting For Pickup" ||
                                        state.aboutRestaurantModel
                                                .serviceStatus ==
                                            "Waiting For Delivery Person" ||
                                        state.aboutRestaurantModel
                                                .serviceStatus ==
                                            "Accepted"
                                    ? 'assets/food_restaurant/Waiting_Deliver_ Person_orderview.png'
                                    : state.aboutRestaurantModel
                                                .serviceStatus ==
                                            "Ready To Pickup"
                                        ? 'assets/food_restaurant/OrderReady_orderview.png'
                                        : state.aboutRestaurantModel
                                                    .serviceStatus ==
                                                "Pickedup"
                                            ? 'assets/food_restaurant/Out_For_Delivery_orderview.png'
                                            : state.aboutRestaurantModel
                                                        .serviceStatus ==
                                                    "Completed"
                                                ? 'assets/food_restaurant/Completed_orderview.png'
                                                : state.aboutRestaurantModel
                                                            .serviceStatus ==
                                                        "Cancelled"
                                                    ? "assets/food_restaurant/canecelledsmall.png"
                                                    : "assets/food_restaurant/unsuccessful.png",
                            height: 30,
                            width: 30,
                          ),
                          minLeadingWidth: 10,
                          title: state.aboutRestaurantModel.serviceStatus !=
                                  "Completed"
                              ? Text(
                                  state.aboutRestaurantModel.serviceStatus,
                                  style: TextStyle(
                                    color: state.aboutRestaurantModel
                                                .serviceStatus ==
                                            "Cancelled"
                                        ? Colors.red
                                        : state.aboutRestaurantModel
                                                    .serviceStatus ==
                                                'Rejected'
                                            ? Color(0xffFF6600)
                                            : ApplicationColours.darkColor,
                                    fontSize: 14,
                                    fontFamily:
                                        ApplicationFont.manropeFontFamily,
                                    fontWeight: FontWeight.w600,
                                  ),
                                )
                              : Text(
                                  "Order Delivered on ${state.aboutRestaurantModel.serviceDate} by ${state.aboutRestaurantModel.deliveryPersonName} ",
                                  style: const TextStyle(
                                    color: ApplicationColours.darkColor,
                                    fontSize: 13,
                                    fontFamily:
                                        ApplicationFont.manropeFontFamily,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                          subtitle: state.aboutRestaurantModel.serviceStatus !=
                                  "Completed"
                              ? Text(
                                  '${state.aboutRestaurantModel.serviceDate}',
                                  style: TextStyle(
                                    color: state.aboutRestaurantModel
                                                .serviceStatus ==
                                            "Cancelled"
                                        ? Colors.red
                                        : state.aboutRestaurantModel
                                                    .serviceStatus ==
                                                'Rejected'
                                            ? Color(0xffFF6600)
                                            : Color(0xFF3A3A3A),
                                    fontSize: 13,
                                    fontFamily:
                                        ApplicationFont.manropeFontFamily,
                                    fontWeight: FontWeight.w600,
                                  ),
                                )
                              : Container(),
                        ),
                      ),
                    ),
                    state.aboutRestaurantModel.restaurantRating == "0" ||
                            state.aboutRestaurantModel.restaurantRating == "" &&
                                state.aboutRestaurantModel.restaurantFeedBack ==
                                    ""
                        ? const SizedBox.shrink()
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: 40,
                                width: double.infinity,
                                color: const Color(0xffE9E9E9),
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 25),
                                  child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        "RATINGS",
                                        style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            fontFamily: "manrope"),
                                      )),
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        state.aboutRestaurantModel
                                                        .restaurantRating ==
                                                    "" ||
                                                state.aboutRestaurantModel
                                                            .restaurantRating ==
                                                        "0" &&
                                                    state.aboutRestaurantModel
                                                            .restaurantFeedBack ==
                                                        ""
                                            ? const SizedBox.shrink()
                                            : const Padding(
                                                padding: EdgeInsets.only(
                                                    left: 15,
                                                    right: 15,
                                                    top: 8,
                                                    bottom: 5),
                                                child: Text(
                                                  "Your Rating for Food",
                                                  style: TextStyle(
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily: "manrope"),
                                                ),
                                              ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 15, right: 15, bottom: 8),
                                          child: Row(
                                            children: [
                                              state.aboutRestaurantModel
                                                              .restaurantRating ==
                                                          "" ||
                                                      state.aboutRestaurantModel
                                                              .restaurantRating ==
                                                          "0"
                                                  ? const SizedBox.shrink()
                                                  : const Icon(
                                                      Icons.star,
                                                      size: 20,
                                                      color: Color(0xffFF961E),
                                                    ),
                                              3.pw,
                                              state.aboutRestaurantModel
                                                              .restaurantRating ==
                                                          "" ||
                                                      state.aboutRestaurantModel
                                                              .restaurantRating ==
                                                          "0"
                                                  ? const SizedBox.shrink()
                                                  : Text(
                                                      state.aboutRestaurantModel
                                                          .restaurantRating,
                                                      style: const TextStyle(
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontFamily:
                                                              "manrope"),
                                                    ),
                                              5.pw,
                                              state.aboutRestaurantModel
                                                              .restaurantRating ==
                                                          "" ||
                                                      state.aboutRestaurantModel
                                                              .restaurantFeedBack ==
                                                          "" ||
                                                      state.aboutRestaurantModel
                                                              .restaurantRating ==
                                                          "0"
                                                  ? const SizedBox.shrink()
                                                  : Container(
                                                      color: Colors.black,
                                                      height: 15,
                                                      width: 1.5,
                                                    ),
                                              5.pw,
                                              state.aboutRestaurantModel
                                                          .restaurantFeedBack ==
                                                      ""
                                                  ? const SizedBox.shrink()
                                                  : Expanded(
                                                      child: Text(
                                                        state
                                                            .aboutRestaurantModel
                                                            .restaurantFeedBack,
                                                        style: const TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontFamily:
                                                                "manrope"),
                                                      ),
                                                    ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        state.aboutRestaurantModel
                                                        .deliveryPersonRating ==
                                                    "" ||
                                                state.aboutRestaurantModel
                                                            .deliveryPersonRating ==
                                                        "0" &&
                                                    state.aboutRestaurantModel
                                                            .deliveryPersonFeedback ==
                                                        ""
                                            ? const SizedBox.shrink()
                                            : const Padding(
                                                padding: EdgeInsets.only(
                                                    left: 15,
                                                    right: 15,
                                                    top: 8,
                                                    bottom: 5),
                                                child: Text(
                                                  "Your Rating for Delivery Boy",
                                                  style: TextStyle(
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily: "manrope"),
                                                ),
                                              ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 15, right: 15, bottom: 8),
                                          child: Row(
                                            children: [
                                              state.aboutRestaurantModel
                                                              .deliveryPersonRating ==
                                                          "" ||
                                                      state.aboutRestaurantModel
                                                              .deliveryPersonRating ==
                                                          "0"
                                                  ? const SizedBox.shrink()
                                                  : const Icon(
                                                      Icons.star,
                                                      size: 20,
                                                      color: Color(0xffFF961E),
                                                    ),
                                              3.pw,
                                              state.aboutRestaurantModel
                                                              .deliveryPersonRating ==
                                                          "" ||
                                                      state.aboutRestaurantModel
                                                              .deliveryPersonRating ==
                                                          "0"
                                                  ? const SizedBox.shrink()
                                                  : Text(
                                                      state.aboutRestaurantModel
                                                          .deliveryPersonRating,
                                                      style: const TextStyle(
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontFamily:
                                                              "manrope"),
                                                    ),
                                              5.pw,
                                              state.aboutRestaurantModel
                                                              .deliveryPersonRating ==
                                                          "" ||
                                                      state.aboutRestaurantModel
                                                              .deliveryPersonFeedback ==
                                                          "" ||
                                                      state.aboutRestaurantModel
                                                              .deliveryPersonRating ==
                                                          "0"
                                                  ? const SizedBox.shrink()
                                                  : Container(
                                                      color: Colors.black,
                                                      height: 15,
                                                      width: 1.5,
                                                    ),
                                              5.pw,
                                              state.aboutRestaurantModel
                                                          .deliveryPersonFeedback ==
                                                      ""
                                                  ? const SizedBox.shrink()
                                                  : Expanded(
                                                      child: Text(
                                                        state
                                                            .aboutRestaurantModel
                                                            .deliveryPersonFeedback,
                                                        style: const TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontFamily:
                                                                "manrope"),
                                                      ),
                                                    ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ),

                              // dlivery person rating
                            ],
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
                        : (state.aboutRestaurantModel.restaurantDetails != null)
                            ? Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${state.aboutRestaurantModel.restaurantDetails!.restaurantName}',
                                          style: TextStyle(
                                            color:
                                                ApplicationColours.headingColor,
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
                                              color:
                                                  ApplicationColours.mainColor,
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
                                            Image.asset(
                                              'assets/home_page/Group 1428 (2).png',
                                              width: 25,
                                              height: 25,
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              )
                            : SizedBox.shrink(),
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
                              'BILL  DETAILS',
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
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        SizedBox(
                                          width:
                                              MediaQuery.sizeOf(context).width *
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
                                                  fontWeight: FontWeight.w500),
                                            ),
                                          ),
                                    state.aboutRestaurantModel.cartItems[i]
                                                .restaurantFoodItemAddonsNames ==
                                            ""
                                        ? const SizedBox.shrink()
                                        : Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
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
                              if (state.aboutRestaurantModel.membershipPlanId !=
                                      '' &&
                                  state.aboutRestaurantModel.membershipPlanId !=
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
                              if (double.parse(state.aboutRestaurantModel
                                      .appliedDeliveryCharge
                                      .toString()
                                      .replaceAll(',', '')) >
                                  0)
                                5.ph,
                              if (double.parse(state.aboutRestaurantModel
                                      .appliedDeliveryCharge
                                      .toString()
                                      .replaceAll(',', '')) >
                                  0)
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
                                                  fontWeight: FontWeight.w500)),
                                          Text(
                                              "₹${tax.appliedSpecialChargeAmount ?? "0"}",
                                              style: const TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500)),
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
                              if (state.aboutRestaurantModel
                                          .appliedGstTaxAmount !=
                                      '0' &&
                                  state.aboutRestaurantModel
                                          .appliedGstTaxAmount !=
                                      '0.00')
                                Padding(
                                  padding: const EdgeInsets.only(top: 5.0),
                                  child: Row(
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
                                ),
                              if (state.aboutRestaurantModel
                                          .appliedSgstTaxAmount !=
                                      '0' &&
                                  state.aboutRestaurantModel
                                          .appliedSgstTaxAmount !=
                                      '0.00')
                                Padding(
                                  padding: const EdgeInsets.only(top: 5.0),
                                  child: Row(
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
                                ),
                              if (state.aboutRestaurantModel
                                          .appliedOtherTaxAmount !=
                                      '0' &&
                                  state.aboutRestaurantModel
                                          .appliedOtherTaxAmount !=
                                      '0.00')
                                Padding(
                                  padding: const EdgeInsets.only(top: 5.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'Others',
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
                                              color:
                                                  ApplicationColours.mainColor),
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
                                                          color: Color.fromARGB(
                                                              255, 0, 0, 0),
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
                                            : 'Balance Paid',
                                        style: const TextStyle(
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
                                  const Text(
                                    'Total',
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  Text(
                                    ' ₹ ${state.aboutRestaurantModel.grandTotal}',
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: ApplicationColours.mainColor),
                                  ),
                                ],
                              ),
                              5.ph,
                              Row(
                                children: [
                                  Text(
                                    'Payment Mode: ${state.aboutRestaurantModel.paymentMode}',
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                  Text(
                                    ',  ${state.aboutRestaurantModel.paymentStatus}',
                                    style: TextStyle(
                                        fontSize: 13,
                                        color: state.aboutRestaurantModel
                                                    .paymentStatus ==
                                                'Paid'
                                            ? Colors.green
                                            : Colors.red),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    state.aboutRestaurantModel.selfPickAccepted == "no" &&
                            state.aboutRestaurantModel.serviceStatus !=
                                "Completed"
                        ? Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 10),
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
                                  fontFamily: ApplicationFont.manropeFontFamily,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          )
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
    );
  }
}
