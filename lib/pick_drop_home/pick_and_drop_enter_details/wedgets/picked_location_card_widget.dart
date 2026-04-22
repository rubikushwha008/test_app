import 'package:flutter/material.dart';

import '../../../utility/constant/application_colours.dart';
import '../../../widgets/common_text_widget.dart';
import '../../../widgets/dotted_line_widget.dart';
import 'location_markers_for_address.dart';

class PickedLocationScreenWidget extends StatelessWidget {
  final String pickUpCustomerName;
  final void Function()? tapOnChange;
  final void Function()? tapOnAdd;
  final void Function()? tapRemove;
  final String pickUpAddress;
  final String pickUpCustomerNumber;


  const PickedLocationScreenWidget({super.key, required this.pickUpCustomerName, required this.pickUpAddress, required this.pickUpCustomerNumber, this.tapOnChange, this.tapOnAdd, this.tapRemove});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const Expanded(
          flex: 1,
          child: LocationMarkersForAddressDefault()),
        Expanded(
          flex: 10,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: ShapeDecoration(
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
              shadows: const [
                BoxShadow(
                  color: Color(0x19000000),
                  blurRadius: 3,
                  offset: Offset(0, 0),
                  spreadRadius: 1,
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonProximaNovaTextWidget(
                      text: 'Pickup From $pickUpCustomerName',
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: ApplicationColours.blackColor,
                    ),
                    InkWell(
                      onTap: tapOnChange,
                      child: const CommonProximaNovaTextWidget(
                        text: 'Change',
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 5,
                ),
                CommonProximaNovaTextWidget(
                  text: pickUpAddress,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: ApplicationColours.blackColor,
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
                const SizedBox(
                  height: 5,
                ),
                CommonProximaNovaTextWidget(
                  text:
                      '$pickUpCustomerName - $pickUpCustomerNumber',
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: ApplicationColours.blackColor,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}