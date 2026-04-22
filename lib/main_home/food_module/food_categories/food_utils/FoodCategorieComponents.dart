import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/add_price/add_price_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/add_to_cart/AddToCart_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/check_box/check_boxcubit_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/get_option_price/get_option_price_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/inc_dec/inc_dec_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/radio_button/radio_button_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/item_and_price_data_model.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/item_price_model.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/restaurant_data_menu.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/screens/get_cart_test.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/off_price_widget.dart';
import 'package:willcartfood/widgets/over_scroll_off_widget.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

class FoodCategoriesComponents {
  static Widget restaurantData(context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Container(
        decoration: BoxDecoration(
          color: ApplicationColours.mainColor,
          borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(25),
              bottomRight: Radius.circular(25)),
        ),
        child: Padding(
          padding:
              const EdgeInsets.only(left: 15, right: 15, top: 0, bottom: 14),
          child: Container(
            decoration: BoxDecoration(
                color: ApplicationColours.whiteColor,
                borderRadius: BorderRadius.circular(9)),
            child: Column(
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
                          const Text(
                            'Sri Sai Ram Parlor',
                            style: TextStyle(
                              color: ApplicationColours.darkColor,
                              fontSize: 16,
                              fontFamily: ApplicationFont.manropeFontFamily,
                              fontWeight: FontWeight.w700,
                              height: 2,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 2),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CircleAvatar(
                                  backgroundColor: ApplicationColours.mainColor,
                                  radius: 6,
                                  child: const Icon(
                                    Icons.star,
                                    color: ApplicationColours.whiteColor,
                                    size: 8,
                                  ),
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                const Text(
                                  '4.6(10K+ Ratings)',
                                  style: TextStyle(
                                    color: Color(0xFF616161),
                                    fontSize: 12,
                                    fontFamily:
                                        ApplicationFont.manropeFontFamily,
                                    fontWeight: FontWeight.w500,
                                  ),
                                )
                              ],
                            ),
                          ),
                          const Text(
                            'Chinese, Western, Southern......     ',
                            style: TextStyle(
                                color: Color(0xFF3A3A3A),
                                fontSize: 10,
                                fontFamily: ApplicationFont.manropeFontFamily,
                                fontWeight: FontWeight.w300,
                                height: 1.5),
                          )
                        ],
                      ),
                      Spacer(),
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
                        const Text(
                          'Sri Sai Ram Parlour',
                          style: TextStyle(
                            color: Color(0xFF3A3A3A),
                            fontSize: 12,
                            fontFamily: ApplicationFont.manropeFontFamily,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        11.ph,
                        Row(
                          children: [
                            const Text(
                              'Colour Moon Technologies',
                              style: TextStyle(
                                color: Color(0xFF3A3A3A),
                                fontSize: 12,
                                fontFamily: ApplicationFont.manropeFontFamily,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 5, left: 5),
                              child: ImageIcon(
                                AssetImage('assets/home_page/Frame 174.png'),
                                size: 8,
                                color: ApplicationColours.mainColor,
                              ),
                            ),
                          ],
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
                      const Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '1.2 kms',
                              style: TextStyle(
                                color: Color(0xFF3A3A3A),
                                fontSize: 10,
                                fontFamily: ApplicationFont.manropeFontFamily,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            TextSpan(
                              text: ' | Free Delivery',
                              style: TextStyle(
                                color: Color(0xFF3A3A3A),
                                fontSize: 10,
                                fontFamily: ApplicationFont.manropeFontFamily,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                11.ph
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Future foodCategoriesAddItemDetails(
    context,
    RestaurantDataManu restaurantDataManu,
    bool showCart,
    int index,
    int index1,
    bool checkVeg, {
    required AddPriceCubit addPrice,
    required CheckBoxCubit myCheckBoxCubit,
    required IncDecCubit defaultSet,
  }) {
    bool value = false;
    var restaurantFoodItemData =
        restaurantDataManu.data[index].foodItems[index1];
    if (restaurantFoodItemData.addOns.isNotEmpty ||
        restaurantFoodItemData.options.isNotEmpty) {
      value = true;
    }
    return showModalBottomSheet(
      enableDrag: false,
      shape: const OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          )),
      backgroundColor: const Color(0xFFD9D9D9),
      context: context,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async {
            return false;
          },
          child: SizedBox(
            height: value ? 325 : 373,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8, right: 5),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: InkWell(
                      child: Card(
                        shape: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              30,
                            ),
                            borderSide: BorderSide.none),
                        child: const Padding(
                          padding: EdgeInsets.all(3),
                          child: Icon(
                            Icons.close,
                            color: ApplicationColours.darkColor,
                            size: 18,
                          ),
                        ),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),
                SizedBox(
                    height: 148,
                    width: 207.9,
                    child: NetworkImageWidget(
                      image: restaurantFoodItemData.image,
                      height: 148,
                      width: 207.9,
                      fit: BoxFit.fill,
                    )),
                15.ph,
                Container(
                  color: const Color(0xffF1F0F5),
                  height: 122,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                checkVeg
                                    ? Image.asset(
                                        'assets/home_page/icon11.png',
                                        height: 14,
                                        width: 14,
                                      )
                                    : Image.asset(
                                        'assets/images/nonveg.png',
                                        height: 14,
                                        width: 14,
                                      ),
                                6.pw,
                                const Text(
                                  'Best Seller',
                                  style: TextStyle(
                                    color: Color(0xFFFF5B00),
                                    fontSize: 10,
                                    fontFamily:
                                        ApplicationFont.manropeFontFamily,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 3),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    restaurantFoodItemData.itemName,
                                    style: const TextStyle(
                                      color: ApplicationColours.darkColor,
                                      fontSize: 20,
                                      fontFamily:
                                          ApplicationFont.manropeFontFamily,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    '(Serves-${restaurantFoodItemData.serves})',
                                    style: const TextStyle(
                                      color: Color(0xFF616161),
                                      fontSize: 8,
                                      fontFamily:
                                          ApplicationFont.manropeFontFamily,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "₹ ${restaurantFoodItemData.applicablePrice}",
                                  style: const TextStyle(
                                    fontSize: 16,
                                  ),
                                ),
                                OffPrice(
                                    name:
                                        "${restaurantFoodItemData.actualPrice}")
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    backgroundColor:
                                        ApplicationColours.mainColor,
                                    radius: 6,
                                    child: const Icon(
                                      Icons.star,
                                      color: ApplicationColours.whiteColor,
                                      size: 9,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 2,
                                  ),
                                  Text(
                                    restaurantFoodItemData.avgRating,
                                    style: const TextStyle(
                                        fontSize: 8, color: Colors.grey),
                                  ),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  Icon(
                                    Icons.paste,
                                    color: ApplicationColours.mainColor,
                                    size: 10,
                                  ),
                                  const SizedBox(
                                    width: 3,
                                  ),
                                  // Text(
                                  //   '${restaurantFoodItemData.ordersCount} Orders',
                                  //   style: const TextStyle(
                                  //       fontSize: 8, color: Colors.grey),
                                  // ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        if (restaurantFoodItemData.addOns.isNotEmpty ||
                            restaurantFoodItemData.options.isNotEmpty) ...[
                          SizedBox(
                            height: 20,
                            child: MaterialButton(
                              minWidth: 65,
                              shape: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5),
                                  borderSide: BorderSide.none),
                              color: ApplicationColours.mainColor,
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Center(
                                  child: Text(
                                'ADD',
                                style: TextStyle(
                                  color: ApplicationColours.whiteColor,
                                  fontSize: 9,
                                  fontFamily: ApplicationFont.manropeFontFamily,
                                  fontWeight: FontWeight.w600,
                                ),
                              )),
                            ),
                          ),
                        ] else ...[
                          Container()
                        ],
                      ],
                    ),
                  ),
                ),
                if (restaurantFoodItemData.addOns.isNotEmpty ||
                    restaurantFoodItemData.options.isNotEmpty) ...[
                  Container()
                ] else ...[
                  Container(
                    decoration: const BoxDecoration(
                      color: ApplicationColours.whiteColor,
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x3F000000),
                          blurRadius: 4,
                          offset: Offset(0, 0),
                          spreadRadius: 0,
                        )
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Row(
                        children: [
                          Expanded(
                              child: Container(
                            height: 37,
                            decoration: ShapeDecoration(
                              color: ApplicationColours.whiteColor,
                              shape: RoundedRectangleBorder(
                                side: const BorderSide(
                                    width: 0.50, color: Color(0xFFB7B4B4)),
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                InkWell(
                                  radius: 100,
                                  autofocus: true,
                                  borderRadius: BorderRadius.circular(15),
                                  onTap: () {
                                    context.read<AddToCartCubit>().addToCart(
                                        restaurantsId: restaurantFoodItemData
                                            .restaurantsId,
                                        restaurantFoodItemsId:
                                            restaurantFoodItemData.id,
                                        restaurantFoodItemOptionsId: '',
                                        restaurantFoodItemAddonsId: '',
                                        qty:
                                            '${context.read<IncDecCubit>().state}',
                                        mainIndex: index,
                                        itemIndex: index1,
                                        context: context);
                                    context.read<IncDecCubit>().decrement();
                                  },
                                  child: const SizedBox(
                                    width: 10,
                                    child: Icon(
                                      Icons.remove,
                                      color: Color(0xff63A730),
                                      size: 18,
                                    ),
                                  ),
                                ),
                                BlocBuilder<IncDecCubit, int>(
                                  builder: (context, state) {
                                    return Text(
                                      '$state',
                                      style: const TextStyle(
                                        color: Color(0xFF63A730),
                                        fontSize: 20,
                                        fontFamily:
                                            ApplicationFont.manropeFontFamily,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    );
                                  },
                                ),
                                // 10.pw,
                                InkWell(
                                  radius: 100,
                                  borderRadius: BorderRadius.circular(15),
                                  onTap: () {
                                    context.read<IncDecCubit>().increment();
                                    context.read<AddToCartCubit>().addToCart(
                                        restaurantsId: restaurantFoodItemData
                                            .restaurantsId,
                                        restaurantFoodItemsId:
                                            restaurantFoodItemData.id,
                                        restaurantFoodItemOptionsId: '',
                                        restaurantFoodItemAddonsId: '',
                                        qty:
                                            '${context.read<IncDecCubit>().state}',
                                        mainIndex: index,
                                        itemIndex: index1,
                                        context: context);
                                  },
                                  child: const SizedBox(
                                      width: 10,
                                      child: Icon(
                                        Icons.add,
                                        color: Color(0xff63A730),
                                        size: 18,
                                      )),
                                ),
                              ],
                            ),
                          )),
                          10.pw,
                          Expanded(
                            flex: 2,
                            child: MaterialButton(
                                elevation: 0,
                                onPressed: () {
                                  final value =
                                      BlocProvider.of<AddToCartCubit>(context);
                                  value.addToCart(
                                      restaurantsId:
                                          restaurantFoodItemData.restaurantsId,
                                      restaurantFoodItemsId:
                                          restaurantFoodItemData.id,
                                      restaurantFoodItemOptionsId: '',
                                      restaurantFoodItemAddonsId: '',
                                      qty:
                                          '${context.read<IncDecCubit>().state}',
                                      mainIndex: index,
                                      itemIndex: index1,
                                      context: context);
                                  Navigator.pop(context);
                                  foodItems(context, restaurantFoodItemData.id);
                                },
                                minWidth: 193,
                                color: ApplicationColours.mainColor,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5)),
                                height: 37,
                                child: BlocBuilder<IncDecCubit, int>(
                                  builder: (context, state) {
                                    ItemPriceModel.setItemAndPrice(
                                        id: restaurantFoodItemData.id,
                                        item: 1,
                                        price: double.parse(
                                            '${restaurantFoodItemData.actualPrice}'));

                                    return Text(
                                      'Add Item | ₹ ${int.parse(restaurantFoodItemData.applicablePrice) * state}',
                                      style: const TextStyle(
                                        color: ApplicationColours.whiteColor,
                                        fontSize: 16,
                                        fontFamily:
                                            ApplicationFont.manropeFontFamily,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    );
                                  },
                                )),
                          ),
                        ],
                      ),
                    ),
                  ),
                ]
              ],
            ),
          ),
        );
      },
    );
  }

  static Future foodCategoriesAddOns(
      context, RestaurantDataManu restaurantDataManu, int index, int index1,
      {required AddPriceCubit addPrice,
      required CheckBoxCubit myCheckBoxCubit,
      required IncDecCubit defaultSet,
      required RadioButtonCubit radioButtonCubit,
      required BuildContext bctx}) {
    // bool isTrue = restaurantDataManu
    //     .data[index].foodItems[index1].addOns[index].available;
    // bool isTrue = false;
    var restaurantFoodItemData =
        restaurantDataManu.data[index].foodItems[index1];

    return showModalBottomSheet(
        shape: const OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            )),
        backgroundColor: const Color(0xffF1F0F5),
        // enableDrag: false,
        isDismissible: true,
        context: context,
        builder: (context) {
          List addOnsList = [];
          List optionsList = [];
          addOnsList.clear();
          optionsList.clear();

          // Map<String, String> priceList = {};
          // double addonsPrice = 0.0;
          return StatefulBuilder(builder: (BuildContext context,
              StateSetter setState /*You can rename this!*/) {
            ValueNotifier addonslength = ValueNotifier<int>(0);
            optionsList.clear();
            return PopScope(
              canPop: true,
              onPopInvoked: (bool val) async {
                // return val;
              },
              child: Container(
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                )),
                child: Scaffold(
                    // height: 372,
                    // decoration: const BoxDecoration(),
                    bottomNavigationBar: Container(
                      decoration: const BoxDecoration(
                        color: ApplicationColours.whiteColor,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x3F000000),
                            blurRadius: 4,
                            offset: Offset(0, 0),
                            spreadRadius: 0,
                          )
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: BlocBuilder<RadioButtonCubit, String>(
                                builder: (context, OptionIdState) {
                                  return MaterialButton(
                                      elevation: 0,
                                      onPressed: () async {
                                        String restaurantFoodItemAddonsId =
                                            addOnsList.join(",");
                                        String restaurantFoodItemOptionsId =
                                            optionsList.join(",");

                                        print(
                                            'Food Addons Ids : $restaurantFoodItemAddonsId');
                                        print(
                                            'Food Options Ids : $restaurantFoodItemOptionsId');

                                        final value =
                                            BlocProvider.of<AddToCartCubit>(
                                                context);

                                        ItemPriceModel.setItemAndPrice(
                                            id: restaurantFoodItemData.id,
                                            item: 1,
                                            price: double.parse(
                                                '${restaurantFoodItemData.actualPrice}'));

                                        await value.addToCart(
                                            restaurantsId:
                                                restaurantFoodItemData
                                                    .restaurantsId,
                                            restaurantFoodItemsId:
                                                restaurantFoodItemData.id,
                                            restaurantFoodItemOptionsId:
                                                OptionIdState,
                                            restaurantFoodItemAddonsId:
                                                restaurantFoodItemAddonsId,
                                            qty:
                                                '${context.read<IncDecCubit>().state}',
                                            mainIndex: index,
                                            itemIndex: index1,
                                            context: context);
                                        // add item
                                        // restaurantData.tempCartObj[0]['qty'] =

                                        Navigator.pop(context);
                                      },
                                      minWidth: 193,
                                      color: ApplicationColours.mainColor,
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(5)),
                                      height: 37,
                                      child: BlocBuilder<AddPriceCubit, double>(
                                        builder: (context, state1) {
                                          int addPrice = state1.toInt();

                                          return BlocBuilder<
                                              GetOptionPriceCubit, int>(
                                            builder:
                                                (context, optionPriceState) {
                                              return BlocBuilder<IncDecCubit,
                                                  int>(
                                                builder: (context, state) {
                                                  int increment = state;
                                                  return Text(
                                                    'Add Item.. | ₹ ${(optionPriceState * increment) + (addPrice == 0 ? 0 : (increment * addPrice))}',
                                                    style: const TextStyle(
                                                      color: ApplicationColours
                                                          .whiteColor,
                                                      fontSize: 16,
                                                      fontFamily: ApplicationFont
                                                          .manropeFontFamily,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                          );
                                        },
                                      ));
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    body: ListView(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 8, horizontal: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    restaurantFoodItemData.itemName,
                                    style: const TextStyle(
                                      color: ApplicationColours.darkColor,
                                      fontSize: 12,
                                      fontFamily:
                                          ApplicationFont.manropeFontFamily,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  const Spacer(),
                                  InkWell(
                                    child: Card(
                                      shape: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            30,
                                          ),
                                          borderSide: BorderSide.none),
                                      child: const Padding(
                                        padding: EdgeInsets.all(3),
                                        child: Icon(
                                          Icons.close,
                                          color: ApplicationColours.darkColor,
                                          size: 18,
                                        ),
                                      ),
                                    ),
                                    onTap: () {
                                      Navigator.pop(context);
                                    },
                                  ),
                                ],
                              ),
                              const Text(
                                'Customize as per your taste',
                                style: TextStyle(
                                  color: ApplicationColours.darkColor,
                                  fontSize: 20,
                                  fontFamily: ApplicationFont.manropeFontFamily,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const Divider(),
                              SizedBox(
                                // height: 192,
                                child: OverScrollOff(
                                  child: SingleChildScrollView(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        restaurantFoodItemData.addOns.isNotEmpty
                                            ? Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 2,
                                                        horizontal: 5),
                                                child: ValueListenableBuilder(
                                                  valueListenable: addonslength,
                                                  builder:
                                                      (context, value, child) {
                                                    return Text(
                                                      'ADD-ONS (${addonslength.value}/${restaurantFoodItemData.addOns.length})',
                                                      style: const TextStyle(
                                                        color:
                                                            ApplicationColours
                                                                .darkColor,
                                                        fontSize: 12,
                                                        fontFamily: ApplicationFont
                                                            .manropeFontFamily,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    );
                                                  },
                                                ),
                                              )
                                            : const SizedBox.shrink(),
                                        6.ph,
                                        if (restaurantFoodItemData
                                            .addOns.isNotEmpty)
                                          Card(
                                              shape: OutlineInputBorder(
                                                  borderSide: BorderSide.none,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          14)),
                                              color:
                                                  ApplicationColours.whiteColor,
                                              child: ListView.builder(
                                                  physics:
                                                      const NeverScrollableScrollPhysics(),
                                                  shrinkWrap: true,
                                                  itemCount:
                                                      restaurantFoodItemData
                                                          .addOns.length,
                                                  itemBuilder:
                                                      (context, index2) {
                                                    ValueNotifier
                                                        addOnsListenable =
                                                        ValueNotifier<bool>(
                                                            false);
                                                    var addOnseData =
                                                        restaurantFoodItemData
                                                            .addOns[index2];
                                                    return Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 8),
                                                      child: SizedBox(
                                                        height: 16,
                                                        child: Row(
                                                          children: [
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          10),
                                                              child:
                                                                  Image.asset(
                                                                'assets/home_page/icon11.png',
                                                                height: 14,
                                                                width: 14,
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              width: 130,
                                                              child: Text(
                                                                addOnseData
                                                                    .name,
                                                                style:
                                                                    const TextStyle(
                                                                  color: ApplicationColours
                                                                      .darkColor,
                                                                  fontSize: 12,
                                                                  fontFamily:
                                                                      ApplicationFont
                                                                          .manropeFontFamily,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                ),
                                                              ),
                                                            ),
                                                            const Spacer(),
                                                            Text(
                                                              '₹ ${addOnseData.price}',
                                                              style:
                                                                  const TextStyle(
                                                                fontSize: 14,
                                                              ),
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          13),
                                                              child: SizedBox(
                                                                  width: 14,
                                                                  height: 14,
                                                                  child:
                                                                      //   Transform
                                                                      //       .scale(
                                                                      // scale: 0.6,
                                                                      // child:
                                                                      ValueListenableBuilder(
                                                                    valueListenable:
                                                                        addOnsListenable,
                                                                    builder: (context,
                                                                        value,
                                                                        child) {
                                                                      return SizedBox(
                                                                        width:
                                                                            14,
                                                                        height:
                                                                            14,
                                                                        child:
                                                                            Checkbox(
                                                                          materialTapTargetSize:
                                                                              MaterialTapTargetSize.shrinkWrap,
                                                                          value:
                                                                              value,
                                                                          onChanged:
                                                                              (checkBoxValue) {
                                                                            print('Addon Name: ${addOnseData.name}');
                                                                            print('Addon Price: ${addOnseData.price}');
                                                                            print('Addon Id: ${addOnseData.id}');
                                                                            if (!value) {
                                                                              addOnsList.add(addOnseData.id);
                                                                              addOnsListenable.value = checkBoxValue;
                                                                              context.read<AddPriceCubit>().setAddPrice(double.parse(addOnseData.price.toString().replaceAll(',', '')));
                                                                              addonslength.value = addOnsList.length;
                                                                            } else {
                                                                              addOnsList.remove(addOnseData.id);
                                                                              addOnsListenable.value = checkBoxValue;
                                                                              context.read<AddPriceCubit>().setRemovePrice(double.parse(addOnseData.price.toString().replaceAll(',', '')));
                                                                              addonslength.value = addOnsList.length;
                                                                            }

                                                                            print(addOnsList.length);
                                                                          },
                                                                          visualDensity:
                                                                              VisualDensity.compact,
                                                                        ),
                                                                      );
                                                                    },
                                                                  )

                                                                  // ),
                                                                  ),
                                                            ),
                                                            7.pw
                                                          ],
                                                        ),
                                                      ),
                                                    );
                                                  }))
                                        else
                                          Container(),
                                        restaurantFoodItemData
                                                .options.isNotEmpty
                                            ? Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 2,
                                                        horizontal: 5),
                                                child: Text(
                                                  'OPTIONS (${restaurantFoodItemData.options.length})',
                                                  style: const TextStyle(
                                                    color: ApplicationColours
                                                        .darkColor,
                                                    fontSize: 12,
                                                    fontFamily: ApplicationFont
                                                        .manropeFontFamily,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              )
                                            : const SizedBox.shrink(),
                                        6.ph,
                                        restaurantFoodItemData
                                                .options.isNotEmpty
                                            ? Card(
                                                shape: OutlineInputBorder(
                                                    borderSide: BorderSide.none,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14)),
                                                color: ApplicationColours
                                                    .whiteColor,
                                                child: ListView.builder(
                                                    physics:
                                                        const NeverScrollableScrollPhysics(),
                                                    shrinkWrap: true,
                                                    itemCount:
                                                        restaurantFoodItemData
                                                            .options.length,
                                                    itemBuilder:
                                                        (context, index4) {
                                                      var optionsData =
                                                          restaurantFoodItemData
                                                              .options[index4];
                                                      ValueNotifier
                                                          optionsListenable =
                                                          ValueNotifier<bool>(
                                                              false);
                                                      ValueNotifier
                                                          newOptionsListenable =
                                                          ValueNotifier<String>(
                                                              restaurantFoodItemData
                                                                  .options[
                                                                      index4]
                                                                  .id);
                                                      optionsList.add(
                                                          restaurantFoodItemData
                                                              .options[index4]
                                                              .id);

                                                      return Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                vertical: 8),
                                                        child: SizedBox(
                                                          height: 16,
                                                          child: Row(
                                                            children: [
                                                              Padding(
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        10),
                                                                child:
                                                                    Image.asset(
                                                                  'assets/home_page/icon11.png',
                                                                  height: 14,
                                                                  width: 14,
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width: 150,
                                                                child: Text(
                                                                  optionsData
                                                                      .name,
                                                                  style:
                                                                      const TextStyle(
                                                                    color: Colors
                                                                        .black,
                                                                    fontSize:
                                                                        12,
                                                                    fontFamily:
                                                                        ApplicationFont
                                                                            .manropeFontFamily,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                  ),
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                ),
                                                              ),
                                                              const Spacer(),
                                                              Text(
                                                                '₹ ${optionsData.applicablePrice}',
                                                                style:
                                                                    const TextStyle(
                                                                        fontSize:
                                                                            14),
                                                              ),
                                                              2.pw,
                                                              optionsData.displayActualPrice ==
                                                                      optionsData
                                                                          .applicablePrice
                                                                  ? const SizedBox
                                                                      .shrink()
                                                                  : Text(
                                                                      '₹${optionsData.displayActualPrice}',
                                                                      style: TextStyle(
                                                                          color: ApplicationColours
                                                                              .mainColor,
                                                                          decoration: TextDecoration
                                                                              .lineThrough,
                                                                          fontSize:
                                                                              13),
                                                                    ),
                                                              Padding(
                                                                  padding: const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          13),
                                                                  child:
                                                                      SizedBox(
                                                                    width: 14,
                                                                    height: 14,
                                                                    child: BlocBuilder<
                                                                        RadioButtonCubit,
                                                                        String>(
                                                                      builder:
                                                                          (context,
                                                                              state) {
                                                                        return Radio(
                                                                          value: restaurantFoodItemData
                                                                              .options[index4]
                                                                              .id,
                                                                          groupValue:
                                                                              state,
                                                                          onChanged:
                                                                              (value) {
                                                                            optionsList.clear();
                                                                            optionsList.add(value);
                                                                            print(value);
                                                                            print(value);
                                                                            context.read<RadioButtonCubit>().setOption(value.toString());
                                                                            context.read<GetOptionPriceCubit>().setOptionPrice(restaurantFoodItemData.options[index4].applicablePrice);
                                                                          },
                                                                        );
                                                                      },
                                                                    ),
                                                                  )),
                                                              7.pw
                                                            ],
                                                          ),
                                                        ),
                                                      );
                                                    }))
                                            : Container(),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        //  const Spacer(),
                      ],
                    )),
              ),
            );
          });
        }).whenComplete(() {
      // print('Complete');
      // context.read<CheckBoxCubit2>().isNotCheck();
      myCheckBoxCubit.toggle();
      defaultSet.defaultSet();
      addPrice.disposePrice();
    });
  }

  static Future ViewCartPopupToast(
      context, String id, String itemsCount, String SubTotal) {
    return showModalBottomSheet(
      shape: const OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          )),
      backgroundColor: const Color(0xffF1F0F5),
      context: context,
      builder: (context) {
        return Container(
          height: 75,
          decoration: const BoxDecoration(
            color: ApplicationColours.whiteColor,
            boxShadow: [
              BoxShadow(
                color: Color(0x3F000000),
                blurRadius: 4,
                offset: Offset(0, -2),
                spreadRadius: 0,
              )
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: Card(
                color: ApplicationColours.mainColor,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        height: 35,
                        width: 168,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      int.parse(itemsCount) > 1
                                          ? TextSpan(
                                              text: '$itemsCount Items ',
                                              style: const TextStyle(
                                                color: ApplicationColours
                                                    .whiteColor,
                                                fontSize: 16,
                                                fontFamily: ApplicationFont
                                                    .manropeFontFamily,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            )
                                          : TextSpan(
                                              text: '$itemsCount Item ',
                                              style: const TextStyle(
                                                color: ApplicationColours
                                                    .whiteColor,
                                                fontSize: 16,
                                                fontFamily: ApplicationFont
                                                    .manropeFontFamily,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                      const TextSpan(
                                        text: '| ',
                                        style: TextStyle(
                                          color: ApplicationColours.whiteColor,
                                          fontSize: 16,
                                          fontFamily:
                                              ApplicationFont.manropeFontFamily,
                                          fontWeight: FontWeight.w300,
                                        ),
                                      ),
                                      TextSpan(
                                        text: '₹ $SubTotal',
                                        style: const TextStyle(
                                          color: ApplicationColours.whiteColor,
                                          fontSize: 16,
                                          fontFamily:
                                              ApplicationFont.manropeFontFamily,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Text(
                                  'Extra Charges may apply',
                                  style: TextStyle(
                                    color: ApplicationColours.whiteColor,
                                    fontSize: 8,
                                    height: 1.5,
                                    fontFamily:
                                        ApplicationFont.manropeFontFamily,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      InkWell(
                          child: const Text(
                            'View Cart >',
                            style: TextStyle(
                              color: ApplicationColours.whiteColor,
                              fontSize: 16,
                              fontFamily: ApplicationFont.manropeFontFamily,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const GetCartTestScreeen(
                                          fromScreen: 'food_cat_coupon',
                                        )));
                          }),
                    ],
                  ),
                )),
          ),
        );
      },
    );
  }

  static Future foodItems(context, String id) {
    return showModalBottomSheet(
      shape: const OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          )),
      backgroundColor: const Color(0xffF1F0F5),
      context: context,
      builder: (context) {
        return Container(
          height: 75,
          decoration: const BoxDecoration(
            color: ApplicationColours.whiteColor,
            boxShadow: [
              BoxShadow(
                color: Color(0x3F000000),
                blurRadius: 4,
                offset: Offset(0, -2),
                spreadRadius: 0,
              )
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: Card(
                color: ApplicationColours.mainColor,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        height: 35,
                        width: 168,
                        child: FutureBuilder<ItemAndPriceData>(
                          future: ItemPriceModel.getItemAndPrice(),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const ThemeSpinner();
                            } else if (snapshot.hasError) {
                              return Text('Error: ${snapshot.error}');
                            } else {
                              Map<String, Map<String, dynamic>> data =
                                  snapshot.data!.data;
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: data.entries.map((entry) {
                                  if (entry.key == id) {
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text.rich(
                                          TextSpan(
                                            children: [
                                              TextSpan(
                                                text:
                                                    '${entry.value['_item']} Item ',
                                                style: const TextStyle(
                                                  color: ApplicationColours
                                                      .whiteColor,
                                                  fontSize: 16,
                                                  fontFamily: ApplicationFont
                                                      .manropeFontFamily,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              const TextSpan(
                                                text: '| ',
                                                style: TextStyle(
                                                  color: ApplicationColours
                                                      .whiteColor,
                                                  fontSize: 16,
                                                  fontFamily: ApplicationFont
                                                      .manropeFontFamily,
                                                  fontWeight: FontWeight.w300,
                                                ),
                                              ),
                                              TextSpan(
                                                text:
                                                    '₹ ${entry.value['_price']}',
                                                style: const TextStyle(
                                                  color: ApplicationColours
                                                      .whiteColor,
                                                  fontSize: 16,
                                                  fontFamily: ApplicationFont
                                                      .manropeFontFamily,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const Text(
                                          'Extra Charges may apply',
                                          style: TextStyle(
                                            color:
                                                ApplicationColours.whiteColor,
                                            fontSize: 6,
                                            height: 1.5,
                                            fontFamily: ApplicationFont
                                                .manropeFontFamily,
                                          ),
                                        ),
                                      ],
                                    );
                                  }
                                  return Container();
                                }).toList(),
                              );
                            }
                          },
                        ),
                      ),
                      const Spacer(),
                      InkWell(
                          child: const Text(
                            'View Cart',
                            style: TextStyle(
                              color: ApplicationColours.whiteColor,
                              fontSize: 16,
                              fontFamily: ApplicationFont.manropeFontFamily,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const GetCartTestScreeen(
                                          fromScreen: 'food_cat_coupon',
                                        )));
                          }),
                    ],
                  ),
                )),
          ),
        );
      },
    );
  }

  static Future receiver(context) {
    return showModalBottomSheet(
      isScrollControlled: true,
      enableDrag: false,
      shape: const OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          )),
      backgroundColor: const Color(0xffF1F0F5),
      context: context,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async {
            return false;
          },
          child: SizedBox(
            height: 472,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 5, bottom: 1),
                  child: Image.asset(
                    'assets/home_page/someone.png',
                    width: 190.91,
                    height: 159,
                  ),
                ),
                Text(
                  'Are you\nordering for\nsomeone else?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: ApplicationColours.mainColor,
                    fontSize: 24,
                    fontFamily: ApplicationFont.manropeFontFamily,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                15.ph,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/home_page/call.png',
                      height: 24,
                      width: 24,
                    ),
                    9.pw,
                    const SizedBox(
                      width: 252,
                      child: Text(
                        'Save receivers name and phone number with the address',
                        style: TextStyle(
                          color: Color(0xFF3A3A3A),
                          fontSize: 12,
                          fontFamily: ApplicationFont.manropeFontFamily,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    )
                  ],
                ),
                15.ph,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/home_page/reciever.png',
                      height: 24,
                      width: 24,
                    ),
                    9.pw,
                    const SizedBox(
                      width: 252,
                      child: Text(
                        'We Will inform and co ordinate with the receiver using the phone number',
                        style: TextStyle(
                          color: Color(0xFF3A3A3A),
                          fontSize: 12,
                          fontFamily: ApplicationFont.manropeFontFamily,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    )
                  ],
                ),
                15.ph,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: MaterialButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const GetCartTestScreeen(
                                    fromScreen: 'food_cat_coupon',
                                  )));
                    },
                    color: ApplicationColours.mainColor,
                    minWidth: double.infinity,
                    shape: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(4),
                        borderSide: BorderSide.none),
                    height: 44,
                    child: const Text(
                      'Yes,add receiver\'s details!',
                      style: TextStyle(
                          color: ApplicationColours.whiteColor, fontSize: 16),
                    ),
                  ),
                ),
                10.ph,
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                  ),
                  child: SizedBox(
                    height: 44,
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const GetCartTestScreeen(
                                      fromScreen: 'food_cat_coupon',
                                    )));
                      },
                      child: const Text('No its for me'),
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
