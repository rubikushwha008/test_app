// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/bounce_animation_widget.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

import '../../common_food/Widgets/network_image.dart';

class HMCategoriesWidget extends StatelessWidget {
  final String imageUrl;
  final String categoriName;
  final Function()? onTapCat;

  const HMCategoriesWidget({
    super.key,
    required this.imageUrl,
    required this.categoriName,
    this.onTapCat,
  });

  @override
  Widget build(BuildContext context) {
    return BouncingWidget(
      add: true,
      child: InkWell(
        overlayColor:
            MaterialStateColor.resolveWith((states) => Colors.transparent),
        onTap: onTapCat,
        child: SizedBox(
          width: 80, // FIXED width for all grid items
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment:
                CrossAxisAlignment.center, // ensures image stays centered
            children: [
              ClipOval(
                child: NetworkImageWidget(
                  image: imageUrl,
                  width: 65,
                  height: 65,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HMMoreCategoriesWidget extends StatelessWidget {
  final Function()? onTapMore;
  HMMoreCategoriesWidget({
    super.key,
    this.onTapMore,
  });

  @override
  Widget build(BuildContext context) {
    return BouncingWidget(
      add: true,
      child: InkWell(
        overlayColor:
            MaterialStateColor.resolveWith((states) => Colors.transparent),
        onTap: onTapMore,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 33,
              backgroundColor: Colors.grey.shade100,
              child: Image.asset('assets/images/all.png', height: 30),
            ),
          ],
        ),
      ),
    );
  }
}
