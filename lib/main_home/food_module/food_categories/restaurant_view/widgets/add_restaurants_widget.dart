import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/add_to_cart/AddToCart_cubit.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

class ReplaceItemWidegt extends StatelessWidget {
  final void Function()? onPressed;
  const ReplaceItemWidegt({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CommonProximaNovaTextWidget(
            text: "Replace cart item?",
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          5.ph,
          const CommonProximaNovaTextWidget(
            text:
                "Different store found. Do you really want to discard the selection?",
            fontSize: 14,
          ),
          const SizedBox(
            height: 14,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                  style: TextButton.styleFrom(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5)),
                    backgroundColor: ApplicationColours.lightGrey,
                    minimumSize: const Size(90, 35),
                  ),
                  onPressed: () async {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "No",
                    style: TextStyle(
                      color: ApplicationColours.whiteColor,
                      fontSize: 14,
                      fontFamily: ApplicationFont.manropeFontFamily,
                      fontWeight: FontWeight.w600,
                    ),
                  )),
              10.pw,
              TextButton(
                  style: TextButton.styleFrom(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5)),
                    backgroundColor: ApplicationColours.mainColor,
                    minimumSize: const Size(90, 35),
                  ),
                  onPressed: onPressed,
                  child: const Text(
                    "Replace",
                    style: TextStyle(
                      color: ApplicationColours.whiteColor,
                      fontSize: 14,
                      fontFamily: ApplicationFont.manropeFontFamily,
                      fontWeight: FontWeight.w600,
                    ),
                  )),
            ],
          )
        ],
      ),
    );
  }
}

class ViewCartWidget extends StatelessWidget {
  final String from;
  final AddToCartCubit addToCartCubitInstance;
  final String cartCountCount;
  final void Function()? onTap;
  final String cartCountSubtotal;
  const ViewCartWidget(
      {super.key,
      required this.from,
      required this.addToCartCubitInstance,
      required this.cartCountCount,
      required this.onTap,
      required this.cartCountSubtotal});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color:
            from == 'home' ? Colors.transparent : ApplicationColours.whiteColor,
        boxShadow: from == 'home'
            ? null
            : [
                BoxShadow(
                  color: ApplicationColours.shadowColor,
                  blurRadius: 4,
                  offset: Offset(0, 0),
                  spreadRadius: 0,
                )
              ],
      ),
      child: Padding(
        padding: EdgeInsets.only(
            left: from == 'home' ? 0 : 10,
            right: from == 'home' ? 0 : 10,
            bottom: 2,
            top: 0),
        child: Card(
            color: ApplicationColours.mainColor,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 3),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    height: 45,
                    width: 168,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Row(
                            children: [
                              BlocBuilder<AddToCartCubit, AddToCartState>(
                                bloc: addToCartCubitInstance,
                                builder: (context, newCtState) {
                                  if (newCtState is CartData) {
                                    print('cart Data State found');
                                    var itemsCount = newCtState
                                        .cartSmallData.data!.cartItems.length
                                        .toString();
                                    print(itemsCount);

                                    return Text(itemsCount,
                                        style: const TextStyle(
                                            fontSize: 16,
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold));
                                  }
                                  return Text(cartCountCount,
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold));
                                },
                              ),
                              const Text(' Items',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                              const Text(' | ',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                              const Text(' ₹ ',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                              BlocBuilder<AddToCartCubit, AddToCartState>(
                                  bloc: addToCartCubitInstance,
                                  builder: (context, newCtState) {
                                    if (newCtState is CartData) {
                                      var SubTotal = newCtState
                                          .cartSmallData.data!.subTotal;
                                      return Text('$SubTotal',
                                              style: const TextStyle(
                                                  fontSize: 16,
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold))
                                          .animate(
                                              target:
                                                  // ignore: dead_code
                                                  true ? 1 : 0)
                                          .fade(end: 1.0)
                                          .scaleXY(begin: 0.1);
                                    }
                                    return Text(cartCountSubtotal,
                                        style: const TextStyle(
                                            fontSize: 16,
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold));
                                  }),
                            ],
                          ),
                        ),
                        Text(
                          'Extra Charges may apply',
                          style: TextStyle(
                            color: ApplicationColours.whiteColor,
                            fontSize: 9,
                            height: 1.5,
                            fontFamily: ApplicationFont.manropeFontFamily,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  InkWell(
                      child: Text(
                        'View Cart >',
                        style: TextStyle(
                          color: ApplicationColours.whiteColor,
                          fontSize: 16,
                          fontFamily: ApplicationFont.manropeFontFamily,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onTap: onTap),
                ],
              ),
            )),
      ),
    );
  }
}
