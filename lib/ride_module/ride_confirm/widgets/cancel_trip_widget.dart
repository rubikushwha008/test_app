import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/pick_drop_home/pick_and_drop_enter_details/logic/pick_drop_details/pick_drop_confirm_ride/cubit/pick_drop_confirm_ride_cubit.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';

import '../cubit/ride_confirm_cubit.dart';

class CancelTripSheet extends StatefulWidget {
  final List reason;
  final String? rideId;
  final String? type;
  final String? cancellationAmount;
  final String? from;

  const CancelTripSheet(
      {super.key,
      required this.reason,
      this.rideId,
      this.type,
      this.from,
      required this.cancellationAmount});

  @override
  State<CancelTripSheet> createState() => _CancelTripSheetState();
}

class _CancelTripSheetState extends State<CancelTripSheet> {
  int selectedRadio = 0;

  @override
  Widget build(BuildContext context) {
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
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.0),
                child: CommonProximaNovaTextWidget(
                  text: "Cancel Trip",
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Divider(),
              15.ph,
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.0),
                child: CommonProximaNovaTextWidget(
                  text: "Reason for Cancellation",
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.3,
                child: ListView.builder(
                  itemCount: widget.reason.length,
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return SizedBox(
                      height: 38,
                      child: Row(
                        children: [
                          Radio<int>(
                            value: index,
                            groupValue: selectedRadio,
                            onChanged: (int? newValue) {
                              setState(() {
                                // This setState refers to the StatefulBuilder's setState
                                selectedRadio = newValue!;
                              });
                            },
                          ),
                          Text(
                            widget.reason[index],
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontFamily: ApplicationFont.proximaNovaFontFamily,
                              fontWeight: FontWeight.w400,
                            ),
                          )
                        ],
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
                child: Row(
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
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: CommonProximaNovaTextWidget(
                          text: widget.from == 'wait'
                              ? "Keep Searching"
                              : "Continue",
                          color: Colors.black),
                    )),
                    10.pw,
                    Expanded(
                        child: ThemeElevatedButton(
                      buttonName: "Cancel Trip",
                      height: 42,
                      onPressed: () {
                        if (widget.type == 'pick_drop') {
                          if (widget.from == 'schedule') {
                            context
                                .read<PickDropConfirmRideCubit>()
                                .cancelPickANdDropRide(widget.rideId,
                                    widget.reason[selectedRadio]);
                          } else {
                            context
                                .read<RideConfirmCubit>()
                                .cancelPickANdDropRide(widget.rideId,
                                    widget.reason[selectedRadio]);
                          }
                        } else {
                          context.read<RideConfirmCubit>().cancelRide(
                              widget.rideId,
                              widget.reason[selectedRadio],
                              widget.cancellationAmount);
                        }
                        Navigator.pop(context);
                      },
                    ))
                  ],
                ),
              )
            ]),
      ),
    );
  }
}
