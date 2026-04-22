import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';
import 'package:willcartfood/main_home/food_module/food_home/widgets/rating_tag_widget.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

import '../../../../utility/constant/application_colours.dart';

class BestSellingWidget extends StatelessWidget {
  final String displayImage;
  final double rating;
  final String restaurantName;
  final String displayAddress;
  final String cuisineTypes;
  final String isOpened;
  final String isOnline;
  final Function()? onTap;
  const BestSellingWidget(
      {super.key,
      required this.displayImage,
      required this.rating,
      required this.restaurantName,
      required this.displayAddress,
      required this.cuisineTypes,
      required this.isOpened,
      required this.isOnline,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    final mqSize = MediaQuery.sizeOf(context);
    return InkWell(
      overlayColor:
          MaterialStateColor.resolveWith((states) => Colors.transparent),
      onTap: onTap,
      child: Column(
        // mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ColorFiltered(
            colorFilter: (isOnline == '0' || isOpened == 'Closed')
                // ?
                ? const ColorFilter.mode(
                    Color(0xfff1f1f1),
                    BlendMode.modulate,
                  )
                : const ColorFilter.mode(
                    Colors.white,
                    BlendMode.modulate,
                  ),
            // : const ColorFilter.mode(
            //     Colors.transparent,
            //     BlendMode.saturation,
            //   ),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10.0),
                  child: NetworkImageWidget(
                    image: displayImage,
                    height: 100,
                    width: double.infinity,
                  ),
                ),
                if (double.parse(rating.toString()) != 0.0)
                  Positioned(
                    top: 10,
                    right: -5,
                    child: RatingCardWidget(
                      rating: rating,
                    ),
                  ),
              ],
            ),
          ),
          3.ph, // Add spacing between image and text
          Flexible(
            child: CommonProximaNovaTextWidget(
              text: restaurantName,
              fontSize: 13,
              fontWeight: FontWeight.w700,
              maxLines: 1,
              color: isOnline == '0' || isOpened == 'Closed'
                  ? Colors.grey
                  : ApplicationColours.mainColor,
              textOverflow: TextOverflow.ellipsis,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Transform.translate(
                    offset: const Offset(0, 2),
                    child: SvgPicture.asset(SVGAssetsImages.blackPin)),
                3.pw,
                Expanded(
                  child: CommonProximaNovaTextWidget(
                    text: displayAddress,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff4E4E4E),
                    maxLines: 1,
                    textOverflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Flexible(
            child: CommonProximaNovaTextWidget(
              text: cuisineTypes,
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: const Color(0xff626262),
              maxLines: 1,
              textOverflow: TextOverflow.ellipsis,
            ),
          )
          // Flexible(
          //   child: Padding(
          //     padding: const EdgeInsets.symmetric(horizontal: 10),
          //     child: CommonProximaNovaTextWidget(
          //       text: '    $cuisineTypes',
          //       fontSize: 9,
          //       fontWeight: FontWeight.w600,
          //       maxLines: 1,
          //       textOverflow: TextOverflow.ellipsis,
          //     ),
          //   ),
          // ),
        ],
      ),
    );
    ;
  }
}
