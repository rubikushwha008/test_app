import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/main_home/my_orders/screens/pick_drop/logic/cubit/my_rides_pick_and_drop_cubit.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/dotted_line_widget.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';

import '../../../../pick_drop_home/pick_and_drop_enter_details/wedgets/dotted_line.dart';
import '../../../../widgets/theme_spinner.dart';

class PickDropInvoiceDetailsScreen extends StatefulWidget {
  final String rideId;
  final String type;
  final String status;

  const PickDropInvoiceDetailsScreen(
      {super.key,
      required this.rideId,
      required this.type,
      required this.status});

  @override
  State<PickDropInvoiceDetailsScreen> createState() =>
      _PickDropInvoiceDetailsScreenState();
}

class _PickDropInvoiceDetailsScreenState
    extends State<PickDropInvoiceDetailsScreen> {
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
          text: 'Invoice Details',
          color: ApplicationColours.blackColor,
          fontSize: 18,
          fontWeight: FontWeight.w800,
        ),
      ),
      body: BlocBuilder<MyRidesPickAndDropCubit, MyRidesPickAndDropState>(
        builder: (context, myRidesPickAndDropState) {
          if (myRidesPickAndDropState.errorDetails != null) {
            return CommonProximaNovaTextWidget(
                text: myRidesPickAndDropState.error!);
          } else if (myRidesPickAndDropState.detailsLoading) {
            return const ThemeSpinner();
          } else {
            if (myRidesPickAndDropState.rideDetailsResponseModel != null) {
              final myOrders = myRidesPickAndDropState
                  .rideDetailsResponseModel!.rideDetailsDataModel;
              return ListView(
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
                                              text: myOrders.fromLocation,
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
                                                itemCount: myOrders
                                                    .destinationLatLngAr.length,
                                                physics:
                                                    const NeverScrollableScrollPhysics(),
                                                shrinkWrap: true,
                                                itemBuilder:
                                                    (BuildContext context,
                                                        int index) {
                                                  return CommonProximaNovaTextWidget(
                                                    maxLines: 3,
                                                    textOverflow:
                                                        TextOverflow.ellipsis,
                                                    text: myOrders
                                                        .destinationLatLngAr[
                                                            index]
                                                        .address,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                    color: ApplicationColours
                                                        .blackColor,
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
                          Divider(
                            thickness: 1,
                            color: ApplicationColours.bgCard,
                          ),
                          myOrders.status == 'Completed'
                              ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Image.asset(
                                      'assets/pick_and_drop/sucess_tickpng.png',
                                      height: 15,
                                      width: 15,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    Flexible(
                                        child: CommonProximaNovaTextWidget(
                                            text:
                                                'Ride ${myOrders.status} on ${myOrders.createdAt}  by ${myOrders.deliveryPersonsId}'))
                                  ],
                                )
                              : const SizedBox(height: 0, width: 0),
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
                                text: myOrders.bookingId,
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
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
                                text: myOrders.serviceType,
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const CommonProximaNovaTextWidget(
                                text: 'Name',
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                              CommonProximaNovaTextWidget(
                                text: myOrders.someoneName,
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const CommonProximaNovaTextWidget(
                                text: 'Mobile Number',
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                              CommonProximaNovaTextWidget(
                                text: myOrders.someoneMobile,
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CommonProximaNovaTextWidget(
                                text: 'Goods Type',
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                              CommonProximaNovaTextWidget(
                                text: 'Plastic',
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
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
                                text: myOrders.vehicleName,
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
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
                                text: myOrders.paymentMode,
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
                  Row(
                    children: [
                      const SizedBox(width: 5),
                      CircleAvatar(
                        radius: 25,
                        backgroundColor: ApplicationColours.bgCard,
                        child: const Center(
                          child: Icon(Icons.person_2_outlined),
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonProximaNovaTextWidget(
                            text: 'Jampa Kiran Kumar',
                            color: ApplicationColours.blackColor,
                            fontWeight: FontWeight.w600,
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 12,
                              ),
                              CommonProximaNovaTextWidget(
                                text: '5',
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w600,
                              ),
                              CommonProximaNovaTextWidget(
                                text: ' | LOVED IT',
                                color: ApplicationColours.blackColor,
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
                                text: 'Base Far',
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                              CommonProximaNovaTextWidget(
                                text: '₹${myOrders.fareCharges}',
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CommonProximaNovaTextWidget(
                                text: 'Platform Fee & Taxes',
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                              CommonProximaNovaTextWidget(
                                text: '₹0',
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          CustomPaint(
                            painter: DottedLinePainter(),
                            child: const SizedBox(
                              width: double.infinity,
                              height: 1,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const CommonProximaNovaTextWidget(
                                text: 'TRY NEW',
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w600,
                              ),
                              CommonProximaNovaTextWidget(
                                text: '₹${myOrders.couponCodeDiscount}',
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const CommonProximaNovaTextWidget(
                                text: 'Total Bill Paid Via Cash',
                                fontSize: 12,
                                color: ApplicationColours.blackColor,
                                fontWeight: FontWeight.w600,
                              ),
                              CommonProximaNovaTextWidget(
                                text: '₹${myOrders.grandTotal}',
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
                  const SizedBox(
                    height: 10,
                    width: 0,
                  ),
                  const ThemeElevatedButton(
                    buttonName: 'Download Invoice',
                    backgroundColor: ApplicationColours.blackColor,
                  )
                ],
              );
            } else {
              return const Center(child: Text('No  Invoice found'));
            }
          }
        },
      ),
    );
  }
}
