import 'package:flutter/material.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';
import 'package:willcartfood/main_home/food_module/food_common_widgets/add_button_widget.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

class DishesViewCardWidget extends StatelessWidget {
  final void Function()? onTapOnCard;
  final String itemName;
  final String restaurantName;
  final String itemAvailable;
  final String description;
  final String timings;
  final String noOfOrders;
  final String rating;
  final String crossredPrice;
  final String price;
  final String serves, image, foodType;

  const DishesViewCardWidget(
      {super.key,
      required this.image,
      required this.itemAvailable,
      required this.description,
      required this.itemName,
      required this.restaurantName,
      required this.timings,
      required this.noOfOrders,
      required this.rating,
      required this.crossredPrice,
      required this.price,
      required this.serves,
      required this.foodType,
      this.onTapOnCard});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Colors.white,
          boxShadow: const [
            BoxShadow(
              offset: Offset(0, 0),
              blurRadius: 2,
              color: Color.fromARGB(32, 0, 0, 0),
            )
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    foodType == 'Non Veg'
                        ? 'assets/images/nonveg.png'
                        : 'assets/images/veg.png',
                    height: 10,
                  ),
                  3.ph,
                  Text(
                    itemName,
                    maxLines: 2,
                    style: const TextStyle(
                      overflow: TextOverflow.ellipsis,
                      fontSize: 13,
                      fontFamily: ApplicationFont.manropeFontFamily,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  3.ph,
                  Text(
                    restaurantName,
                    style: TextStyle(
                        fontSize: 12,
                        fontFamily: ApplicationFont.manropeFontFamily,
                        color: ApplicationColours.mainColor,
                        fontWeight: FontWeight.bold),
                  ),
                  3.ph,
                  Row(children: [
                    Text(
                      "₹$price",
                      style: TextStyle(
                        fontSize: 16,
                        color: ApplicationColours.headingColor,
                        fontWeight: FontWeight.bold,
                        fontFamily: ApplicationFont.manropeFontFamily,
                      ),
                    ),
                    13.pw,
                    Text(
                      "₹$crossredPrice",
                      style: const TextStyle(
                          fontSize: 15,
                          fontFamily: ApplicationFont.manropeFontFamily,
                          fontWeight: FontWeight.w400,
                          decoration: TextDecoration.lineThrough),
                    ),
                  ]),
                  Row(
                    children: [
                      rating == "0"
                          ? const SizedBox.shrink()
                          : Icon(
                              Icons.stars,
                              color: ApplicationColours.orangeColor,
                              size: 16,
                            ),
                      rating == "0" ? const SizedBox.shrink() : 2.pw,
                      rating == "0"
                          ? const SizedBox.shrink()
                          : Text(
                              rating,
                              style: TextStyle(
                                  fontSize: 14,
                                  color: ApplicationColours.orangeColor,
                                  fontFamily: ApplicationFont.manropeFontFamily,
                                  fontWeight: FontWeight.w500),
                            ),
                      rating == "0" ? const SizedBox.shrink() : 2.pw,
                      noOfOrders == "0"
                          ? const SizedBox.shrink()
                          : Icon(
                              Icons.note,
                              color: ApplicationColours.mainColor,
                              size: 16,
                            ),
                      noOfOrders == "0" ? const SizedBox.shrink() : 1.pw,
                      noOfOrders == "0"
                          ? const SizedBox.shrink()
                          : Text(
                              "$noOfOrders Orders",
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                                fontFamily: ApplicationFont.manropeFontFamily,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ],
                  ),
                  3.ph,
                  SizedBox(
                    width: 160,
                    child: Text(
                      description,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: TextStyle(
                        fontSize: 12,
                        color: ApplicationColours.lightGrey,
                        fontFamily: ApplicationFont.manropeFontFamily,
                      ),
                    ),
                  ),
                  8.ph,
                  itemAvailable != "Sold Out"
                      ? AddButtonWidget(onPressed: onTapOnCard)
                      : const Text(
                          "Currently Not Available",
                          style: TextStyle(color: Colors.red),
                        ),
                ],
              ),
            ),
            SizedBox(
              height: 135,
              width: 125,
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: NetworkImageWidget(image: image)),
            ),
          ],
        ),
      ),
    );
  }
}
