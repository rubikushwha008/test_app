import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/dotted_line_widget.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';

import '../../../../widgets/theme_spinner.dart';
import '../../../pick_drop_home/pick_and_drop_enter_details/wedgets/dotted_line.dart';
import '../cubit/ride_confirm_cubit.dart';

class UpdateLocation extends StatelessWidget {
  final void Function() onback;
  const UpdateLocation({super.key, required this.onback});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RideConfirmCubit, RideConfirmState>(
      listener: (context, rideConfirmState) {
        if (rideConfirmState.confirmChangeSuccess == true) {
          Navigator.pop(context);
        }
      },
      builder: (context, rideConfirmState) {
        return Center(
          child: Container(
            height: MediaQuery.of(context).size.height * 0.55,
            width: MediaQuery.of(context).size.width,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(20)),
            child: Scaffold(
              body: rideConfirmState.changeLocationController.text != ''
                  ? Padding(
                      padding: const EdgeInsets.only(
                          top: 15.0, left: 15.0, right: 15.0, bottom: 10.0),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const CommonProximaNovaTextWidget(
                              text: "Updated Final Destination",
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                            const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: CommonProximaNovaTextWidget(
                                text:
                                    "You have changed the Drop Location Please confirm us",
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                textAlign: TextAlign.center,
                              ),
                            ),
                            if (rideConfirmState.newFareData != null &&
                                rideConfirmState
                                        .newFareData!.data.fromLocation !=
                                    '')
                              Padding(
                                padding: const EdgeInsets.only(bottom: 10.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const CommonProximaNovaTextWidget(
                                      text: 'New Pickup',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.red,
                                    ),
                                    SizedBox(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.8,
                                      child: CommonProximaNovaTextWidget(
                                        maxLines: 2,
                                        textOverflow: TextOverflow.ellipsis,
                                        text: rideConfirmState
                                            .newFareData!.data.fromLocation,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: ApplicationColours.blackColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Column(
                                    children: [
                                      SvgPicture.asset(
                                          'assets/pick_and_drop/svg_data/pickL.svg',
                                          height: 20,
                                          width: 20),
                                      Column(
                                        children: [
                                          SizedBox(
                                            height: 40,
                                            width: 1,
                                            child: CustomPaint(
                                                size: const Size(
                                                    1, double.infinity),
                                                painter:
                                                    DashedLineVerticalPainter()),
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
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                const CommonProximaNovaTextWidget(
                                                  text: 'Pickup From ',
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w700,
                                                  color: ApplicationColours
                                                      .blackColor,
                                                ),
                                              ],
                                            ),
                                            const SizedBox(
                                              height: 5,
                                            ),
                                            SizedBox(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.8,
                                              child:
                                                  CommonProximaNovaTextWidget(
                                                maxLines: 2,
                                                textOverflow:
                                                    TextOverflow.ellipsis,
                                                text: rideConfirmState
                                                    .confirmRideDetails!
                                                    .fromLocation,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                                color: ApplicationColours
                                                    .blackColor,
                                              ),
                                            ),
                                            const SizedBox(
                                              height: 5,
                                            ),
                                            CustomPaint(
                                              painter: DottedLinePainter(),
                                              child: const SizedBox(
                                                width: double.infinity,
                                                height: 1,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 8,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                CommonProximaNovaTextWidget(
                                                  text: 'Drop To',
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w700,
                                                  color: ApplicationColours
                                                      .blackColor,
                                                ),
                                              ],
                                            ),
                                            const SizedBox(
                                              height: 5,
                                            ),
                                            SizedBox(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.8,
                                              child:
                                                  CommonProximaNovaTextWidget(
                                                maxLines: 2,
                                                textOverflow:
                                                    TextOverflow.ellipsis,
                                                text: rideConfirmState
                                                            .changeLocationAddress !=
                                                        null
                                                    ? rideConfirmState
                                                        .changeLocationAddress!
                                                        .address
                                                    : '',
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
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            // Divider(),
                            5.ph,
                            if (rideConfirmState.newFareData != null)
                              rideConfirmState.newFareData!.data.grandTotal !=
                                      rideConfirmState
                                          .newFareData!.data.oldBaseFare
                                  ? Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            const CommonProximaNovaTextWidget(
                                              text: 'Old Fare Charge',
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              color: Colors.green,
                                            ),
                                            CommonProximaNovaTextWidget(
                                              text:
                                                  '₹ ${rideConfirmState.newFareData!.data.oldBaseFare}',
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              color: Colors.green,
                                            ),
                                          ],
                                        ),
                                        2.ph,
                                        Divider(),
                                        // Row(
                                        //   mainAxisAlignment:
                                        //       MainAxisAlignment.spaceBetween,
                                        //   children: [
                                        //     const CommonProximaNovaTextWidget(
                                        //       text: 'New Ride Amount',
                                        //       fontSize: 12,
                                        //       fontWeight: FontWeight.w400,
                                        //       color:
                                        //           ApplicationColours.blackColor,
                                        //     ),
                                        //     CommonProximaNovaTextWidget(
                                        //       text:
                                        //           '₹ ${rideConfirmState.newFareData!.data.newBasicFareAmount}',
                                        //       fontSize: 12,
                                        //       fontWeight: FontWeight.w600,
                                        //       color:
                                        //           ApplicationColours.blackColor,
                                        //     ),
                                        //   ],
                                        // ),
                                        // 2.ph,
                                        // Row(
                                        //   mainAxisAlignment:
                                        //       MainAxisAlignment.spaceBetween,
                                        //   children: [
                                        //     const CommonProximaNovaTextWidget(
                                        //       text: 'Other Tax',
                                        //       fontSize: 12,
                                        //       fontWeight: FontWeight.w400,
                                        //       color:
                                        //           ApplicationColours.blackColor,
                                        //     ),
                                        //     CommonProximaNovaTextWidget(
                                        //       text:
                                        //           '₹ ${rideConfirmState.newFareData!.data.otherTax}',
                                        //       fontSize: 12,
                                        //       fontWeight: FontWeight.w600,
                                        //       color:
                                        //           ApplicationColours.blackColor,
                                        //     ),
                                        //   ],
                                        // ),
                                        // 2.ph,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            CommonProximaNovaTextWidget(
                                              text: 'NEW FARE CHARGE',
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.red,
                                            ),
                                            CommonProximaNovaTextWidget(
                                              text:
                                                  '₹ ${rideConfirmState.newFareData!.data.grandTotal}',
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.red,
                                            )
                                          ],
                                        ),
                                      ],
                                    )
                                  : Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 20),
                                      child: CommonProximaNovaTextWidget(
                                        text:
                                            "Note: Your final amount to pay for this ride is ₹ ${rideConfirmState.newFareData!.data.grandTotal}",
                                        color: Colors.red,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                            10.ph,
                            Row(
                              children: [
                                Expanded(
                                    child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    shadowColor: Colors.transparent,
                                    minimumSize: const Size.fromHeight(42),
                                    side: const BorderSide(
                                        width: 1, // the thickness
                                        color: Colors
                                            .black // the color of the border
                                        ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ), // NEW
                                  ),
                                  onPressed: onback,
                                  child: const CommonProximaNovaTextWidget(
                                      text: "Back", color: Colors.black),
                                )),
                                10.pw,
                                Expanded(
                                  child: rideConfirmState.confirmChangeLoad ==
                                          false
                                      ? ThemeElevatedButton(
                                          buttonName: "Confirm",
                                          height: 42,
                                          onPressed: () {
                                            context
                                                .read<RideConfirmCubit>()
                                                .confirmFinalLocation(
                                                    rideId: rideConfirmState
                                                        .confirmRideDetails!
                                                        .id);
                                          },
                                        )
                                      : MaterialButton(
                                          onPressed: () {},
                                          height: 42,
                                          minWidth: double.infinity,
                                          color: ApplicationColours.mainColor,
                                          shape: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              borderSide: BorderSide.none),
                                          child: const SizedBox(
                                              height: 12,
                                              width: 12,
                                              child: CircularProgressIndicator(
                                                  color: Colors.white,
                                                  strokeWidth: 2))),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    )
                  : ThemeSpinner(),
            ),
          ),
        );
      },
    );
  }
}
