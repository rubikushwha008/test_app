import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';

class ThemeToast {
  static Future<void> successToast(String msg) async {
    await Fluttertoast.showToast(
      msg: msg,
      gravity: ToastGravity.CENTER,
      backgroundColor: ApplicationColours.blackColor,
    );
  }

  static Future<void> errorToast(String msg) async {
    await Fluttertoast.showToast(
      msg: msg,
      gravity: ToastGravity.CENTER,
      backgroundColor: Colors.red,
    );
  }
}
