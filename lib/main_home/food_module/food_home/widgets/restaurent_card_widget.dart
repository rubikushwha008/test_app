import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';
import 'package:willcartfood/main_home/food_module/food_home/widgets/rating_tag_widget.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

// ignore: must_be_immutable
class RestaurantDataWidget extends StatelessWidget {
  final void Function()? onTap;
  String? displayImage;
  String? restaurantName;
  String? cuisineTypes;
  String? rating;
  String? offAmount;
  String? offAmountUpto;
  // String? distance;
  String? locationName;
  String? fromTime;
  String? toTime;
  String? minDeliveryTime;
  String? displayAddress;
  String? nextAvailability;
  String? ordersCount;
  String? isOpened;
  String isOnline;

  RestaurantDataWidget(
      {super.key,
      this.onTap,
      this.displayImage,
      this.restaurantName,
      this.cuisineTypes,
      this.rating,
      this.offAmount,
      this.offAmountUpto,
      // this.distance,
      this.locationName,
      this.fromTime,
      this.toTime,
      this.minDeliveryTime,
      this.displayAddress,
      this.nextAvailability,
      this.ordersCount,
      this.isOpened,
      required this.isOnline});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        overlayColor:
            MaterialStateColor.resolveWith((states) => Colors.transparent),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0), // Same as Card's shape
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
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ColorFiltered(
                colorFilter: isOnline == '0' || isOpened == 'Closed'
                    ? const ColorFilter.mode(
                        Color(0xfff1f1f1),
                        BlendMode.modulate,
                      )
                    // : const ColorFilter.mode(
                    //     Colors.transparent,
                    //     BlendMode.saturation,
                    //   )
                    : const ColorFilter.mode(
                        Colors.white,
                        BlendMode.modulate,
                      ),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: SizedBox(
                        height: 140,
                        width: 130,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            NetworkImageWidget(
                              image: displayImage!,
                              height: 120,
                              width: double.infinity,
                            ),
                            Container(
                                color: Colors.black.withOpacity(
                                    0.25) // Adjust the grey color as needed
                                ),
                          ],
                        ),
                      ),
                    ),
                    if (double.parse(rating!) != 0.0)
                      Positioned(
                        top: 18,
                        right: -4,
                        child: RatingCardWidget(
                          rating: double.parse(rating!),
                        ),
                      ),
                    if (int.parse(offAmount.toString()) > 0 &&
                        int.parse(offAmountUpto.toString()) > 0)
                      Positioned(
                        bottom: 25,
                        left: 8,
                        child: Text(
                          '$offAmount% OFF',
                          style: const TextStyle(
                              color: ApplicationColours.whiteColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 16),
                        ),
                      ),
                    if (int.parse(offAmount.toString()) > 0 &&
                        int.parse(offAmountUpto.toString()) > 0)
                      Positioned(
                        bottom: 10,
                        left: 8,
                        child: Text(
                          'UPTO ₹ $offAmountUpto',
                          style: const TextStyle(
                              color: ApplicationColours.whiteColor,
                              fontSize: 10),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(
                width: 5,
              ),
              Expanded(
                //flex: 4,
                child: Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CommonProximaNovaTextWidget(
                          text: restaurantName!,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          maxLines: 2,
                          textOverflow: TextOverflow.ellipsis,
                          color: isOnline == '0' || isOpened == 'Closed'
                              ? Colors.grey
                              : ApplicationColours.headingColor),
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: CommonProximaNovaTextWidget(
                          text: displayAddress!,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          maxLines: 3,
                          textOverflow: TextOverflow.ellipsis,
                        ),
                      ),

                      // Row(
                      //   children: [
                      //     Container(
                      //       width: 12,
                      //       height: 12,
                      //       decoration:  ShapeDecoration(
                      //         color: ApplicationColours.blackColor,
                      //         shape: OvalBorder(),
                      //       ),
                      //       child:  Icon(
                      //         Icons.star,
                      //         color: ApplicationColours.whiteColor,
                      //         size: 12,
                      //       ),
                      //     ),
                      //     const SizedBox(
                      //       width: 4,
                      //     ),
                      //     Text(
                      //       rating.toString(),
                      //       style: const TextStyle(
                      //         color: Color(0xFF616161),
                      //         fontSize: 12,
                      //         fontFamily: '',
                      //         fontWeight: FontWeight.w500,
                      //       ),
                      //     ),
                      //     SizedBox(
                      //       width: 5,),
                      //     Container(
                      //       height: 15,
                      //       width: 1,
                      //       color: Color(0xFF616161),
                      //     ),
                      //    SizedBox(width: 5,),

                      //     // Text(
                      //     //   " | ",
                      //     //   style: const TextStyle(
                      //     //     color: Color(0xFF616161),
                      //     //     fontSize: 13,
                      //     //     fontFamily: TrimmitThemeData
                      //     //         .manropeFontFamily,
                      //     //     fontWeight: FontWeight.w500,
                      //     //   ),
                      //     // ),
                      //     // Padding(
                      //     //     padding: const EdgeInsets.all(2),
                      //     //     child: Container(
                      //     //       width: 7,
                      //     //       height: 7,
                      //     //       decoration:
                      //     //           const ShapeDecoration(
                      //     //         color: Color.fromARGB(
                      //     //             255, 175, 175, 175),
                      //     //         shape: OvalBorder(),
                      //     //       ),
                      //     //     )),
                      //     Text(
                      //       distance.toString(),
                      //       style: const TextStyle(
                      //         color: Color(0xFF616161),
                      //         fontSize: 13,
                      //         fontFamily: '',
                      //         fontWeight: FontWeight.w500,
                      //       ),
                      //     ),
                      //     Container(
                      //       height: 15,
                      //       width: 1,
                      //       color: Color(0xFF616161),
                      //     ),
                      //     Text(
                      //       minDeliveryTime!.toString() + " Mins",
                      //       style: const TextStyle(
                      //         color: Color(0xFF616161),
                      //         fontSize: 13,
                      //         fontFamily: '',
                      //         fontWeight: FontWeight.w500,
                      //       ),
                      //     ),
                      //     // Padding(
                      //     //     padding:
                      //     //         const EdgeInsets
                      //     //             .all(2),
                      //     //     child:
                      //     //         Container(
                      //     //       width: 4,
                      //     //       height: 4,
                      //     //       decoration:
                      //     //           const ShapeDecoration(
                      //     //         color: Color(
                      //     //             0xFF616161),
                      //     //         shape:
                      //     //             OvalBorder(),
                      //     //       ),
                      //     //     )),
                      //     // Text(
                      //     //   nearByRestList[
                      //     //           index]
                      //     //       .distance
                      //     //       .toString(),
                      //     //   style:
                      //     //       const TextStyle(
                      //     //     color: Color(
                      //     //         0xFF616161),
                      //     //     fontSize: 12,
                      //     //     fontFamily:
                      //     //         TrimmitThemeData
                      //     //             .manropeFontFamily,
                      //     //     fontWeight:
                      //     //         FontWeight
                      //     //             .w500,
                      //     //   ),
                      //     // ),
                      //   ],
                      // ),
                      // Padding(
                      //   padding: const EdgeInsets.symmetric(vertical: 4),
                      //   child: Row(
                      //     children: [
                      //       Container(
                      //         width: 12,
                      //         height: 13,
                      //         decoration:  ShapeDecoration(
                      //           color: ApplicationColours.blackColor,
                      //           shape: OvalBorder(),
                      //         ),
                      //         child:  Icon(
                      //           Icons.location_on,
                      //           color: ApplicationColours.whiteColor,
                      //           size: 8,
                      //         ),
                      //       ),
                      //       const SizedBox(
                      //         width: 4,
                      //       ),
                      //       Expanded(
                      //         //width: 180,
                      //         child: Text(
                      //           displayAddress.toString(),
                      //           maxLines: 1,
                      //           style: TextStyle(
                      //               color: Color(0xFF616161),
                      //               fontSize: 12,
                      //               fontFamily: '',
                      //               fontWeight: FontWeight.w400,
                      //               overflow: TextOverflow.ellipsis),
                      //         ),
                      //       )
                      //     ],
                      //   ),
                      // ),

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
                                  text: '-$toTime!',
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
                      8.ph,
                      (cuisineTypes == "")
                          ? const SizedBox.shrink()
                          : Padding(
                              padding: const EdgeInsets.only(bottom: 3),
                              child: CommonProximaNovaTextWidget(
                                text: cuisineTypes!,
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                maxLines: 1,
                                textOverflow: TextOverflow.ellipsis,
                              ),
                            ),
                      // Container(
                      //   height: 1,
                      //   width: double.infinity,
                      //   color: Colors.grey.shade200,
                      // ),
                      // Row(
                      //   children: [
                      //     Icon(
                      //       Icons.access_time_rounded,
                      //       color: nextAvailability == ""
                      //           ? Colors.grey
                      //           : isOpened == "Open"
                      //               ? Color.fromARGB(255, 250, 175, 242)
                      //               : ApplicationColours.blackColor,
                      //       size: 15,
                      //     ),
                      //     // Container(
                      //     //   width: 12,
                      //     //   height: 12,
                      //     //   decoration:
                      //     //       const ShapeDecoration(
                      //     //     color: TrimmitThemeData
                      //     //         .mainColor,
                      //     //     shape:
                      //     //         OvalBorder(),
                      //     //   ),
                      //     //   child:
                      //     // ),
                      //     const SizedBox(
                      //       width: 3,
                      //     ),

                      //     nextAvailability == ""
                      //         ? Text(
                      //             "Closed",
                      //             // '${state.restaurantsList![index].fromTime!.toString()}  - ${state.restaurantsList![index].toTime!.toString()}',
                      //             style: const TextStyle(
                      //               color: Colors.grey,
                      //               fontSize: 13,
                      //               fontFamily: '',
                      //               fontWeight: FontWeight.w400,
                      //             ),
                      //           )
                      //         : Text(
                      //             isOpened == "Open"
                      //                 ? "Closes at $nextAvailability"
                      //                 : "Opens at $nextAvailability",
                      //             // '${state.restaurantsList![index].fromTime!.toString()}  - ${state.restaurantsList![index].toTime!.toString()}',
                      //             style: TextStyle(
                      //               color: isOpened == "Open"
                      //                   ? Color.fromARGB(255, 250, 175, 242)
                      //                   : ApplicationColours.blackColor,
                      //               fontSize: 13,
                      //               fontFamily: '',
                      //               fontWeight: FontWeight.w500,
                      //             ),
                      //           ),

                      //     // Text(
                      //     //   '${nearByRestList[index].fromTime} - ${nearByRestList[index].toTime}',
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
