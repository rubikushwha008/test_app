// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';

class OffPrice extends StatelessWidget {
  OffPrice({super.key, required this.name});
  String name;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 50,
      height: 11,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: SizedBox(
              width: 50,
              height: 11,
              child: Stack(
                children: [
                  Positioned(
                    left: 5,
                    top: 0,
                    child: SizedBox(
                      height: 11,
                      child: Text(
                        "₹ $name",
                        style: TextStyle(
                          color: ApplicationColours.mainColor,
                          fontSize: 10,
                          fontFamily: ApplicationFont.manropeFontFamily,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 5,
                    top: 4,
                    child: Transform.rotate(
                      angle: 2.9,
                      child: Container(
                        width: 21,
                        height: 0.5,
                        color: ApplicationColours.mainColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
