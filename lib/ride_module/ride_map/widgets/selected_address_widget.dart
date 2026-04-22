import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/dotted_line_widget.dart';
import '../../../pick_drop_home/pick_and_drop_enter_details/wedgets/dotted_line.dart';
import '../../ride_confirm/cubit/ride_confirm_cubit.dart';
import '../../ride_confirm/screens/change_final_location_screen.dart';
import '../cubit/ride_map_cubit.dart';

class SelectedAddressWidget extends StatelessWidget {
  final String? pageType;

  const SelectedAddressWidget({super.key, this.pageType});

  @override
  Widget build(BuildContext context) {
    return pageType != 'confirm'
        ? BlocBuilder<RideMapCubit, RideMapState>(
            builder: (context, state) {
              return Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: Column(
                      children: [
                        SvgPicture.asset(
                            'assets/pick_and_drop/svg_data/pickL.svg',
                            height: 20,
                            width: 20),
                        if (state.rideMapTrips!.pickUpUserDataModel.userInfo
                                .destinationLatLngAr.length >
                            1)
                          Column(
                            children: [
                              ...state.rideMapTrips!.pickUpUserDataModel
                                  .userInfo.destinationLatLngAr
                                  .asMap()
                                  .entries
                                  .take(state.rideMapTrips!.pickUpUserDataModel
                                          .userInfo.destinationLatLngAr.length -
                                      1) // Take all but the last item
                                  .map((entry) {
                                return Column(
                                  children: [
                                    SizedBox(
                                      height: 43,
                                      width: 1,
                                      child: CustomPaint(
                                        size: const Size(1, double.infinity),
                                        painter: DashedLineVerticalPainter(),
                                      ),
                                    ),
                                    Container(
                                      decoration: const BoxDecoration(
                                          color: Colors.black),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 3.0, horizontal: 5.0),
                                        child: Text(
                                          (entry.key + 1).toString(),
                                          style: const TextStyle(
                                              fontFamily: ApplicationFont
                                                  .proximaNovaFontFamily,
                                              color: Colors.white,
                                              fontSize: 10),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              }).toList(), // Ensure to call toList() here
                            ],
                          ),
                        // if (state.rideMapTrips!.pickUpUserDataModel.userInfo
                        //         .destinationLatLngAr.length ==
                        //     1)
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
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const CommonProximaNovaTextWidget(
                                    text: 'Pickup From ',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: ApplicationColours.blackColor,
                                  ),
                                  if (pageType != 'confirm')
                                    InkWell(
                                      onTap: () {
                                        Navigator.pop(context);
                                      },
                                      child: const CommonProximaNovaTextWidget(
                                        text: 'Change',
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.blue,
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              SizedBox(
                                width: MediaQuery.sizeOf(context).width * 0.8,
                                child: CommonProximaNovaTextWidget(
                                  maxLines: 2,
                                  textOverflow: TextOverflow.ellipsis,
                                  text: state.rideMapTrips!.pickUpUserDataModel
                                      .userInfo.sourceAddress,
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
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: List.generate(
                                state.rideMapTrips!.pickUpUserDataModel.userInfo
                                        .destinationLatLngAr.length -
                                    1, (index) {
                              String dropLocation = state
                                  .rideMapTrips!
                                  .pickUpUserDataModel
                                  .userInfo
                                  .destinationLatLngAr[index]
                                  .address;
                              return Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CommonProximaNovaTextWidget(
                                          text: state
                                                      .rideMapTrips!
                                                      .pickUpUserDataModel
                                                      .userInfo
                                                      .destinationLatLngAr
                                                      .length ==
                                                  1
                                              ? "Drop To"
                                              : 'Stop ${index + 1}',
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: ApplicationColours.blackColor,
                                        ),
                                        InkWell(
                                          onTap: () {
                                            if (pageType != 'confirm') {
                                              Navigator.pop(context);
                                            }
                                          },
                                          child:
                                              const CommonProximaNovaTextWidget(
                                            text: 'Change',
                                            fontSize: 10,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.blue,
                                          ),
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
                                        text: dropLocation,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: ApplicationColours.blackColor,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const CommonProximaNovaTextWidget(
                                    text: 'Drop To',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: ApplicationColours.blackColor,
                                  ),
                                  InkWell(
                                    onTap: () {
                                      if (pageType != 'confirm') {
                                        Navigator.pop(context);
                                      }
                                    },
                                    child: const CommonProximaNovaTextWidget(
                                      text: 'Change',
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.blue,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              SizedBox(
                                width: MediaQuery.sizeOf(context).width * 0.8,
                                child: CommonProximaNovaTextWidget(
                                  maxLines: 2,
                                  textOverflow: TextOverflow.ellipsis,
                                  text: state
                                      .rideMapTrips!
                                      .pickUpUserDataModel
                                      .userInfo
                                      .destinationLatLngAr[state
                                              .rideMapTrips!
                                              .pickUpUserDataModel
                                              .userInfo
                                              .destinationLatLngAr
                                              .length -
                                          1]
                                      .address,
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
              );
            },
          )
        : BlocBuilder<RideConfirmCubit, RideConfirmState>(
            builder: (context, rideConfirmState) {
              return Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: Column(
                      children: [
                        SvgPicture.asset(
                            'assets/pick_and_drop/svg_data/pickL.svg',
                            height: 20,
                            width: 20),
                        if (rideConfirmState.confirmRideDetails!
                                    .destinationLocations.length -
                                1 >=
                            1)
                          Column(
                            children: [
                              ...rideConfirmState
                                  .confirmRideDetails!.destinationLocations
                                  .asMap()
                                  .entries
                                  .take(rideConfirmState.confirmRideDetails!
                                          .destinationLocations.length -
                                      1) // Take all but the last item
                                  .map((entry) {
                                return Column(
                                  children: [
                                    SizedBox(
                                      height: 43,
                                      width: 1,
                                      child: CustomPaint(
                                        size: const Size(1, double.infinity),
                                        painter: DashedLineVerticalPainter(),
                                      ),
                                    ),
                                    Container(
                                      decoration: const BoxDecoration(
                                          color: Colors.black),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 3.0, horizontal: 5.0),
                                        child: Text(
                                          (entry.key + 1).toString(),
                                          style: const TextStyle(
                                              fontFamily: ApplicationFont
                                                  .proximaNovaFontFamily,
                                              color: Colors.white,
                                              fontSize: 10),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              }).toList(), // Ensure to call toList() here
                            ],
                          ),
                        // if (rideConfirmState.confirmRideDetails!
                        //         .destinationLocations.length ==
                        //     1)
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
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const CommonProximaNovaTextWidget(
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
                                width: MediaQuery.sizeOf(context).width * 0.8,
                                child: CommonProximaNovaTextWidget(
                                  maxLines: 2,
                                  textOverflow: TextOverflow.ellipsis,
                                  text: rideConfirmState
                                      .confirmRideDetails!.fromLocation,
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
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: List.generate(
                                rideConfirmState.confirmRideDetails!
                                        .destinationLocations.length -
                                    1, (index) {
                              String dropLocation = rideConfirmState
                                  .confirmRideDetails!
                                  .destinationLocations[index]
                                  .address;
                              return Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CommonProximaNovaTextWidget(
                                          text: rideConfirmState
                                                          .confirmRideDetails!
                                                          .destinationLocations
                                                          .length -
                                                      1 ==
                                                  1
                                              ? "Drop To"
                                              : 'Stop ${index + 1}',
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: ApplicationColours.blackColor,
                                        ),
                                        if (rideConfirmState.confirmRideDetails!
                                                .destinationLocations.length >
                                            1)
                                          if (rideConfirmState
                                                  .confirmRideDetails!
                                                  .destinationLocations[index]
                                                  .status ==
                                              '1')
                                            CommonProximaNovaTextWidget(
                                              text: 'Reached',
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.green,
                                            )
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    SizedBox(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.80,
                                      child: CommonProximaNovaTextWidget(
                                        maxLines: 2,
                                        textOverflow: TextOverflow.ellipsis,
                                        text: dropLocation,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: ApplicationColours.blackColor,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const CommonProximaNovaTextWidget(
                                    text: 'Drop To',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: ApplicationColours.blackColor,
                                  ),
                                  if (rideConfirmState.confirmRideDetails!
                                          .newLocationModel.isChanged ==
                                      false)
                                    rideConfirmState.confirmRideDetails!
                                                .destinationLocations.length ==
                                            1
                                        ? InkWell(
                                            onTap: () {
                                              if (pageType != 'confirm') {
                                                Navigator.pop(context);
                                              } else {
                                                print("herrrr");
                                                Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            ChangeFinalLocationScreen()));
                                              }
                                            },
                                            child:
                                                const CommonProximaNovaTextWidget(
                                              text: 'Change',
                                              fontSize: 10,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.blue,
                                            ),
                                          )
                                        : const SizedBox.shrink(),
                                  if (rideConfirmState.confirmRideDetails!
                                          .destinationLocations.length >
                                      1)
                                    if (rideConfirmState.confirmRideDetails!
                                            .destinationLocations.last.status ==
                                        '1')
                                      const CommonProximaNovaTextWidget(
                                        text: 'Reached',
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green,
                                      )
                                ],
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              SizedBox(
                                width: MediaQuery.sizeOf(context).width * 0.8,
                                child: CommonProximaNovaTextWidget(
                                  maxLines: 2,
                                  textOverflow: TextOverflow.ellipsis,
                                  text: rideConfirmState.confirmRideDetails!
                                              .newLocationModel.isChanged ==
                                          false
                                      ? rideConfirmState
                                          .confirmRideDetails!
                                          .destinationLocations[rideConfirmState
                                                  .confirmRideDetails!
                                                  .destinationLocations
                                                  .length -
                                              1]
                                          .address
                                      : rideConfirmState
                                          .confirmRideDetails!
                                          .newLocationModel
                                          .newDestinationAddress,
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
              );
            },
          );
  }
}
