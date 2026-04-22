import 'package:flutter/material.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';

mixin FlutterToast {
  static show(BuildContext context, String message) {
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Center(
          child: Text(
            message,
            style: const TextStyle(
              color: ApplicationColours.whiteColor,
              fontSize: 14,
              fontFamily: ApplicationFont.manropeFontFamily,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        backgroundColor: ApplicationColours.darkColor,
        elevation: 8.0,
        padding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 15,
        ),
        margin: const EdgeInsets.symmetric(
          horizontal: 40,
          vertical: 15,
        ),
      ),
    );
  }
}
