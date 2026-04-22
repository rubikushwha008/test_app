import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';
import 'package:willcartfood/widgets/theme_text_field.dart';

import '../../../../utility/constant/application_colours.dart';
import '../cubit/ride_map_cubit.dart';

class RidePickDateTimeSheet extends StatelessWidget {
  final void Function()? onTapDate;
  final void Function()? onTapTime;
  final void Function()? onTapOnClose;

  const RidePickDateTimeSheet({
    super.key,
    this.onTapDate,
    this.onTapTime,
    this.onTapOnClose,
  });
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RideMapCubit, RideMapState>(
      builder: (context, rideMapState) {
        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.0),
                topRight: Radius.circular(16.0),
              ),
            ),
            child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  10.ph,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(
                        height: 15,
                        width: 15,
                      ),
                      const Center(
                        child: CommonProximaNovaTextWidget(
                          text: "Set Pickup Time",
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      InkWell(
                        onTap: onTapOnClose,
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x19000000),
                                blurRadius: 3,
                                offset: Offset(0, 0),
                                spreadRadius: 1,
                              )
                            ],
                          ),
                          height: 30,
                          width: 30,
                          child: const Icon(
                            Icons.close,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                  15.ph,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ThemeTextFormField(
                          hint: "Select Date",
                          controller: rideMapState.rideDateController,
                          readOnly: true,
                          onTap: onTapDate,
                          hintStyle: const TextStyle(
                              fontFamily: ApplicationFont.proximaNovaFontFamily,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black),
                          suffixIcon: Padding(
                            padding: const EdgeInsets.only(
                                right: 8, top: 12, bottom: 12),
                            child: Image.asset(
                              'assets/pick_and_drop/calendar.png',
                              height: 15,
                              width: 18,
                            ),
                          ),
                        ),
                        10.ph,
                        ThemeTextFormField(
                          hint: "Select Time",
                          readOnly: true,
                          onTap: onTapTime,
                          controller: rideMapState.rideTimeController,
                          hintStyle: const TextStyle(
                              fontFamily: ApplicationFont.proximaNovaFontFamily,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black),
                          suffixIcon: Padding(
                            padding: const EdgeInsets.only(
                                right: 8, top: 12, bottom: 12),
                            child: Image.asset(
                              'assets/pick_and_drop/clock.png',
                              height: 15,
                              width: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12.0, vertical: 10),
                    child: ThemeElevatedButton(
                      buttonName: "Set Timer",
                      height: 42,
                      onPressed: () {
                        if (rideMapState.rideDateController != null &&
                            rideMapState.rideTimeController != null) {
                          print(rideMapState.rideDateController!.text.trim());
                          print(rideMapState.rideTimeController!.text.trim());
                          Navigator.pop(context);
                        }
                      },
                    ),
                  )
                ]),
          ),
        );
      },
    );
  }
}
