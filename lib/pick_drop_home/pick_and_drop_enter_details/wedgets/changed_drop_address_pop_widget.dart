import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

import '../../../../../widgets/theme_elevated_button.dart';
import '../../../utility/constant/application_colours.dart';
import '../../../widgets/common_text_widget.dart';
import '../../../widgets/dotted_line_widget.dart';
import '../logic/pick_drop_details/pick_drop_confirm_ride/cubit/pick_drop_confirm_ride_cubit.dart';
import 'dotted_line.dart';

class ChangeDropUpdateLocation extends StatelessWidget {
  final void Function() onback;
  const ChangeDropUpdateLocation({super.key, required this.onback});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PickDropConfirmRideCubit, PickDropConfirmRideState>(
      builder: (context, pickDropConfirmRideState) {
        return Center(
          child: Container(
            height: MediaQuery.of(context).size.height * 0.48,
            width: MediaQuery.of(context).size.width,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(20)),
            child: Scaffold(
                body: Padding(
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
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        CommonProximaNovaTextWidget(
                                          text: 'Pickup From ',
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: ApplicationColours.blackColor,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    SizedBox(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.8,
                                      child: CommonProximaNovaTextWidget(
                                        maxLines: 2,
                                        textOverflow: TextOverflow.ellipsis,
                                        text: pickDropConfirmRideState
                                            .changeDeliveryBoyAddress
                                            .toString(),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: ApplicationColours.blackColor,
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
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        CommonProximaNovaTextWidget(
                                          text: 'Drop To',
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: ApplicationColours.blackColor,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    SizedBox(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.8,
                                      child: CommonProximaNovaTextWidget(
                                        maxLines: 2,
                                        textOverflow: TextOverflow.ellipsis,
                                        text: pickDropConfirmRideState
                                                    .changedAddressDataModel !=
                                                null
                                            ? pickDropConfirmRideState
                                                .changedAddressDataModel!
                                                .address
                                            : '',
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: ApplicationColours.blackColor,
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
                    const Divider(),
                    if (pickDropConfirmRideState.newFareModel != null)
                      pickDropConfirmRideState.newFareModel!.data.grandTotal !=
                              pickDropConfirmRideState
                                  .newFareModel!.data.oldBaseFare
                          ? Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const CommonProximaNovaTextWidget(
                                      text: 'Old Fare Charge',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: ApplicationColours.blackColor,
                                    ),
                                    CommonProximaNovaTextWidget(
                                      text:
                                          '₹ ${pickDropConfirmRideState.newFareModel!.data.oldBaseFare}',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: ApplicationColours.blackColor,
                                    ),
                                  ],
                                ),
                                2.ph,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const CommonProximaNovaTextWidget(
                                      text: 'New Fare Charge',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: ApplicationColours.blackColor,
                                    ),
                                    CommonProximaNovaTextWidget(
                                      text:
                                          '₹ ${pickDropConfirmRideState.newFareModel!.data.newBasicFareAmount}',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: ApplicationColours.blackColor,
                                    ),
                                  ],
                                ),
                                2.ph,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const CommonProximaNovaTextWidget(
                                      text: 'Other Tax',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: ApplicationColours.blackColor,
                                    ),
                                    CommonProximaNovaTextWidget(
                                      text:
                                          '₹ ${pickDropConfirmRideState.newFareModel!.data.otherTax}',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: ApplicationColours.blackColor,
                                    ),
                                  ],
                                ),
                                2.ph,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const CommonProximaNovaTextWidget(
                                      text: 'Grand Total',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: ApplicationColours.blackColor,
                                    ),
                                    CommonProximaNovaTextWidget(
                                      text:
                                          '₹ ${pickDropConfirmRideState.newFareModel!.data.grandTotal}',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: ApplicationColours.blackColor,
                                    ),
                                  ],
                                ),
                              ],
                            )
                          : Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 20),
                              child: CommonProximaNovaTextWidget(
                                text:
                                    "Note: Your final amount to pay for this ride is ₹ ${pickDropConfirmRideState.newFareModel!.data.grandTotal}",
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
                                color: Colors.black // the color of the border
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
                        BlocConsumer<PickDropConfirmRideCubit,
                            PickDropConfirmRideState>(
                          listener: (context, state) {
                            if (state.changeSuccess == true) {
                              Navigator.pop(context);
                            }
                          },
                          builder: (context, state) {
                            return Expanded(
                              child: pickDropConfirmRideState
                                          .changeConfirmLoading ==
                                      false
                                  ? ThemeElevatedButton(
                                      buttonName: "Confirm",
                                      height: 42,
                                      onPressed: () {
                                        print('HELLOO BUTTON PRESSED');
                                        context
                                            .read<PickDropConfirmRideCubit>()
                                            .confirmFinalLocation(
                                                rideId: pickDropConfirmRideState
                                                    .pickUPRideConfirmDataModel!
                                                    .id);

                                        // context
                                        //     .read<RideConfirmCubit>()
                                        //     .confirmFinalLocation(
                                        //         rideId: rideConfirmState
                                        //             .confirmRideDetails!
                                        //             .id);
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
                            );
                          },
                        )
                      ],
                    )
                  ],
                ),
              ),
            )),
          ),
        );
      },
    );
  }
}
