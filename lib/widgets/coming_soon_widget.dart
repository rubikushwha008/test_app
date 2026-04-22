import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

class ComingSoonImageWidget extends StatelessWidget {
  final String image, title, message;
  const ComingSoonImageWidget(
      {super.key,
      required this.image,
      required this.title,
      required this.message});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
              child: image != ''
                  ? NetworkImageWidget(image: image, height: 230)
                  : Image.asset('assets/images/comingsoon.png', height: 230)),
          10.ph,
          CommonProximaNovaTextWidget(
            text: title != '' ? title : "WE ARE COMMING SOON...",
            color: const Color(0xffFF5C00),
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          10.ph,
          message != ''
              ? HtmlWidget(message)
              : const CommonProximaNovaTextWidget(
                  textAlign: TextAlign.center,
                  text:
                      "Present we are not there at Location. Soon we will be in your Location",
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                )
        ],
      ),
    );
  }
}
