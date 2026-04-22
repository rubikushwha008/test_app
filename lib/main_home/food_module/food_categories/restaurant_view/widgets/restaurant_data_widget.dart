import 'package:flutter/material.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/restaurant_coupons_model.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/model/restaurant_model.dart';
import 'package:willcartfood/main_home/food_module/restaurant_jobs/screens/restaurant_job_screen.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';

class AddressWidget extends StatelessWidget {
  final ResData addressData;
  final String address;
  const AddressWidget(
      {super.key, required this.addressData, required this.address});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            left: 15,
            right: 25,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    10.ph,
                    Text(
                      addressData.restaurantName,
                      style: TextStyle(
                        color: ApplicationColours.headingColor,
                        fontSize: 16,
                        fontFamily: ApplicationFont.manropeFontFamily,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (addressData.rating != '0.0')
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.star,
                              color: ApplicationColours.orangeColor,
                              size: 14,
                            ),
                            const SizedBox(
                              width: 4,
                            ),
                            Text(
                              addressData.rating,
                              style: const TextStyle(
                                color: Color(0xFF616161),
                                fontSize: 13,
                                fontFamily: ApplicationFont.manropeFontFamily,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(
                              width: 4,
                            ),
                            if (addressData.numOfRatings != 0)
                              Text(
                                '( ${addressData.numOfRatings.toString()} ratings )',
                                style: const TextStyle(
                                  color: Color(0xFF616161),
                                  fontSize: 13,
                                  fontFamily: ApplicationFont.manropeFontFamily,
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                          ],
                        ),
                      ),
                    // if (addressData.cuisineTypes != '')
                    //   SizedBox(
                    //     // width: 144,
                    //     child: Text(
                    //       addressData.cuisineTypes,
                    //       style: const TextStyle(
                    //         color: Color(0xFF3A3A3A),
                    //         fontSize: 10,
                    //         fontFamily: ApplicationFont.manropeFontFamily,
                    //         fontWeight: FontWeight.w300,
                    //         height: 1.5,
                    //       ),
                    //       maxLines: 2,
                    //       overflow: TextOverflow.ellipsis,
                    //     ),
                    //   )
                  ],
                ),
              ),
              // const Spacer(),
              // addressData.job.toString() == '1'
              //     ? InkWell(
              //         onTap: () {
              //           var restaurantData = addressData;
              //           Map argsData = {
              //             "id": restaurantData.id,
              //             "address": restaurantData.displayAddress,
              //             "ratting": restaurantData.rating,
              //             "restaurantName": restaurantData.restaurantName,
              //             "fromTime": restaurantData.fromTime,
              //             "toTime": restaurantData.toTime
              //           };
              //           argsData["res_id"] = restaurantData.id;
              //           Navigator.push(
              //               context,
              //               MaterialPageRoute(
              //                   builder: (context) =>
              //                       RestaurantJobScreen(args: argsData)));
              //         },
              //         child: const Image(
              //           image: AssetImage(
              //             'assets/home_page/Now Hiring.png',
              //           ),
              //           width: 60,
              //           height: 57.69,
              //         ),
              //       )
              //     : const SizedBox.shrink()
            ],
          ),
        ),
        const Divider(),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              width: 15,
            ),
            Image.asset(
              'assets/home_page/Group 1428.png',
              height: 35,
            ),
            const SizedBox(
              width: 8,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 150,
                    child: Text(
                      addressData.restaurantName,
                      style: const TextStyle(
                        color: Color(0xFF3A3A3A),
                        fontSize: 12,
                        fontFamily: ApplicationFont.manropeFontFamily,
                        fontWeight: FontWeight.normal,
                      ),
                      maxLines: 1,
                    ),
                  ),
                  11.ph,
                  Text(
                    address,
                    maxLines: 3,
                    style: const TextStyle(
                      color: Color(0xFF3A3A3A),
                      fontSize: 12,
                      fontFamily: ApplicationFont.manropeFontFamily,
                      fontWeight: FontWeight.normal,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            )
          ],
        ),
        const Divider(),
        // 8.ph,
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/home_page/delivery boy.png',
                height: 13.78,
                width: 16.09,
              ),
              const SizedBox(
                width: 5,
              ),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: addressData.distance,
                      style: const TextStyle(
                        color: Color(0xFF3A3A3A),
                        fontSize: 10,
                        fontFamily: ApplicationFont.manropeFontFamily,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        5.ph
      ],
    );
  }
}

class AddressShimmer extends StatelessWidget {
  const AddressShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 15, right: 25),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  2.ph,
                  buildSimmer1(height: 22, width: 136),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: buildSimmer1(height: 16, width: 118),
                  ),
                  buildSimmer1(height: 14, width: 144),
                ],
              ),
              const Spacer(),
            ],
          ),
        ),
        const Divider(),
        Row(
          children: [
            const SizedBox(
              width: 15,
            ),
            Image.asset(
              'assets/home_page/Group 1428.png',
              height: 35,
            ),
            const SizedBox(
              width: 8,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                buildSimmer1(
                  height: 16,
                  width: 106.69,
                ),
                11.ph,
                buildSimmer1(
                  width: 161,
                  height: 16.69,
                ),
              ],
            )
          ],
        ),
        const Divider(),
        8.ph,
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
          ),
          child: buildSimmer1(
            width: 121,
            height: 14.69,
          ),
        ),
        // 13.ph
      ],
    );
  }
}

class RestaurantCategoryWidget extends StatelessWidget {
  final String categoryValue;
  final void Function()? onTap;
  final String assetPath;
  final String title;
  const RestaurantCategoryWidget(
      {super.key,
      required this.categoryValue,
      required this.onTap,
      required this.title,
      required this.assetPath});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            border: Border.all(
              color: categoryValue == 'yes'
                  ? ApplicationColours.mainColor
                  : const Color.fromARGB(255, 216, 216, 216),
            ),
            borderRadius: BorderRadius.circular(8)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 8),
          child: Row(
            children: [
              CategoryImage(value: categoryValue, assetPath: assetPath),
              const SizedBox(
                width: 7,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 106,
                    child: Text(
                      title,
                      style: TextStyle(
                        color: categoryValue == 'yes'
                            ? ApplicationColours.mainColor
                            : const Color.fromARGB(255, 216, 216, 216),
                        fontSize: 11,
                        fontFamily: ApplicationFont.manropeFontFamily,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title == "Catering Available"
                            ? "View Packages "
                            : 'View Packages $categoryValue',
                        style: TextStyle(
                          color: categoryValue == 'yes'
                              ? ApplicationColours.mainColor
                              : const Color.fromARGB(255, 216, 216, 216),
                          fontSize: 6,
                          fontFamily: ApplicationFont.manropeFontFamily,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Visibility(
                        visible: title == "Catering Available",
                        child: Icon(
                          Icons.keyboard_arrow_right,
                          color: categoryValue == 'yes'
                              ? ApplicationColours.mainColor
                              : const Color.fromARGB(255, 216, 216, 216),
                          size: 9,
                        ),
                      ),
                    ],
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryImage extends StatelessWidget {
  final String assetPath;
  final String value;
  const CategoryImage(
      {super.key, required this.assetPath, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Visibility(
          visible: value == 'yes',
          child: Image.asset(
            assetPath,
            height: 30,
            width: 30,
            filterQuality: FilterQuality.low,
          ),
        ),
        Visibility(
          visible: value == 'no',
          child: Container(
            foregroundDecoration: const BoxDecoration(
              color: Colors.grey,
              backgroundBlendMode: BlendMode.color,
            ),
            child: Image.asset(
              assetPath,
              height: 30,
              width: 30,
              filterQuality: FilterQuality.low,
            ),
          ),
        )
      ],
    );
  }
}

class RestaurantCouponsWidegt extends StatelessWidget {
  final int currentPageIndex;
  final RestaurantCoupons couponData;
  final void Function(int)? onChanged;
  const RestaurantCouponsWidegt(
      {super.key,
      required this.currentPageIndex,
      required this.couponData,
      required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xffD9D9D9), width: 1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                    width: 240,
                    height: 36,
                    child: PageView.builder(
                      itemCount: couponData.data.length,
                      onPageChanged: onChanged,
                      itemBuilder: (context, index) {
                        return Row(
                          children: [
                            Image.asset(
                              'assets/home_page/gift 1.png',
                              height: 30,
                              width: 30,
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    couponData.data[index].title,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    'CODE: ${couponData.data[index].couponCode}',
                                    style: const TextStyle(
                                        fontSize: 8, height: 1.5),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    )),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${currentPageIndex + 1}/${couponData.data.length}',
                      style: const TextStyle(fontSize: 10, height: 1.5),
                    ),
                    const SizedBox(
                      height: 2,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (int i = 0; i < couponData.data.length; i++) ...[
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: Container(
                              height: i == currentPageIndex ? 7 : 6,
                              width: i == currentPageIndex ? 7 : 6,
                              decoration: BoxDecoration(
                                  color: i == currentPageIndex
                                      ? ApplicationColours.mainColor
                                      : const Color(0xffe0e0e0),
                                  borderRadius: BorderRadius.circular(15)),
                            ),
                          ),
                        ]
                      ],
                    )
                  ],
                )
              ],
            )),
      ),
    );
  }
}
