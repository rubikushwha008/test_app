import 'package:flutter/material.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

import '../../../../../widgets/common_text_widget.dart';
import '../../../utility/constant/application_colours.dart';

class CommonBoxTripButtonWidget extends StatelessWidget {
  final String title;
  final String image;
  final Function() onTap;
  final String? selected;
  const CommonBoxTripButtonWidget(
      {super.key,
      required this.title,
      required this.image,
      required this.onTap,
      this.selected = ''});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 15),
          padding: EdgeInsets.symmetric(
              vertical: title == 'Coupons' ? 11 : 8, horizontal: 15),
          decoration: selected == title
              ? BoxDecoration(
                  border: Border.all(color: Colors.black),
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8))
              : BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(8.0), // Same as Card's shape
                  color: Colors.white,
                  boxShadow: const [
                    BoxShadow(
                      color: ApplicationColours.shadowColor,
                      blurRadius: 4,
                      offset: Offset(0, 0),
                      spreadRadius: 0,
                    )
                  ],
                ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                image,
                width: 18,
                height: 18,
              ),
              5.pw,
              CommonProximaNovaTextWidget(
                text: title,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
              const Spacer(),
              const Icon(
                Icons.arrow_forward_ios,
                size: 15,
              )
            ],
          )),
    );
  }
}
