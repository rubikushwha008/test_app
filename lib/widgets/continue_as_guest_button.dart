import 'package:flutter/material.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';

class ContinueAsGuestButton extends StatelessWidget {
  const ContinueAsGuestButton({super.key, this.onTapGuest});
  final void Function()? onTapGuest;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapGuest,
      child: Container(
        height: 40,
        alignment: Alignment.bottomCenter,
        margin: const EdgeInsets.symmetric(horizontal: 70, vertical: 5),
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: ApplicationColours.blackColor, width: 1),
          borderRadius: BorderRadius.circular(5),
        ),
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: 'Continue as',
            style: TextStyle(
              fontFamily: 'Your App Font Family',
              color: ApplicationColours.mainColor,
            ),
            children: [
              TextSpan(
                text: ' Guest User!',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: ApplicationColours.headingColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
