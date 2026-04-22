import 'package:flutter/material.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';

class AddButtonWidget extends StatelessWidget {
  final Function()? onPressed;
  const AddButtonWidget({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      child: MaterialButton(
        onPressed: onPressed,
        height: 30,
        minWidth: 80,
        elevation: 0,
        shape: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(
            color: ApplicationColours.mainColor,
          ),
        ),
        // Set highlightColor to transparent
        color: ApplicationColours.whiteColor,
        child: Center(
            child: Text(
          'ADD',
          style: TextStyle(
            color: ApplicationColours.mainColor,
            fontSize: 12,
            fontFamily: ApplicationFont.manropeFontFamily,
            fontWeight: FontWeight.w600,
          ),
        )),
      ),
    );
  }
}
