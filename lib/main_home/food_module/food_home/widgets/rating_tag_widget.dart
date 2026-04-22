import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';

class RatingCardWidget extends StatelessWidget {
  final double rating;
  const RatingCardWidget({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.red,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(3), bottomLeft: Radius.circular(3)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 3.0, vertical: 3.0),
        child: RichText(
          text: TextSpan(
            children: [
              const WidgetSpan(
                child: Icon(
                  Icons.star,
                  size: 12,
                  color: Colors.white,
                ),
              ),
              TextSpan(
                  text: rating.toString(),
                  style: TextStyle(
                    color: ApplicationColours.whiteColor,
                    fontSize: 10,
                    height: 1.2, // Adjust line height as needed
                    fontFamily: 'ProximaNova',
                    fontWeight: FontWeight.w500,
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
