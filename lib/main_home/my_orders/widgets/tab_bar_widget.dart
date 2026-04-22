import 'package:flutter/material.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';

class TabItemWidget extends StatelessWidget {
  final String title;
  final Color color;
  final Color? textColor;
  const TabItemWidget(
      {super.key, required this.color, required this.title, this.textColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 37,
      decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
          ),
          color: color),
      child: Align(
        alignment: Alignment.center,
        child: Text(
          title,
          style: TextStyle(
            color: textColor ?? ApplicationColours.headingColor,
            fontSize: 14,
            fontFamily: ApplicationFont.manropeFontFamily,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class ComingSoonWidget extends StatelessWidget {
  const ComingSoonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Container(
      child: const Text("Coming Soon", style: TextStyle(color: Colors.red)),
    ));
  }
}
