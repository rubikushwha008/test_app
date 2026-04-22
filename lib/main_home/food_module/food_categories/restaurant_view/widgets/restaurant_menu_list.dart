import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/add_to_cart/AddToCart_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/logic/test_restaurant_menu/test_restaurant_menu_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_common_widgets/add_button_widget.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';

import '../../../get_cart/get_cart_test/screens/get_cart_test.dart';

class RestaurantMenuListShimmer extends StatelessWidget {
  const RestaurantMenuListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    buildSimmer1(
                      height: 15,
                      width: 70,
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: buildSimmer1(
                    height: 12,
                    width: 120,
                  ),
                ),
                buildSimmer1(
                  height: 12,
                  width: 70,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: buildSimmer1(
                    height: 12,
                    width: 160,
                  ),
                ),
                buildSimmer1(
                  height: 20,
                  width: 65,
                ),
              ],
            ),
            const Spacer(),
            buildSimmer1(
              width: 97,
              height: 97,
            ),
          ],
        ),
      ),
      itemCount: 3,
      shrinkWrap: true,
    );
  }
}

class MenuDataListWidget extends StatelessWidget {
  final TestRestaurantMenuState menuData;
  final int index;
  final int index1;
  final AddToCartCubit addToCartCubitInstance;
  final void Function()? addNewPress;
  final void Function()? addPress;
  final int replaceIndex;
  final int replaceIndex1;
  final ValueNotifier<bool> enableCountNotifier;
  const MenuDataListWidget(
      {super.key,
      required this.menuData,
      required this.index,
      required this.index1,
      required this.addToCartCubitInstance,
      required this.addPress,
      required this.addNewPress,
      required this.replaceIndex,
      required this.enableCountNotifier,
      required this.replaceIndex1});

  @override
  Widget build(BuildContext context) {
    var restaurantData =
        menuData.restaurantMenuData!.data[index].foodItems[index1];
    int totalPercentage = int.parse(restaurantData.adminOfferPercentage) +
        restaurantData.offerPercentage;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          restaurantData.foodType == "Veg"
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
                          const SizedBox(
                            width: 4,
                          ),
                          if (restaurantData.isBestseller == '1')
                            const Text(
                              'Best Seller',
                              style: TextStyle(
                                  color: ApplicationColours.orangeColor,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600),
                            )
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.4,
                              child: Text(
                                restaurantData.itemName,
                                style: TextStyle(
                                  color: ApplicationColours.headingColor,
                                  fontSize: 14,
                                  fontFamily: ApplicationFont.manropeFontFamily,
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (menuData.restaurantMenuData!.data[index]
                                    .foodItems[index1].serves !=
                                '0')
                              Text(
                                '(Serves-${menuData.restaurantMenuData!.data[index].foodItems[index1].serves})',
                                style: const TextStyle(
                                  color: Color(0xFF616161),
                                  fontSize: 11,
                                  fontFamily: ApplicationFont.manropeFontFamily,
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                          ],
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "₹ ${restaurantData.applicablePrice}",
                            style: TextStyle(
                              color: ApplicationColours.headingColor,
                              fontSize: 15,
                              fontFamily: ApplicationFont.manropeFontFamily,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          10.pw,
                          restaurantData.applicablePrice !=
                                  restaurantData.displayActualPrice
                              ? Text(
                                  "₹${restaurantData.displayActualPrice}",
                                  style: const TextStyle(
                                      color: Color.fromARGB(255, 0, 0, 0),
                                      fontSize: 15,
                                      fontFamily:
                                          ApplicationFont.manropeFontFamily,
                                      fontWeight: FontWeight.w400,
                                      decoration: TextDecoration.lineThrough),
                                )
                              : const SizedBox.shrink(),
                        ],
                      ),
                      if (restaurantData.avgRating != '0')
                        Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: ApplicationColours.orangeColor,
                                size: 14,
                              ),
                              const SizedBox(
                                width: 4,
                              ),

                              Text(
                                restaurantData.avgRating,
                                style: const TextStyle(
                                  color: Color(0xFF616161),
                                  fontSize: 11,
                                  fontFamily: ApplicationFont.manropeFontFamily,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              // const Icon(
                              //   Icons.paste,
                              //   color: ApplicationColours.mainColor,
                              //   size: 10,
                              // ),
                              // const SizedBox(
                              //   width: 3,
                              // ),
                              // Text(
                              //   '${menuData.restaurantMenuData!.data[index].foodItems[index1].ordersCount} Orders',
                              //   style: const TextStyle(
                              //     color: Color(0xFF616161),
                              //     fontSize: 12,
                              //     fontFamily: ApplicationFont.manropeFontFamily,
                              //     fontWeight: FontWeight.w500,
                              //   ),
                              // ),
                              // const SizedBox(
                              //   width: 5,
                              // ),
                            ],
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: SizedBox(
                          width: 200,
                          child: Text(
                            restaurantData.description,
                            maxLines: 2,
                            style: const TextStyle(
                              color: Color(0xff595959),
                              fontSize: 10,
                              fontFamily: ApplicationFont.manropeFontFamily,
                              fontWeight: FontWeight.normal,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      5.ph,
                      if (restaurantData.addOns.isNotEmpty ||
                          restaurantData.options.isNotEmpty)
                        const Text(
                          'Customisable',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 10,
                            fontFamily: ApplicationFont.manropeFontFamily,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      if (restaurantData.addOns.isNotEmpty ||
                          restaurantData.options.isNotEmpty)
                        const SizedBox(
                          height: 5,
                        ),
                      restaurantData.tempCartObj.isNotEmpty
                          ? menuData.restaurantMenuData!.data[index]
                                      .foodItems[index1].itemAvailability !=
                                  "Sold Out"
                              ? Container(
                                  height: 32,
                                  decoration: BoxDecoration(
                                    color: ApplicationColours.mainColor,
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      color: ApplicationColours.mainColor,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        InkWell(
                                          child: const Icon(
                                            Icons.remove,
                                            size: 18,
                                            color:
                                                ApplicationColours.whiteColor,
                                          ),
                                          onTap: () {
                                            if (restaurantData
                                                    .tempCartObj.length >
                                                1) {
                                              showDialog(
                                                context: context,
                                                builder:
                                                    (BuildContext context) {
                                                  return AlertDialog(
                                                    contentPadding:
                                                        const EdgeInsets
                                                            .symmetric(
                                                            horizontal: 10,
                                                            vertical: 20),
                                                    // title: Text("Notice"),
                                                    content: const Text(
                                                        "This item has multiple customizations added.\nProceed to cart to remove item"),
                                                    // actionsAlignment: Alignment.,
                                                    actions: [
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .end,
                                                        children: [
                                                          TextButton(
                                                            child: const Text(
                                                              "Cancel",
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .red),
                                                            ),
                                                            onPressed: () {
                                                              Navigator.pop(
                                                                  context);
                                                            },
                                                          ),
                                                          TextButton(
                                                            child: const Text(
                                                              "Go to cart",
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .green),
                                                            ),
                                                            onPressed: () {
                                                              Navigator.pop(
                                                                  context);
                                                              Navigator.push(
                                                                  context,
                                                                  MaterialPageRoute(
                                                                      builder: (context) =>
                                                                          const GetCartTestScreeen(
                                                                            fromScreen:
                                                                                'resturent_menu_list',
                                                                          )));
                                                            },
                                                          ),
                                                        ],
                                                      )
                                                    ],
                                                  );
                                                },
                                              );
                                            } else {
                                              if (restaurantData.tempCartObj[0]
                                                      ['qty'] ==
                                                  '0') {
                                                return;
                                              }
                                              var qty = int.parse(restaurantData
                                                      .tempCartObj[0]['qty']) -
                                                  1;
                                              context
                                                  .read<AddToCartCubit>()
                                                  .updateItemQty(
                                                      id: restaurantData
                                                          .tempCartObj[0]['id'],
                                                      qty: qty.toString(),
                                                      mainIndex: index,
                                                      foodItemIndex: index1,
                                                      enableCountNotifier:
                                                          enableCountNotifier,
                                                      context: context);
                                            }
                                          },
                                        ),
                                        Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10),
                                            child: BlocConsumer<AddToCartCubit,
                                                AddToCartState>(
                                              listener: (context, state) {},
                                              builder: (context, state) {
                                                return BlocBuilder<
                                                    AddToCartCubit,
                                                    AddToCartState>(
                                                  bloc: addToCartCubitInstance,
                                                  builder: (context, state) {
                                                    if (state
                                                        is UpdateCartLoading) {
                                                      if (state.mainIndex ==
                                                              index &&
                                                          state.foodItemIndex ==
                                                              index1) {
                                                        return const SizedBox(
                                                          width: 14,
                                                          height: 14,
                                                          child:
                                                              CircularProgressIndicator(
                                                                  strokeWidth:
                                                                      2.0,
                                                                  color: Colors
                                                                      .white),
                                                        );
                                                      } else {
                                                        return Center(
                                                          child: Text(
                                                            restaurantData
                                                                .totalQty,
                                                            // "${restaurantData.refQty}",
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: const TextStyle(
                                                                fontSize: 14,
                                                                color: ApplicationColours
                                                                    .whiteColor),
                                                          ),
                                                        );
                                                      }
                                                    } else {
                                                      return Text(
                                                        restaurantData.totalQty,
                                                        style: const TextStyle(
                                                            fontSize: 14,
                                                            color:
                                                                ApplicationColours
                                                                    .whiteColor),
                                                      );
                                                    }
                                                  },
                                                );
                                              },
                                            )),
                                        InkWell(
                                          child: const Icon(
                                            Icons.add,
                                            size: 18,
                                            color:
                                                ApplicationColours.whiteColor,
                                          ),
                                          onTap: () {
                                            if (restaurantData
                                                    .addOns.isNotEmpty ||
                                                restaurantData
                                                    .options.isNotEmpty) {
                                              showDialog(
                                                context: context,
                                                builder:
                                                    (BuildContext context) {
                                                  return Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.end,
                                                    children: [
                                                      AlertDialog(
                                                        title: const Text(
                                                            "Notice"),
                                                        content: const Text(
                                                            "Repeat last used customization with "),
                                                        actions: [
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Expanded(
                                                                child:
                                                                    TextButton(
                                                                  onPressed:
                                                                      addNewPress,
                                                                  child:
                                                                      const Text(
                                                                    "Add New",
                                                                    textAlign:
                                                                        TextAlign
                                                                            .start,
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .green),
                                                                  ),
                                                                ),
                                                              ),
                                                              TextButton(
                                                                child:
                                                                    const Text(
                                                                  "No",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .red),
                                                                ),
                                                                onPressed: () {
                                                                  Navigator.pop(
                                                                      context);
                                                                },
                                                              ),
                                                              TextButton(
                                                                child:
                                                                    const Text(
                                                                  "Repeat",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .green),
                                                                ),
                                                                onPressed: () {
                                                                  int tempcartid =
                                                                      restaurantData
                                                                              .tempCartObj
                                                                              .length -
                                                                          1;
                                                                  var qty =
                                                                      int.parse(
                                                                              restaurantData.totalQty) +
                                                                          1;
                                                                  var qty1 =
                                                                      int.parse(restaurantData.tempCartObj[tempcartid]
                                                                              [
                                                                              'qty']) +
                                                                          1;
                                                                  context.read<AddToCartCubit>().updateItemQty(
                                                                      id: restaurantData.tempCartObj[
                                                                              tempcartid]
                                                                          [
                                                                          'id'],
                                                                      qty: qty1
                                                                          .toString(),
                                                                      mainIndex:
                                                                          index,
                                                                      foodItemIndex:
                                                                          index1,
                                                                      enableCountNotifier:
                                                                          enableCountNotifier,
                                                                      context:
                                                                          context);

                                                                  Navigator.pop(
                                                                      context);
                                                                },
                                                              ),
                                                            ],
                                                          )
                                                        ],
                                                      ),
                                                    ],
                                                  );
                                                },
                                              );
                                            } else {
                                              var qty = int.parse(restaurantData
                                                      .tempCartObj[0]['qty']) +
                                                  1;
                                              context
                                                  .read<AddToCartCubit>()
                                                  .updateItemQty(
                                                      id: restaurantData
                                                          .tempCartObj[0]['id'],
                                                      qty: qty.toString(),
                                                      mainIndex: index,
                                                      foodItemIndex: index1,
                                                      enableCountNotifier:
                                                          enableCountNotifier,
                                                      context: context);
                                            }
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              : const Text(
                                  "Currently Not Available",
                                  style: TextStyle(color: Colors.red),
                                )
                          : BlocConsumer<AddToCartCubit, AddToCartState>(
                              listener: (context, addstate) {
                                // TODO: implement listener
                              },
                              builder: (context, addstate) {
                                return BlocBuilder<AddToCartCubit,
                                        AddToCartState>(
                                    bloc: addToCartCubitInstance,
                                    builder: (context, addstate) {
                                      if (addstate is AddToCarLoading) {
                                        if (replaceIndex == index &&
                                            replaceIndex1 == index1) {
                                          return SizedBox(
                                            height: 30,
                                            child: MaterialButton(
                                                onPressed: () async {},
                                                height: 30,
                                                minWidth: 80,
                                                elevation: 0,
                                                shape: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                  borderSide: BorderSide(
                                                    color: ApplicationColours
                                                        .mainColor,
                                                  ),
                                                ),
                                                color: ApplicationColours
                                                    .whiteColor,
                                                child: const Center(
                                                  child: SizedBox(
                                                    height: 12,
                                                    width: 12,
                                                    child:
                                                        CircularProgressIndicator(
                                                            strokeWidth: 2.0,
                                                            color:
                                                                Colors.black),
                                                  ),
                                                )),
                                          );
                                        }
                                      }
                                      return SizedBox(
                                        height: 30,
                                        child: menuData
                                                    .restaurantMenuData!
                                                    .data[index]
                                                    .foodItems[index1]
                                                    .itemAvailability !=
                                                "Sold Out"
                                            ? AddButtonWidget(
                                                onPressed: addPress)
                                            : const Text(
                                                "Currently Not Available",
                                                style: TextStyle(
                                                    color: Colors.red),
                                              ),
                                      );
                                    });
                              },
                            ),
                    ],
                  ),
                  const Spacer(),
                  InkWell(
                    overlayColor: WidgetStateColor.resolveWith(
                        (states) => Colors.transparent),
                    onTap: () {},
                    child: Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 0, vertical: 2),
                          child: ColorFiltered(
                            colorFilter:
                                restaurantData.isRestaurantOpened == 'Closed'
                                    ? const ColorFilter.mode(
                                        Color(0xfff1f1f1),
                                        BlendMode.modulate,
                                      )
                                    : const ColorFilter.mode(
                                        Colors.white,
                                        BlendMode.modulate,
                                      ),
                            child: SizedBox(
                              height: 120,
                              width: 120,
                              child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: NetworkImageWidget(
                                      image: restaurantData.image)),
                            ),
                          ),
                        ),
                        totalPercentage > 0
                            ? Positioned(
                                top: 4,
                                right: 6,
                                child: Container(
                                    width: 35,
                                    height: 35,
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Center(
                                        child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text('$totalPercentage%',
                                            style: const TextStyle(
                                                fontSize: 9.0,
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold)),
                                        const Text('OFF',
                                            style: TextStyle(
                                                fontSize: 9.0,
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold)),
                                      ],
                                    ))),
                              )
                            : const SizedBox.shrink(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Container(
        //   width: double.infinity,
        //   height: 0.5,
        //   color: const Color.fromARGB(255, 233, 233, 233),
        // )
      ],
    );
  }
}

class NoMenuDataFound extends StatelessWidget {
  const NoMenuDataFound({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        80.ph,
        Container(
            width: 200,
            height: 131.77,
            decoration: const BoxDecoration(
                image: DecorationImage(
              image: AssetImage('assets/food_restaurant/image123.png'),
            ))),
        14.ph,
        Text(
          'Oops!',
          style: TextStyle(
            color: ApplicationColours.mainColor,
            fontSize: 20,
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.w600,
          ),
        ),
        const Text(
          'No Products Yet',
          style: TextStyle(
            color: ApplicationColours.darkColor,
            fontSize: 10,
            fontFamily: ApplicationFont.manropeFontFamily,
            fontWeight: FontWeight.w500,
          ),
        )
      ],
    );
  }
}
