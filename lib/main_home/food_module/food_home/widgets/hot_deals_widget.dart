// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';
import 'package:willcartfood/main_home/food_module/food_home/widgets/rating_tag_widget.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

class HotDealsWidget extends StatelessWidget {
  final String type;
  final String displayImage;
  final double rating;
  final String showRating;
  final String restaurantName;
  final String displayAddress;
  final String cuisineTypes;
  final String isOpened;
  final String isOnline;
  String? offAmount;
  String? offAmountUpto;
  String? fromTime;
  String? toTime;
  final String note;
  final Function()? onTap;
  HotDealsWidget(
      {super.key,
      this.fromTime,
      this.toTime,
      this.offAmount,
      this.offAmountUpto,
      required this.type,
      required this.displayImage,
      required this.rating,
      required this.showRating,
      required this.restaurantName,
      required this.displayAddress,
      required this.cuisineTypes,
      required this.isOpened,
      required this.isOnline,
      required this.onTap,
      required this.note});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(
                left: 8.0, right: 5.0, top: 5.0, bottom: 5.0),
            child: Container(
              width: type == 'hot' ? 152 : 250,
              decoration: BoxDecoration(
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
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6.0, vertical: 5.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ColorFiltered(
                      colorFilter: isOnline == '0' || isOpened == 'Closed'
                          ? const ColorFilter.mode(
                              Color(0xfff1f1f1),
                              BlendMode.modulate,
                            )
                          : const ColorFilter.mode(
                              Colors.white,
                              BlendMode.modulate,
                            ),
                      child: Stack(
                        children: [
                          SizedBox(
                            height: type == 'hot' ? 88 : 150,
                            width: type == 'hot' ? 152 : 250,
                            child: ClipRRect(
                                borderRadius: BorderRadius.circular(10.0),
                                child: NetworkImageWidget(
                                  image: displayImage,
                                  width: type == 'hot' ? 152 : 250,
                                )),
                          ),
                          if (double.parse(rating.toString()) != 0.0 &&
                              showRating == 'yes')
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
                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: CommonProximaNovaTextWidget(
                        text: restaurantName,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        maxLines: 1,
                        color: isOnline == '0' || isOpened == 'Closed'
                            ? Colors.grey
                            : ApplicationColours.headingColor,
                        textOverflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Transform.translate(
                              offset: const Offset(0, 2),
                              child:
                                  SvgPicture.asset(SVGAssetsImages.blackPin)),
                          3.pw,
                          Expanded(
                            child: CommonProximaNovaTextWidget(
                              text: displayAddress,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              maxLines: 2,
                              textOverflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Flexible(
                    //   child: CommonProximaNovaTextWidget(
                    //     text: cuisineTypes,
                    //     fontSize: 9,
                    //     fontWeight: FontWeight.w600,
                    //     color: const Color(0xff626262),
                    //     maxLines: 1,
                    //     textOverflow: TextOverflow.ellipsis,
                    //   ),
                    // ),
                    if (type == 'nearby')
                      Column(
                        children: [
                          if (fromTime != '' && toTime != '')
                            Padding(
                              padding: const EdgeInsets.only(top: 6.0),
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    "assets/svg/time.svg",
                                    height: 14,
                                    width: 14,
                                    colorFilter: ColorFilter.mode(
                                        ApplicationColours.mainColor,
                                        BlendMode.srcIn),
                                  ),
                                  const SizedBox(
                                    width: 3,
                                  ),
                                  if (fromTime != '')
                                    CommonProximaNovaTextWidget(
                                      text: fromTime!,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      maxLines: 1,
                                      textOverflow: TextOverflow.ellipsis,
                                    ),
                                  if (toTime != '')
                                    CommonProximaNovaTextWidget(
                                      text: '-$toTime',
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      maxLines: 1,
                                      textOverflow: TextOverflow.ellipsis,
                                    )
                                  // Text(
                                  //   '${ordersCount!.toString()} Orders',
                                  //   style: const TextStyle(
                                  //     color: Color(0xFF616161),
                                  //     fontSize: 13,
                                  //     fontFamily: '',
                                  //     fontWeight: FontWeight.w400,
                                  //   ),
                                  // ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Row(
                        children: [
                          Image.asset(
                            'assets/images/discount.png',
                            width: 35,
                            height: 35,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (int.parse(offAmount.toString()) > 0 &&
                                  int.parse(offAmountUpto.toString()) > 0)
                                Text(
                                  '$offAmount% OFF',
                                  style: const TextStyle(
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16),
                                ),
                              if (int.parse(offAmount.toString()) > 0 &&
                                  int.parse(offAmountUpto.toString()) > 0)
                                Text(
                                  'UPTO ₹ $offAmountUpto',
                                  style: const TextStyle(
                                      color: ApplicationColours.blackColor,
                                      fontSize: 10),
                                ),
                            ],
                          )
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 3.0),
                      child: CommonProximaNovaTextWidget(
                        text: note,
                        fontSize: 14,
                        maxLines: 2,
                        fontWeight: FontWeight.bold,
                        textOverflow: TextOverflow.ellipsis,
                        color: ApplicationColours.mainColor,
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
          if (isOnline == '0' || isOpened == 'Closed')
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.5),
                  borderRadius:
                      BorderRadius.circular(10), // match your card radius
                ),
              ),
            ),
        ],
      ),
    );
  }
}
