import 'dart:isolate';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/pick_drop_home/pick_and_drop_enter_details/screens/pick_up_waiting_for_driver_screen.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

import '../../../../pick_drop_home/pick_and_drop_enter_details/wedgets/dotted_line.dart';
import '../../../../ride_module/ride_confirm/cubit/ride_confirm_cubit.dart';
import '../../../../ride_module/ride_confirm/screens/ride_chat_screen.dart';
import '../../../../ride_module/ride_wait/screens/ride_wait_screen.dart';
import '../../../../widgets/dotted_line_widget.dart' as dot;
import '../../../../widgets/service_booking_details_widget.dart';
import '../../../food_module/common_food/Widgets/network_image.dart';
import '../../../order_details/logic/download_invoice/cubit/download_invoice_cubit.dart';
import 'logic/cubit/my_rides_pick_and_drop_cubit.dart';

class PickUpRideDetailsScreen extends StatefulWidget {
  final String rideId;
  final String type;
  final String status;

  const PickUpRideDetailsScreen(
      {super.key,
      required this.rideId,
      required this.type,
      required this.status});

  @override
  State<PickUpRideDetailsScreen> createState() =>
      _PickUpRideDetailsScreenState();
}

class _PickUpRideDetailsScreenState extends State<PickUpRideDetailsScreen> {
  final ReceivePort _receivePort = ReceivePort();

  static downloadingCallback(id, status, progress) {
    ///Looking up for a send port
    SendPort sendPort = IsolateNameServer.lookupPortByName("downloading")!;

    ///sending the data
    sendPort.send([id, status, progress]);
  }

  @override
  void initState() {
    ///register a send port for the other isolates
    IsolateNameServer.registerPortWithName(
      _receivePort.sendPort,
      "downloading",
    );

    WidgetsFlutterBinding.ensureInitialized();
    FlutterDownloader.registerCallback(downloadingCallback);

    context.read<MyRidesPickAndDropCubit>().fetchpickDropRideDetailsData(
        rideId: widget.rideId,
        enableLoading: true,
        type: widget.type,
        status: widget.status);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ApplicationColours.whiteColor,
      appBar: AppBar(
        backgroundColor: ApplicationColours.whiteColor,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          child: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xffECECEC),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(
                Icons.chevron_left,
                color: ApplicationColours.blackColor, // Removed 'const'
              ),
            ),
          ),
        ),
        titleSpacing: 0,
        title: CommonProximaNovaTextWidget(
          // Removed 'const'
          text: 'Trip Details',
          color: ApplicationColours.blackColor,
          fontSize: 18,
          fontWeight: FontWeight.w800,
        ),
        actions: [
          BlocBuilder<MyRidesPickAndDropCubit, MyRidesPickAndDropState>(
            builder: (context, rideState) {
              if (rideState.errorDetails != null) {
                return const SizedBox.shrink();
              } else if (rideState.detailsLoading) {
                return const SizedBox.shrink();
              } else {
                return rideState.rideDetailsResponseModel!.rideDetailsDataModel
                                .status !=
                            'Completed' &&
                        rideState.rideDetailsResponseModel!.rideDetailsDataModel
                                .status !=
                            'Cancelled'
                    ? InkWell(
                        onTap: () async {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RideChatScreen(
                                  rideId: rideState.rideDetailsResponseModel!
                                      .rideDetailsDataModel.bookingId,
                                  loggedInUserId: rideState
                                      .rideDetailsResponseModel!
                                      .rideDetailsDataModel
                                      .userId,
                                  toUserId: rideState.rideDetailsResponseModel!
                                      .rideDetailsDataModel.driverId,
                                  type: widget.type,
                                ),
                              ));
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10.0, vertical: 10),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(10)),
                            child: const CommonProximaNovaTextWidget(
                              text: 'Chat',
                            ),
                          ),
                        ),
                      )
                    : const SizedBox.shrink();
              }
            },
          ),
        ],
      ),
      body: BlocBuilder<MyRidesPickAndDropCubit, MyRidesPickAndDropState>(
        builder: (context, myRidesPickAndDropState) {
          if (myRidesPickAndDropState.errorDetails != null) {
            return CommonProximaNovaTextWidget(
                text: myRidesPickAndDropState.errorDetails!);
          } else if (myRidesPickAndDropState.detailsLoading) {
            return const ThemeSpinner();
          } else {
            if (myRidesPickAndDropState.rideDetailsResponseModel != null) {
              final myOrders = myRidesPickAndDropState
                  .rideDetailsResponseModel!.rideDetailsDataModel;
              return RefreshIndicator(
                onRefresh: () async {
                  context
                      .read<MyRidesPickAndDropCubit>()
                      .fetchpickDropRideDetailsData(
                          rideId: widget.rideId,
                          enableLoading: true,
                          type: widget.type,
                          status: widget.status);
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: MediaQuery.of(context).size.height,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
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
                              borderRadius: BorderRadius.circular(5)),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CommonProximaNovaTextWidget(
                                  text: myOrders.createdAt,
                                  color: ApplicationColours.blackColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          SvgPicture.asset(
                                              'assets/pick_and_drop/svg_data/pickL.svg',
                                              height: 20,
                                              width: 20),
                                          Column(
                                            children: [
                                              ...myOrders.destinationLatLngAr
                                                  .asMap()
                                                  .entries
                                                  .take(myOrders
                                                      .destinationLatLngAr
                                                      .length) // Take all but the last item
                                                  .map((entry) {
                                                return Column(
                                                  children: [
                                                    SizedBox(
                                                      height: 25,
                                                      width: 1,
                                                      child: CustomPaint(
                                                        size: const Size(
                                                            1, double.infinity),
                                                        painter:
                                                            DashedLineVerticalPainter(),
                                                      ),
                                                    ),
                                                    entry.key ==
                                                            myOrders.destinationLatLngAr
                                                                    .length -
                                                                1
                                                        ? SvgPicture.asset(
                                                            'assets/pick_and_drop/svg_data/dropL.svg',
                                                            height: 20,
                                                            width: 20)
                                                        : Container(
                                                            decoration:
                                                                const BoxDecoration(
                                                                    color: Colors
                                                                        .black),
                                                            child: Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      vertical:
                                                                          3.0,
                                                                      horizontal:
                                                                          5.0),
                                                              child: Text(
                                                                (entry.key + 1)
                                                                    .toString(),
                                                                style: const TextStyle(
                                                                    fontFamily:
                                                                        ApplicationFont
                                                                            .proximaNovaFontFamily,
                                                                    color: Colors
                                                                        .white,
                                                                    fontSize:
                                                                        10),
                                                              ),
                                                            ),
                                                          ),
                                                  ],
                                                );
                                              }),
                                              // Ensure to call toList() here
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      flex: 10,
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(left: 8.0),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.8,
                                                  child:
                                                      CommonProximaNovaTextWidget(
                                                    maxLines: 2,
                                                    textOverflow:
                                                        TextOverflow.ellipsis,
                                                    text: myOrders.fromLocation
                                                        .toString()
                                                        .trimLeft(),
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                    color: ApplicationColours
                                                        .blackColor,
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 5,
                                                ),
                                              ],
                                            ),
                                            const SizedBox(
                                              height: 10,
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.8,
                                                  child: ListView.builder(
                                                      itemCount: myOrders
                                                          .destinationLatLngAr
                                                          .length,
                                                      physics:
                                                          const NeverScrollableScrollPhysics(),
                                                      shrinkWrap: true,
                                                      itemBuilder:
                                                          (BuildContext context,
                                                              int index) {
                                                        return Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  bottom: 10),
                                                          child:
                                                              CommonProximaNovaTextWidget(
                                                            text: myOrders
                                                                .destinationLatLngAr[
                                                                    index]
                                                                .address
                                                                .toString()
                                                                .trimLeft(),
                                                            maxLines: 3,
                                                            textOverflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            color:
                                                                ApplicationColours
                                                                    .blackColor,
                                                          ),
                                                        );
                                                      }),
                                                ),
                                                const SizedBox(
                                                  height: 5,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                if (myOrders.status != 'Cancelled' &&
                                    myOrders.status != 'Completed')
                                  Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(3),
                                        color:
                                            ApplicationColours.servicesTheme),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: CommonProximaNovaTextWidget(
                                        text: "PIN : ${myOrders.pin}",
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: ApplicationColours.whiteColor,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          height: 40,
                          padding: const EdgeInsets.only(left: 10),
                          width: MediaQuery.sizeOf(context).width,
                          color: ApplicationColours.bgCard,
                          child: const Align(
                              alignment: Alignment.centerLeft,
                              child: CommonProximaNovaTextWidget(
                                text: 'DETAILS',
                                fontSize: 14,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w600,
                              )),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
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
                              borderRadius: BorderRadius.circular(5)),
                          child: Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: Column(
                              children: [
                                if (myOrders.scheduleType == 'yes')
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 5.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        CommonProximaNovaTextWidget(
                                          text: "Schedule Ride",
                                          fontSize: 15,
                                          color: ApplicationColours.greenColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ],
                                    ),
                                  ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const CommonProximaNovaTextWidget(
                                      text: 'Ride ID',
                                      fontSize: 12,
                                      color: ApplicationColours.blackColor,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    CommonProximaNovaTextWidget(
                                      text: myOrders.bookingId,
                                      fontSize: 12,
                                      color: ApplicationColours.blackColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 5,
                                  width: 0,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const CommonProximaNovaTextWidget(
                                      text: 'Service Type',
                                      fontSize: 12,
                                      color: ApplicationColours.blackColor,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    CommonProximaNovaTextWidget(
                                      text: myOrders.serviceType,
                                      fontSize: 12,
                                      color: ApplicationColours.blackColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ],
                                ),
                                if (widget.type == 'cab')
                                  const SizedBox(
                                    height: 5,
                                    width: 0,
                                  ),
                                if (widget.type == 'cab')
                                  Column(
                                    children: [
                                      BookingText(
                                        title: 'Booked For',
                                        value:
                                            '${myOrders.forWhom[0].toUpperCase()}${myOrders.forWhom.substring(1)}',
                                      ),
                                      if (myOrders.forWhom == 'someone')
                                        Padding(
                                            padding:
                                                const EdgeInsets.only(top: 5.0),
                                            child: BookingText(
                                              title: 'Name',
                                              value: myOrders.someoneName,
                                            )),
                                      if (myOrders.forWhom == 'someone')
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 5.0),
                                          child: BookingText(
                                            title: 'Mobile Number',
                                            value: myOrders.someoneMobile,
                                          ),
                                        ),
                                    ],
                                  ),
                                const SizedBox(
                                  height: 5,
                                  width: 0,
                                ),
                                BookingText(
                                  title: 'Ride Created',
                                  value: myOrders.createdAt,
                                ),
                                if (myOrders.scheduleType == 'yes')
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        top: 5.0, bottom: 5.0),
                                    child: BookingText(
                                      title: 'Pickup Date & Time',
                                      value:
                                          '${myOrders.pickupDate} ${myOrders.pickupTime}',
                                    ),
                                  ),
                                if (myOrders.completedAt != '')
                                  const SizedBox(
                                    height: 5,
                                    width: 0,
                                  ),
                                if (myOrders.completedAt != '')
                                  BookingText(
                                    title: 'Ride Completed',
                                    value: myOrders.completedAt,
                                  ),
                                const SizedBox(
                                  height: 5,
                                  width: 0,
                                ),
                                BookingText(
                                  title: 'Vehicle Name',
                                  value: myOrders.vehicleName,
                                ),
                                const SizedBox(
                                  height: 5,
                                  width: 0,
                                ),
                                if (widget.type == 'pickup_and_drop')
                                  myOrders.goodsType != ''
                                      ? BookingText(
                                          title: 'Goods Type',
                                          value: myOrders.goodsType,
                                        )
                                      : const SizedBox(
                                          height: 0,
                                          width: 0,
                                        ),
                                const SizedBox(
                                  height: 5,
                                  width: 0,
                                ),
                                BookingText(
                                  title: 'Payment Mode',
                                  value: myOrders.paymentMode,
                                )
                              ],
                            ),
                          ),
                        ),
                        if (myOrders.status == 'Completed' &&
                            myOrders.customerRatingObj != null &&
                            double.parse(myOrders.customerRatingObj!.rating
                                    .toString()) >
                                0)
                          Column(
                            children: [
                              Container(
                                height: 40,
                                padding: const EdgeInsets.only(left: 10),
                                width: MediaQuery.sizeOf(context).width,
                                color: ApplicationColours.bgCard,
                                child: const Align(
                                    alignment: Alignment.centerLeft,
                                    child: CommonProximaNovaTextWidget(
                                      text: 'RATING',
                                      fontSize: 14,
                                      color: ApplicationColours.blackColor,
                                      fontWeight: FontWeight.w600,
                                    )),
                              ),
                              const SizedBox(height: 10),
                              if (myOrders.isRating == true)
                                Row(
                                  children: [
                                    const SizedBox(width: 5),
                                    CircleAvatar(
                                      radius: 25,
                                      backgroundColor:
                                          ApplicationColours.bgCard,
                                      child: Center(
                                          child: ClipRRect(
                                        borderRadius: BorderRadius.circular(50),
                                        child: NetworkImageWidget(
                                          image: myOrders.deliveryboyImage,
                                          fit: BoxFit.cover,
                                          height: 50,
                                          width: 50,
                                        ),
                                      )),
                                    ),
                                    const SizedBox(width: 5),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CommonProximaNovaTextWidget(
                                          text: myOrders.deliveryPersonName,
                                          color: ApplicationColours.blackColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            const Icon(
                                              Icons.star,
                                              color: Colors.amber,
                                              size: 12,
                                            ),
                                            CommonProximaNovaTextWidget(
                                              text: myOrders
                                                  .customerRatingObj!.rating,
                                              color:
                                                  ApplicationColours.blackColor,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            CommonProximaNovaTextWidget(
                                              text:
                                                  ' | ${myOrders.customerRatingObj!.review}',
                                              color:
                                                  ApplicationColours.blackColor,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              const SizedBox(
                                height: 10,
                                width: 0,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  if (myOrders.pickupImage != '')
                                    Column(
                                      children: [
                                        const CommonProximaNovaTextWidget(
                                          text: "Pickup Image",
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: NetworkImageWidget(
                                            image: myOrders.pickupImage,
                                            width: 100,
                                            height: 100,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ],
                                    ),
                                  if (myOrders.dropImage != '')
                                    Column(
                                      children: [
                                        const CommonProximaNovaTextWidget(
                                            text: "Drop Image",
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: NetworkImageWidget(
                                            image: myOrders.dropImage,
                                            width: 100,
                                            height: 100,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ],
                                    )
                                ],
                              ),
                            ],
                          ),
                        // if (myOrders.status != 'Cancelled')
                        Container(
                          height: 40,
                          padding: const EdgeInsets.only(left: 10),
                          width: MediaQuery.sizeOf(context).width,
                          color: ApplicationColours.bgCard,
                          child: const Align(
                              alignment: Alignment.centerLeft,
                              child: CommonProximaNovaTextWidget(
                                text: 'BILL DETAILS',
                                fontSize: 14,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w600,
                              )),
                        ),
                        // if (myOrders.status != 'Cancelled')
                        Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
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
                              borderRadius: BorderRadius.circular(5)),
                          child: Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const CommonProximaNovaTextWidget(
                                      text: 'Base Fare',
                                      fontSize: 12,
                                      color: ApplicationColours.blackColor,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    CommonProximaNovaTextWidget(
                                      text: '₹ ${myOrders.fareCharges}',
                                      fontSize: 12,
                                      color: ApplicationColours.blackColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ],
                                ),
                                if (myOrders.cancellationAmount != '' &&
                                    double.parse(myOrders.cancellationAmount
                                            .toString()) >
                                        0)
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const CommonProximaNovaTextWidget(
                                        text: 'Cancellation Amount',
                                        fontSize: 12,
                                        color: ApplicationColours.blackColor,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      CommonProximaNovaTextWidget(
                                        text:
                                            '₹ ${myOrders.cancellationAmount}',
                                        fontSize: 12,
                                        color: ApplicationColours.blackColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ],
                                  ),

                                // const Row(
                                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                //   children: [
                                //     CommonProximaNovaTextWidget(
                                //       text: 'Rate per km',
                                //       fontSize: 12,
                                //       color: ApplicationColours.blackColor,
                                //       fontWeight: FontWeight.w400,
                                //     ),
                                //     CommonProximaNovaTextWidget(
                                //       text: '₹1.7',
                                //       fontSize: 12,
                                //       color: ApplicationColours.blackColor,
                                //       fontWeight: FontWeight.w400,
                                //     ),
                                //   ],
                                // ),
                                // const Row(
                                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                //   children: [
                                //     CommonProximaNovaTextWidget(
                                //       text: 'Ride time charge per min',
                                //       fontSize: 12,
                                //       color: ApplicationColours.blackColor,
                                //       fontWeight: FontWeight.w400,
                                //     ),
                                //     CommonProximaNovaTextWidget(
                                //       text: '₹ 2.5',
                                //       fontSize: 12,
                                //       color: ApplicationColours.blackColor,
                                //       fontWeight: FontWeight.w400,
                                //     ),
                                //   ],
                                // ),

                                Padding(
                                  padding: const EdgeInsets.only(top: 5.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const CommonProximaNovaTextWidget(
                                        text: 'Taxes',
                                        fontSize: 12,
                                        color: ApplicationColours.blackColor,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      CommonProximaNovaTextWidget(
                                        text: '₹${myOrders.otherTax}',
                                        fontSize: 12,
                                        color: ApplicationColours.blackColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ],
                                  ),
                                ),
                                if (myOrders.waitingCharges != '' &&
                                    double.parse(myOrders.waitingCharges
                                            .toString()) >
                                        0)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const CommonProximaNovaTextWidget(
                                          text: 'Waiting Charges',
                                          fontSize: 12,
                                          color: ApplicationColours.blackColor,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        CommonProximaNovaTextWidget(
                                          text: '₹${myOrders.waitingCharges}',
                                          fontSize: 12,
                                          color: ApplicationColours.blackColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ],
                                    ),
                                  ),
                                if (myOrders.nightCharges != '0' &&
                                    myOrders.nightCharges != '')
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const CommonProximaNovaTextWidget(
                                          text: 'Night Charges',
                                          fontSize: 12,
                                          color: ApplicationColours.blackColor,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        CommonProximaNovaTextWidget(
                                          text: '₹${myOrders.nightCharges}',
                                          fontSize: 12,
                                          color: ApplicationColours.blackColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ],
                                    ),
                                  ),

                                if (myOrders.waiting_charges != "0.00")
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const CommonProximaNovaTextWidget(
                                          text: "Waiting Charges",
                                          fontSize: 12,
                                          color:
                                              ApplicationColours.redTextColor,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        CommonProximaNovaTextWidget(
                                          text:
                                              "₹ ${myOrders!.waiting_charges ?? '0'}",
                                          fontSize: 12,
                                          color:
                                              ApplicationColours.redTextColor,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ],
                                    ),
                                  ),

                                if (myOrders.tipAmount != '0')
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const CommonProximaNovaTextWidget(
                                          text: 'Delivery Tip',
                                          fontSize: 12,
                                          color: ApplicationColours.blackColor,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        CommonProximaNovaTextWidget(
                                          text: '+ ₹ ${myOrders.tipAmount}',
                                          fontSize: 12,
                                          color: ApplicationColours.blackColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ],
                                    ),
                                  ),

                                if (myOrders.isWalletChecked == 'yes')
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const CommonProximaNovaTextWidget(
                                          text: 'Used Wallet Amount',
                                          fontSize: 12,
                                          color: ApplicationColours.blackColor,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        CommonProximaNovaTextWidget(
                                          text: (myOrders.isWalletChecked ==
                                                  'yes')
                                              ? '- ₹ ${myOrders.walletPartPayment}'
                                              : '- ₹ ${myOrders.grandTotal}',
                                          fontSize: 12,
                                          color: ApplicationColours.blackColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ],
                                    ),
                                  ),
                                if (myOrders.isWalletPartPaymentUsed == 'yes' &&
                                    myOrders.status != 'Cancelled')
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        CommonProximaNovaTextWidget(
                                          text: myOrders.status == 'Completed'
                                              ? "COD Paid"
                                              : 'Balance to pay',
                                          fontSize: 12,
                                          color: myOrders.status == 'Completed'
                                              ? Colors.black
                                              : Colors.red,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        CommonProximaNovaTextWidget(
                                          text: myOrders.remainingBalance,
                                          fontSize: 12,
                                          color: myOrders.status == 'Completed'
                                              ? Colors.black
                                              : Colors.red,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ],
                                    ),
                                  ),
                                if (myOrders.isWalletPartPaymentUsed == 'no' &&
                                    myOrders.paymentMode == 'COD' &&
                                    myOrders.status != 'Cancelled')
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        CommonProximaNovaTextWidget(
                                          text: myOrders.status == 'Completed'
                                              ? "COD Paid"
                                              : 'Balance to pay',
                                          fontSize: 12,
                                          color: myOrders.status == 'Completed'
                                              ? Colors.black
                                              : Colors.red,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        CommonProximaNovaTextWidget(
                                          text: myOrders.remainingBalance,
                                          fontSize: 12,
                                          color: myOrders.status == 'Completed'
                                              ? Colors.black
                                              : Colors.red,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ],
                                    ),
                                  ),

                                const SizedBox(
                                  height: 10,
                                ),

                                CustomPaint(
                                  painter: dot.DottedLinePainter(),
                                  child: const SizedBox(
                                    width: double.infinity,
                                    height: 1,
                                  ),
                                ),
                                5.ph,
                                myOrders.couponCode != ''
                                    ? Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          CommonProximaNovaTextWidget(
                                            text: myOrders.couponCode,
                                            fontSize: 12,
                                            color:
                                                ApplicationColours.blackColor,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          CommonProximaNovaTextWidget(
                                            text:
                                                '- ₹ ${myOrders.couponCodeDiscount}',
                                            fontSize: 12,
                                            color:
                                                ApplicationColours.blackColor,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ],
                                      )
                                    : const SizedBox(
                                        height: 0,
                                        width: 0,
                                      ),
                                5.ph,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const CommonProximaNovaTextWidget(
                                      text: 'Total Bill',
                                      fontSize: 12,
                                      color: ApplicationColours.blackColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    CommonProximaNovaTextWidget(
                                      text: '₹ ${myOrders.grandTotal}',
                                      fontSize: 12,
                                      color: ApplicationColours.blackColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        if (myOrders.status != 'Cancelled')
                          myOrders.status == 'Completed'
                              ? const SizedBox(height: 0, width: 0)
                              : SizedBox(
                                  height: 45,
                                  width: 170,
                                  child: ThemeElevatedButton(
                                    buttonName: 'Track Order',
                                    backgroundColor:
                                        ApplicationColours.trackButtonColor,
                                    onPressed: () {
                                      if (widget.type == 'cab') {
                                        context
                                            .read<RideConfirmCubit>()
                                            .fetchRideStatus(myOrders.id,
                                                payChange: '')
                                            .then((value) {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      RideWaitScreen(
                                                        isHome: true,
                                                        rideId: myOrders.id,
                                                      )));
                                        });
                                      }
                                      if (widget.type == 'pickup_and_drop') {
                                        context
                                            .read<RideConfirmCubit>()
                                            .fetchRideStatus(myOrders.id,
                                                payChange: '')
                                            .then((value) {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      PickUpWaitingForDriverScreen(
                                                        isHome: true,
                                                        rideId: int.parse(
                                                            myOrders.id),
                                                      )));
                                        });
                                      }
                                    },
                                  )),
                        if (myOrders.status == 'Cancelled')
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: 40,
                                padding: const EdgeInsets.only(left: 10),
                                width: MediaQuery.sizeOf(context).width,
                                color: ApplicationColours.bgCard,
                                child: const Align(
                                    alignment: Alignment.centerLeft,
                                    child: CommonProximaNovaTextWidget(
                                      text: 'REASON',
                                      fontSize: 14,
                                      color: ApplicationColours.blackColor,
                                      fontWeight: FontWeight.w600,
                                    )),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 10),
                                child: CommonProximaNovaTextWidget(
                                    text: myOrders.reasonNote,
                                    color: ApplicationColours.redTextColor,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        if (myOrders.status == 'Completed')
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: BlocBuilder<DownloadInvoiceCubit,
                                DownloadInvoiceState>(
                              builder: (context, state) {
                                return ThemeElevatedButton(
                                  width: 200,
                                  buttonName: state.dataLoading
                                      ? 'Please Wait'
                                      : 'Download Invoice',
                                  backgroundColor:
                                      ApplicationColours.blackColor,
                                  onPressed: state.dataLoading
                                      ? () {}
                                      : () {
                                          DownloadInvoiceCubit().downloadFile(
                                              url:
                                                  '$baseUrl/Invoice/view/${myOrders.bookingId}/${widget.type}');
                                        },
                                );
                              },
                            ),
                          )
                      ],
                    ),
                  ),
                ),
              );
            } else {
              return const Center(child: Text('No Rides found'));
            }
          }
        },
      ),
    );
  }
}
