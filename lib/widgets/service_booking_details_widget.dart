import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../utility/constant/application_colours.dart';
import '../../../../../widgets/common_text_widget.dart';

class BookingText extends StatelessWidget {
  final String title, value;
  const BookingText({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CommonProximaNovaTextWidget(
          text: title,
          fontSize: 12,
          color: ApplicationColours.blackColor,
          fontWeight: FontWeight.w400,
        ),
        CommonProximaNovaTextWidget(
          text: value,
          fontSize: 12,
          color: ApplicationColours.blackColor,
          fontWeight: FontWeight.w600,
        ),
      ],
    );
  }
}
