import 'package:flutter/material.dart';

import '../utility/constant/application_colours.dart';

class CommonProximaNovaTextWidget extends StatelessWidget {
  final String text;
  final double? fontSize, height, letterSpacing;
  final Color? color;
  final FontWeight? fontWeight;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextOverflow? textOverflow;

  const CommonProximaNovaTextWidget({
    super.key,
    required this.text,
    this.height,
    this.fontSize,
    this.color,
    this.fontWeight,
    this.maxLines,
    this.textAlign,
    this.textOverflow,
    this.letterSpacing,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLines,
      overflow: textOverflow ?? TextOverflow.ellipsis,
      textAlign: textAlign ?? TextAlign.start,
      style: TextStyle(
        fontSize: fontSize ?? 14,
        fontWeight: fontWeight ?? FontWeight.w400,
        fontFamily: 'ProximaNova',
        color: color ?? ApplicationColours.headingColor,
        height: height ?? 1.3,
        letterSpacing: letterSpacing,
      ),
    );
  }
}
