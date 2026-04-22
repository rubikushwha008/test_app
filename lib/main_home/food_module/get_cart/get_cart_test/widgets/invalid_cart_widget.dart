import 'package:flutter/material.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/screen/restaurant_view.dart';
import 'package:willcartfood/main_home/food_module/get_cart/cart_hold_values.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

class InvalidCartWidget extends StatelessWidget {
  final String message;
  const InvalidCartWidget({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        backgroundColor: ApplicationColours.mainColor,
        title: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            15.ph,
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                15.pw,
                InkWell(
                  onTap: () {
                    if (CartTempHoldValues.seoUrl == "") {
                      Navigator.pop(context);
                    } else {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => RestaurantViewScreen(
                                  arguments: CartTempHoldValues.seoUrl)));
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        color: const Color(0xffECECEC),
                        borderRadius: BorderRadius.circular(6)),
                    height: 30,
                    width: 30,
                    child: const Icon(
                      Icons.chevron_left,
                      color: ApplicationColours.darkColor,
                    ),
                  ),
                ),
                8.pw,
                const Text(
                  'Get Cart',
                  style: TextStyle(
                    color: ApplicationColours.whiteColor,
                    fontSize: 16,
                    fontFamily: ApplicationFont.manropeFontFamily,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            15.ph,
          ],
        ),
      ),
      backgroundColor: ApplicationColours.whiteColor,
      body: Center(
        child: SingleChildScrollView(
            child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset('assets/myaccounts/empty_cart.png'),
              14.ph,
              Text(
                message,
                style: const TextStyle(
                  color: ApplicationColours.darkColor,
                  fontSize: 16,
                  fontFamily: ApplicationFont.manropeFontFamily,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        )),
      ),
    );
  }
}
