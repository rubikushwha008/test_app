import 'package:flutter/material.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';

class NoTripsWidget extends StatelessWidget {
  final String? message;
  const NoTripsWidget({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.all(16.0),
        decoration: const BoxDecoration(
          // This is where you define the rounded corners on the top left and top right
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20.0),
            topRight: Radius.circular(20.0),
          ),
          // Add color to the container decoration to apply the borderRadius effectively
          color: Colors.white,
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(15), topRight: Radius.circular(15)),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: const BoxDecoration(
              color: ApplicationColours.whiteColor,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15), topRight: Radius.circular(15)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(
                  height: 10,
                ),
                Image.asset(
                  'assets/pick_and_drop/checklocation.png',
                  height: 90,
                  width: 50,
                ),
                const SizedBox(
                  height: 10,
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: message,
                        style: const TextStyle(
                            color: ApplicationColours.blackColor,
                            fontSize: 14,
                            fontFamily: ApplicationFont.proximaNovaFontFamily,
                            overflow: TextOverflow.ellipsis),
                      ),
                      WidgetSpan(
                        child: Icon(
                          Icons.map,
                          color: Colors.blue.shade900, // Change color as needed
                          size: 20, // Change size as needed
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(
                  height: 10,
                ),
                ThemeElevatedButton(
                  buttonName: 'Continue',
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        ));
  }
}
