import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/order_details/logic/order_detail/OrderDetails_cubit.dart';
import 'package:willcartfood/main_home/track_order/screen/driver_tracking_screen.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/back_button_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';
import 'package:url_launcher/url_launcher.dart' as UrlLauncher;

class FoodTrackingScreen extends StatelessWidget {
  final String refId;
  const FoodTrackingScreen({super.key, required this.refId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrderDetailsCubit(refId: refId),
      child: BlocBuilder<OrderDetailsCubit, OrderDetailsState>(
        builder: (context, state) {
          print(state);
          if (state is OrderDetailsLoadedState) {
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
                leading: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: BackBtn.backButton(context),
                ),
                elevation: 0,
                titleSpacing: 6,
                title: Text(
                  'Tracking',
                  style: TextStyle(
                    color: ApplicationColours.headingColor,
                    fontSize: 15,
                    fontFamily: ApplicationFont.manropeFontFamily,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              body: RefreshIndicator(
                onRefresh: () async {},
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 15),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                                8.0), // Same as Card's shape
                            color: Colors.white,
                            boxShadow: const [
                              BoxShadow(
                                color: ApplicationColours.shadowColor,
                                blurRadius: 4,
                                offset: Offset(0, 0),
                                spreadRadius: 0,
                              )
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 15),
                            child: Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    RichText(
                                        text: TextSpan(children: [
                                      TextSpan(
                                          text: "ORDER ID: ",
                                          style: TextStyle(
                                              fontFamily: "manrope",
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                              color: ApplicationColours
                                                  .headingColor)),
                                      TextSpan(
                                        text:
                                            '#${state.aboutRestaurantModel.refId}',
                                        style: TextStyle(
                                            fontFamily: "manrope",
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: ApplicationColours
                                                .headingColor),
                                      )
                                    ])),
                                    5.ph,
                                    Text(
                                      '${state.aboutRestaurantModel.createdAt}',
                                      style: const TextStyle(
                                          fontFamily: "manrope",
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xFFA8A8A8)),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                                8.0), // Same as Card's shape
                            color: Colors.white,
                            boxShadow: const [
                              BoxShadow(
                                color: ApplicationColours.shadowColor,
                                blurRadius: 4,
                                offset: Offset(0, 0),
                                spreadRadius: 0,
                              )
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: state
                                  .aboutRestaurantModel.orderStatusLog.length,
                              itemBuilder: (context, index) => SizedBox(
                                height: 68,
                                child: ListTile(
                                  dense: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                      vertical: 0.0, horizontal: 15),
                                  visualDensity:
                                      const VisualDensity(vertical: 0),
                                  title: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                          width: double.infinity,
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                  width: 75,
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            left: 5),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          '${state.aboutRestaurantModel.orderStatusLog[index].date}',
                                                          style:
                                                              const TextStyle(
                                                                  fontFamily:
                                                                      "manrope",
                                                                  fontSize: 12,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  color: Colors
                                                                      .black),
                                                        ),
                                                        Text(
                                                          state
                                                              .aboutRestaurantModel
                                                              .orderStatusLog[
                                                                  index]
                                                              .time,
                                                          style:
                                                              const TextStyle(
                                                                  fontFamily:
                                                                      "manrope",
                                                                  fontSize: 10,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                  color: Colors
                                                                      .black),
                                                        ),
                                                      ],
                                                    ),
                                                  )),
                                              Column(
                                                children: [
                                                  Container(
                                                    width: 50,
                                                    alignment: Alignment.center,
                                                    child: state
                                                                .aboutRestaurantModel
                                                                .orderStatusLog[
                                                                    index]
                                                                .actionActivated ==
                                                            "no"
                                                        ? const SizedBox
                                                            .shrink()
                                                        : Container(
                                                            width: 12,
                                                            height: 12,
                                                            decoration: BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            24),
                                                                color: state.aboutRestaurantModel.orderStatusLog[index].displayLable ==
                                                                            'Order cancelled' ||
                                                                        state.aboutRestaurantModel.orderStatusLog[index].displayLable ==
                                                                            'Order rejected'
                                                                    ? Colors.red
                                                                    : ApplicationColours
                                                                        .darkGreenColour
                                                                // border: Border.all(
                                                                //     width: 5,
                                                                //     color: Colors.blue,
                                                                //     style: BorderStyle.solid)
                                                                ),
                                                          ),
                                                  ),
                                                  index ==
                                                          state
                                                                  .aboutRestaurantModel
                                                                  .orderStatusLog
                                                                  .length -
                                                              1
                                                      ? const SizedBox.shrink()
                                                      : Container(
                                                          color: state
                                                                      .aboutRestaurantModel
                                                                      .orderStatusLog[
                                                                          index]
                                                                      .actionActivated ==
                                                                  "no"
                                                              ? Colors
                                                                  .grey.shade200
                                                              : state.aboutRestaurantModel.orderStatusLog[index].displayLable ==
                                                                          'Order cancelled' ||
                                                                      state.aboutRestaurantModel.orderStatusLog[index].displayLable ==
                                                                          'Order rejected'
                                                                  ? Colors.red
                                                                  : ApplicationColours
                                                                      .darkGreenColour,
                                                          width: 2.5,
                                                          height: state
                                                                      .aboutRestaurantModel
                                                                      .orderStatusLog[
                                                                          index]
                                                                      .actionActivated ==
                                                                  "no"
                                                              ? 68
                                                              : 55 // if I remove the size it desappear
                                                          ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  SizedBox(
                                                    width: 180,
                                                    child: Text(
                                                      state
                                                          .aboutRestaurantModel
                                                          .orderStatusLog[index]
                                                          .displayLable,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      maxLines: 2,
                                                      style: TextStyle(
                                                          fontFamily: "manrope",
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: state
                                                                          .aboutRestaurantModel
                                                                          .orderStatusLog[
                                                                              index]
                                                                          .displayLable ==
                                                                      'Order cancelled' ||
                                                                  state
                                                                          .aboutRestaurantModel
                                                                          .orderStatusLog[
                                                                              index]
                                                                          .displayLable ==
                                                                      'Order rejected'
                                                              ? Colors.red
                                                              : ApplicationColours
                                                                  .blackColor),
                                                    ),
                                                  ),
                                                  Text(
                                                    state
                                                        .aboutRestaurantModel
                                                        .orderStatusLog[index]
                                                        .time,
                                                    style: const TextStyle(
                                                        fontFamily: "manrope",
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: Colors.black),
                                                  ),
                                                  state
                                                                  .aboutRestaurantModel
                                                                  .orderStatusLog[
                                                                      index]
                                                                  .displayLable ==
                                                              "Out for delivery" ||
                                                          state
                                                                  .aboutRestaurantModel
                                                                  .orderStatusLog[
                                                                      index]
                                                                  .displayLable ==
                                                              "Assigned to Delivery Person"
                                                      ? state.aboutRestaurantModel
                                                                  .deliveryPersonName ==
                                                              ''
                                                          ? const SizedBox
                                                              .shrink()
                                                          : Row(
                                                              children: [
                                                                CircleAvatar(
                                                                  radius: 17,
                                                                  backgroundImage:
                                                                      NetworkImage(state
                                                                          .aboutRestaurantModel
                                                                          .deliveryPersonPic),
                                                                ),
                                                                3.pw,
                                                                Text(
                                                                  state
                                                                      .aboutRestaurantModel
                                                                      .deliveryPersonName,
                                                                  style: const TextStyle(
                                                                      fontFamily:
                                                                          "manrope",
                                                                      fontSize:
                                                                          10,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w400,
                                                                      color: Colors
                                                                          .black),
                                                                ),
                                                                6.pw,
                                                                InkWell(
                                                                    onTap: () {
                                                                      UrlLauncher
                                                                          .launch(
                                                                              'tel:+${state.aboutRestaurantModel.deliveryPersonContactNumber.toString()}');
                                                                    },
                                                                    child: const CircleAvatar(
                                                                        radius: 15,
                                                                        backgroundColor: ApplicationColours.blackColor,
                                                                        child: Icon(
                                                                          Icons
                                                                              .call,
                                                                          color:
                                                                              ApplicationColours.whiteColor,
                                                                          size:
                                                                              12,
                                                                        ))),
                                                              ],
                                                            )
                                                      : const SizedBox.shrink()
                                                ],
                                              )
                                            ],
                                          )),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      //Spacer(),
                      state.aboutRestaurantModel.deliveryPersonContactNumber ==
                              ""
                          ? const SizedBox.shrink()
                          : Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 10),
                              child: MaterialButton(
                                onPressed: () {
                                  print('confirm button tapped');

                                  UrlLauncher.launch(
                                      'tel:${state.aboutRestaurantModel.deliveryPersonContactNumber.toString()}');
                                },
                                color: ApplicationColours.mainColor,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)),
                                minWidth: double.infinity,
                                height: 45,
                                child: const Text(
                                  'CALL DELIVERY BOY',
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
                            ),
                      state.aboutRestaurantModel.serviceStatus !=
                              "Out For Delivery"
                          ? const SizedBox.shrink()
                          : Padding(
                              padding: const EdgeInsets.only(
                                  left: 15, right: 15, bottom: 15),
                              child: MaterialButton(
                                onPressed: () {
                                  print('view map button tapped');
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              DriverTrackingScreen(
                                                refID: state
                                                    .aboutRestaurantModel.refId,
                                              )));
                                },
                                color: ApplicationColours.whiteColor,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                    side: BorderSide(
                                        width: 1,
                                        color: ApplicationColours.mainColor),
                                    borderRadius: BorderRadius.circular(10)),
                                minWidth: double.infinity,
                                height: 45,
                                child: Text(
                                  'VIEW MAP',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: ApplicationColours.mainColor,
                                    fontSize: 12,
                                    fontFamily:
                                        ApplicationFont.manropeFontFamily,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            )
                    ],
                  ),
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
                  for (int i = 0; i < 5; i++)
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 50,
                            width: double.infinity,
                            child: buildSimmer1(
                              height: 50,
                              width: double.infinity,
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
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
