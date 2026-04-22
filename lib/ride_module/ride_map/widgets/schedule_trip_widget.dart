import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/dotted_line_widget.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';

import '../cubit/ride_map_cubit.dart';
import 'selected_address_widget.dart';

class ScheduleRideWidget extends StatelessWidget {
  final String dateTime;
  final Function()? onConfirm;
  const ScheduleRideWidget(
      {super.key, required this.dateTime, required this.onConfirm});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Material(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
            color: Colors.white,
            child: BlocBuilder<RideMapCubit, RideMapState>(
              builder: (context, mapState) {
                return Container(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      const CommonProximaNovaTextWidget(
                        text: "Confirm Request",
                        color: ApplicationColours.blackColor,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      const SizedBox(height: 20.0),
                      const SelectedAddressWidget(),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Image.network(
                            mapState.selectedTripType!.vehicleImage.toString(),
                            height: 24,
                            width: 39.4,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          CommonProximaNovaTextWidget(
                            text: mapState.selectedTripType!.vehicleName
                                .toString(),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                          const Spacer(),
                          CommonProximaNovaTextWidget(
                            text:
                                '₹${mapState.selectedTripType!.grandTotal.toString()}',
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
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
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const CommonProximaNovaTextWidget(
                            text: 'Scheduled Time:',
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                          ),
                          CommonProximaNovaTextWidget(
                            text: dateTime.toString(),
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      mapState.rideConfirmLoader == true
                          ? MaterialButton(
                              onPressed: () {},
                              height: 40,
                              minWidth: 140,
                              color: ApplicationColours.mainColor,
                              shape: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5),
                                  borderSide: BorderSide.none),
                              child: const SizedBox(
                                  height: 12,
                                  width: 12,
                                  child: CircularProgressIndicator(
                                      color: Colors.white, strokeWidth: 2)))
                          : ThemeElevatedButton(
                              height: 40,
                              width: 140,
                              buttonName: "Confirm",
                              onPressed: onConfirm,
                            ),
                    ],
                  ),
                );
              },
            )),
      ),
    );
  }
}
