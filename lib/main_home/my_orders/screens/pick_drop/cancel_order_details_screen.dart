import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/main_home/my_orders/screens/pick_drop/logic/cubit/my_rides_pick_and_drop_cubit.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

import '../../../../pick_drop_home/pick_and_drop_enter_details/wedgets/dotted_line.dart';

class PickUpTrackOrderDetailsScreen extends StatefulWidget {
  final String rideId;
  final String type;
  final String status;
  const PickUpTrackOrderDetailsScreen({
    super.key,
    required this.rideId,
    required this.type,
    required this.status,
  });

  @override
  State<PickUpTrackOrderDetailsScreen> createState() =>
      _PickUpTrackOrderDetailsScreenState();
}

class _PickUpTrackOrderDetailsScreenState
    extends State<PickUpTrackOrderDetailsScreen> {
  @override
  void initState() {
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
              child: const Icon(
                Icons.chevron_left,
                color: ApplicationColours.blackColor,
              ),
            ),
          ),
        ),
        titleSpacing: 0,
        title: const CommonProximaNovaTextWidget(
          text: 'Ride Details',
          color: ApplicationColours.blackColor,
          fontSize: 18,
          fontWeight: FontWeight.w800,
        ),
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
              final moreRidesDataModel = myRidesPickAndDropState
                  .rideDetailsResponseModel!.rideDetailsDataModel;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonProximaNovaTextWidget(
                              text: moreRidesDataModel.createdAt),
                          Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                        'assets/pick_and_drop/svg_data/pickL.svg',
                                        height: 20,
                                        width: 20),
                                    SizedBox(
                                      height: 20,
                                      width: 1,
                                      child: CustomPaint(
                                          size: const Size(1, double.infinity),
                                          painter: DashedLineVerticalPainter()),
                                    ),
                                    SvgPicture.asset(
                                        'assets/pick_and_drop/svg_data/dropL.svg',
                                        height: 20,
                                        width: 20),
                                    const SizedBox(
                                      height: 20,
                                      width: 1,
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                flex: 10,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 8.0),
                                  child: Column(
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
                                                0.8,
                                            child: CommonProximaNovaTextWidget(
                                              maxLines: 2,
                                              textOverflow:
                                                  TextOverflow.ellipsis,
                                              text: moreRidesDataModel
                                                  .fromLocation,
                                              fontSize: 11,
                                              fontWeight: FontWeight.w500,
                                              color:
                                                  ApplicationColours.blackColor,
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
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
                                                0.8,
                                            child: ListView.builder(
                                                itemCount: moreRidesDataModel
                                                    .destinationLatLngAr.length,
                                                physics:
                                                    const NeverScrollableScrollPhysics(),
                                                shrinkWrap: true,
                                                itemBuilder:
                                                    (BuildContext context,
                                                        int indexTwo) {
                                                  return Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            bottom: 10),
                                                    child: CommonProximaNovaTextWidget(
                                                        text: moreRidesDataModel
                                                            .destinationLatLngAr[
                                                                indexTwo]
                                                            .address),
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const CommonProximaNovaTextWidget(
                                text: 'Ride ID',
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                              CommonProximaNovaTextWidget(
                                text: moreRidesDataModel.bookingId,
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 5,
                            width: 0,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const CommonProximaNovaTextWidget(
                                text: 'Service Type',
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                              CommonProximaNovaTextWidget(
                                text: moreRidesDataModel.serviceType,
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                          if (widget.type == 'cab')
                            const SizedBox(
                              height: 5,
                              width: 0,
                            ),
                          if (widget.type == 'cab')
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const CommonProximaNovaTextWidget(
                                  text: 'Booked For',
                                  fontSize: 12,
                                  color: ApplicationColours.blackColor,
                                  fontWeight: FontWeight.w400,
                                ),
                                CommonProximaNovaTextWidget(
                                  text:
                                      '${moreRidesDataModel.forWhom[0].toUpperCase()}${moreRidesDataModel.forWhom.substring(1)}',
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const CommonProximaNovaTextWidget(
                                text: 'Vehicle Name',
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                              CommonProximaNovaTextWidget(
                                text: moreRidesDataModel.vehicleType,
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 5,
                            width: 0,
                          ),
                          if (widget.type == 'pickup_and_drop')
                            moreRidesDataModel.goodsType != '' ||
                                    moreRidesDataModel.goodsType != 'N/A'
                                ? Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const CommonProximaNovaTextWidget(
                                        text: 'Goods Type',
                                        fontSize: 12,
                                        color: ApplicationColours.blackColor,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      CommonProximaNovaTextWidget(
                                        text: moreRidesDataModel.goodsType,
                                        fontSize: 12,
                                        color: ApplicationColours.blackColor,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ],
                                  )
                                : const SizedBox(
                                    height: 0,
                                    width: 0,
                                  ),
                          const SizedBox(
                            height: 5,
                            width: 0,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const CommonProximaNovaTextWidget(
                                text: 'Payment Mode',
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                              CommonProximaNovaTextWidget(
                                text: moreRidesDataModel.paymentMode,
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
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
