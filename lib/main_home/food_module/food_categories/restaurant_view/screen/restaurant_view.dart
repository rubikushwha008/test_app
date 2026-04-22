import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/internet/logic/cubit/internet_check_cubit.dart';
import 'package:willcartfood/internet/screens/no_internet.dart';
import 'package:willcartfood/main_home/food_module/food_categories/food_utils/FoodCategorieComponents.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/add_price/add_price_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/add_to_cart/AddToCart_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/cart_count/bloc/cart_count_bloc.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/check_box/check_boxcubit_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/get_option_price/get_option_price_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/inc_dec/inc_dec_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/radio_button/radio_button_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/restaurant_data_menu.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/logic/restaurant_coupons/restaurant_coupons_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/logic/restaurant_data_test/restaurant_data_test_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/logic/test_restaurant_menu/test_restaurant_menu_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/repository/food_categories_test_repository.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/widgets/add_restaurants_widget.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/widgets/custom_switch_widget.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/widgets/header_widget.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/widgets/restaurant_data_widget.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/widgets/restaurant_menu_list.dart';
import 'package:willcartfood/main_home/food_module/get_cart/cart_hold_values.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/screens/get_cart_test.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/flutter_toast_widget.dart';

import '../../../food_bottom_bar/bottom_bar/food_bottom_sscreen.dart';

class RestaurantViewScreen extends StatefulWidget {
  final String arguments;
  final String? fromRoute;
  RestaurantViewScreen({super.key, required this.arguments, this.fromRoute});

  @override
  State<RestaurantViewScreen> createState() => _RestaurantViewScreenState();
}

class _RestaurantViewScreenState extends State<RestaurantViewScreen>
    with SingleTickerProviderStateMixin {
  late RestaurantDataTestCubit restaurantDataTestCubit;
  late TestRestaurantCouponsCubit couponsTestCubit;
  // late TestRestaurantMenuCubit restaurantMenuTestCubit;
  // late AddToCartCubit addToCartCubitInstance;
  // late CartCountBloc cartCountBlocInstance;
  int targetIndex = 1;
  String address = '';
  late Animation<double> _animation;
  late AnimationController _animationController;
  final ScrollController _scrollController = ScrollController();
  int selectedMenuIndex = 0;
  final itemController = ItemScrollController();
  final ItemPositionsListener _itemPositionsListener =
      ItemPositionsListener.create();
  int ReplaceIndex = -1;
  int ReplaceIndex1 = -1;
  final authPref = AuthenticationTokenSharedPref();
  bool replaceModalOpen = false;
  bool isMenuClicked = false;
  @override
  void initState() {
    restaurantDataTestCubit =
        RestaurantDataTestCubit(FoodCategoriesTestRepository());
    couponsTestCubit =
        TestRestaurantCouponsCubit(FoodCategoriesTestRepository());
    // restaurantMenuTestCubit =
    //     TestRestaurantMenuCubit(FoodCategoriesTestRepository());
    context.read<CartCountBloc>().add(getCartCount());
    context.read<AddToCartCubit>().setInitialState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _animation =
        Tween<double>(begin: 0.8, end: 1).animate(_animationController);
    _animationController.forward();
    getAddress();
    restaurantDataTestCubit.fetchRestaurantData(widget.arguments, 'mobile');
    couponsTestCubit.fetchCouponsData(widget.arguments, 'mobile');
    context
        .read<TestRestaurantMenuCubit>()
        .fetchRestaurantMenuData(widget.arguments, 'mobile');

    setState(() {
      replaceModalOpen = false;
      CartTempHoldValues.seoUrl = widget.arguments;
    });

    super.initState();
  }

  void getAddress() async {
    final addressdata = await authPref.getAddress();
    if (mounted) {
      setState(() {
        address = addressdata ?? '';
        print("addressdata $address");
      });
    }
  }

  @override
  void dispose() {
    print("dispose");
    // restaurantDataTestCubit.close();
    // couponsTestCubit.close();
    // restaurantMenuTestCubit.close();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InternetCheckCubit, InternetCheckState>(
      builder: (context, internetCheckState) {
        if (internetCheckState.disconnected) {
          return const NoInterNetScreen();
        } else {
          return MultiBlocProvider(
              providers: [
                BlocProvider.value(value: restaurantDataTestCubit),
                BlocProvider.value(value: couponsTestCubit),
              ],
              child: BlocBuilder<InternetCheckCubit, InternetCheckState>(
                builder: (context, internetCheckState) {
                  if (internetCheckState.disconnected) {
                    return const NoInterNetScreen();
                  } else {
                    return RefreshIndicator(
                      onRefresh: () async {
                        context
                            .read<TestRestaurantMenuCubit>()
                            .fetchRestaurantMenuData(
                                widget.arguments, 'mobile');
                      },
                      child: Scaffold(
                          backgroundColor: Colors.white,
                          body: CustomScrollView(
                              controller: _scrollController,
                              slivers: <Widget>[
                                SliverAppBar(
                                  elevation: 0,
                                  expandedHeight: 260,
                                  title: Container(
                                    color: ApplicationColours.mainColor,
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                          top: 10.5,
                                          right: 0,
                                          left: 0,
                                          bottom: 8),
                                      child: Row(
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              print(widget.fromRoute);
                                              if (widget.fromRoute ==
                                                  'cart_view') {
                                                Navigator.pushAndRemoveUntil(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          const FoodBottomBar()),
                                                  (route) => false,
                                                );
                                              } else {
                                                Navigator.pushAndRemoveUntil(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          const FoodBottomBar()),
                                                  (route) => false,
                                                );
                                              }
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                  color:
                                                      const Color(0xffECECEC),
                                                  borderRadius:
                                                      BorderRadius.circular(6)),
                                              height: 30,
                                              width: 30,
                                              child: const Icon(
                                                Icons.chevron_left,
                                                color: ApplicationColours
                                                    .darkColor,
                                              ),
                                            ),
                                          ),
                                          const Spacer(),
                                          CartButtonWidget(
                                            cartCountBlocInstance:
                                                context.read<CartCountBloc>(),
                                          ),
                                          HeadInfoWidget(
                                            arguments: widget.arguments,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  floating: true,
                                  pinned: true,
                                  backgroundColor: ApplicationColours.mainColor,
                                  titleSpacing: 15,
                                  leadingWidth: 5,
                                  automaticallyImplyLeading: false,
                                  flexibleSpace: FlexibleSpaceBar(
                                    background: Container(
                                      width: double.infinity,
                                      color: ApplicationColours
                                          .mainColor, // green background base
                                      child: Column(
                                        children: [
                                          const SizedBox(
                                              height:
                                                  90), // space below SliverAppBar title

                                          Expanded(
                                            child: Container(
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                color: ApplicationColours
                                                    .mainColor,
                                                borderRadius:
                                                    const BorderRadius.only(
                                                  bottomLeft:
                                                      Radius.circular(25),
                                                  bottomRight:
                                                      Radius.circular(25),
                                                ),
                                              ),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 15,
                                                  vertical: 10,
                                                ),
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            9),
                                                  ),
                                                  child: BlocBuilder<
                                                      RestaurantDataTestCubit,
                                                      RestaurantDataTestState>(
                                                    builder: (context,
                                                        addressState) {
                                                      if (addressState
                                                          .dataLoading) {
                                                        return const AddressShimmer();
                                                      }
                                                      if (addressState
                                                              .restaurantAddressData !=
                                                          null) {
                                                        return AddressWidget(
                                                          addressData: addressState
                                                              .restaurantAddressData!
                                                              .resturantData,
                                                          address: address,
                                                        );
                                                      }
                                                      return const SizedBox
                                                          .shrink();
                                                    },
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SliverToBoxAdapter(
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        bottom: 70.0, top: 10),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        BlocBuilder<TestRestaurantCouponsCubit,
                                            TestRestaurantCouponsState>(
                                          builder: (context, couponState) {
                                            int currentPageIndex =
                                                couponState.currentIndex!;
                                            if (couponState.couponsData !=
                                                null) {
                                              return RestaurantCouponsWidegt(
                                                couponData:
                                                    couponState.couponsData!,
                                                currentPageIndex:
                                                    currentPageIndex,
                                                onChanged: (value) {
                                                  context
                                                      .read<
                                                          TestRestaurantCouponsCubit>()
                                                      .changePage(value);
                                                },
                                              );
                                            } else {
                                              return const SizedBox.shrink();
                                            }
                                          },
                                        ),
                                        BlocBuilder<RestaurantDataTestCubit,
                                            RestaurantDataTestState>(
                                          builder: (context, dataState) {
                                            if (dataState
                                                    .restaurantAddressData !=
                                                null) {
                                              if (dataState
                                                      .restaurantAddressData!
                                                      .resturantData
                                                      .foodType ==
                                                  "Non Veg") {
                                                return Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                              left: 15),
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(25),
                                                          border: Border.all(
                                                              width: 1,
                                                              color: Colors.grey
                                                                  .shade300)),
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 10,
                                                                vertical: 8),
                                                        child: Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Image.asset(
                                                              'assets/images/nonveg.png',
                                                              height: 12,
                                                              width: 12,
                                                            ),
                                                            const SizedBox(
                                                              width: 5,
                                                            ),
                                                            const Text(
                                                                "Non Veg",
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .red,
                                                                    fontSize:
                                                                        14,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500))
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    InkWell(
                                                      onTap: () {
                                                        context
                                                            .read<
                                                                TestRestaurantMenuCubit>()
                                                            .changeBestSellerStatus();
                                                      },
                                                      child: BlocBuilder<
                                                          TestRestaurantMenuCubit,
                                                          TestRestaurantMenuState>(
                                                        builder: (context,
                                                            menuState) {
                                                          return Container(
                                                            margin:
                                                                const EdgeInsets
                                                                    .only(
                                                                    left: 10),
                                                            decoration: BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                border: Border.all(
                                                                    width: 1,
                                                                    color: menuState.bestSellerStatus ==
                                                                            false
                                                                        ? Colors
                                                                            .grey
                                                                            .shade300
                                                                        : ApplicationColours
                                                                            .greenColor)),
                                                            child: Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          10,
                                                                      vertical:
                                                                          8),
                                                              child: Text(
                                                                  "Best Seller",
                                                                  style: TextStyle(
                                                                      color: menuState
                                                                                  .bestSellerStatus ==
                                                                              false
                                                                          ? const Color(
                                                                              0xff5E5E5E)
                                                                          : ApplicationColours
                                                                              .greenColor,
                                                                      fontSize:
                                                                          10,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500)),
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                    // 10.pw,
                                                    // Transform.translate(
                                                    //   offset:
                                                    //       const Offset(0, -5),
                                                    //   child: GestureDetector(
                                                    //     onTap: () {
                                                    //       Fluttertoast.showToast(
                                                    //           msg:
                                                    //               "Coming soon",
                                                    //           toastLength: Toast
                                                    //               .LENGTH_SHORT,
                                                    //           gravity:
                                                    //               ToastGravity
                                                    //                   .BOTTOM,
                                                    //           timeInSecForIosWeb:
                                                    //               1,
                                                    //           backgroundColor:
                                                    //               Colors.black,
                                                    //           textColor:
                                                    //               Colors.white,
                                                    //           fontSize: 12.0);
                                                    //     },
                                                    //     child: Image.asset(
                                                    //         PNGAssetsImages
                                                    //             .cateringNew,
                                                    //         width: 125,
                                                    //         height: 45),
                                                    //   ),
                                                    // )
                                                  ],
                                                );
                                              } else if (dataState
                                                      .restaurantAddressData!
                                                      .resturantData
                                                      .foodType ==
                                                  "Veg") {
                                                return Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                              left: 15),
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(25),
                                                          border: Border.all(
                                                              width: 1,
                                                              color: Colors.grey
                                                                  .shade300)),
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 10,
                                                                vertical: 8),
                                                        child: Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Image.asset(
                                                              'assets/home_page/icon11.png',
                                                              height: 12,
                                                              width: 12,
                                                            ),
                                                            const SizedBox(
                                                              width: 5,
                                                            ),
                                                            Text("Pure Veg",
                                                                style: TextStyle(
                                                                    color: ApplicationColours
                                                                        .mainColor,
                                                                    fontSize:
                                                                        14,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500))
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    InkWell(
                                                      onTap: () {
                                                        context
                                                            .read<
                                                                TestRestaurantMenuCubit>()
                                                            .changeBestSellerStatus();
                                                      },
                                                      child: BlocBuilder<
                                                          TestRestaurantMenuCubit,
                                                          TestRestaurantMenuState>(
                                                        builder: (context,
                                                            menuState) {
                                                          return Container(
                                                            margin:
                                                                const EdgeInsets
                                                                    .only(
                                                                    left: 10),
                                                            decoration: BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                border: Border.all(
                                                                    width: 1,
                                                                    color: menuState.bestSellerStatus ==
                                                                            false
                                                                        ? Colors
                                                                            .grey
                                                                            .shade300
                                                                        : ApplicationColours
                                                                            .greenColor)),
                                                            child: Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          10,
                                                                      vertical:
                                                                          8),
                                                              child: Text(
                                                                  "Best Seller",
                                                                  style: TextStyle(
                                                                      color: menuState
                                                                                  .bestSellerStatus ==
                                                                              false
                                                                          ? const Color(
                                                                              0xff5E5E5E)
                                                                          : ApplicationColours
                                                                              .greenColor,
                                                                      fontSize:
                                                                          10,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500)),
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                    // 10.pw,
                                                    // Transform.translate(
                                                    //   offset:
                                                    //       const Offset(0, -5),
                                                    //   child: GestureDetector(
                                                    //     onTap: () {
                                                    //       Fluttertoast.showToast(
                                                    //           msg:
                                                    //               "Coming soon",
                                                    //           toastLength: Toast
                                                    //               .LENGTH_SHORT,
                                                    //           gravity:
                                                    //               ToastGravity
                                                    //                   .BOTTOM,
                                                    //           timeInSecForIosWeb:
                                                    //               1,
                                                    //           backgroundColor:
                                                    //               Colors.black,
                                                    //           textColor:
                                                    //               Colors.white,
                                                    //           fontSize: 12.0);
                                                    //     },
                                                    //     child: Image.asset(
                                                    //         PNGAssetsImages
                                                    //             .cateringNew,
                                                    //         width: 125,
                                                    //         height: 45),
                                                    //   ),
                                                    // )
                                                  ],
                                                );
                                              } else {
                                                return BlocBuilder<
                                                    TestRestaurantMenuCubit,
                                                    TestRestaurantMenuState>(
                                                  builder:
                                                      (context, menuState) {
                                                    if (menuState
                                                            .restaurantMenuData !=
                                                        null) {
                                                      return Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 16,
                                                                vertical: 3),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                border:
                                                                    Border.all(
                                                                  color: const Color(
                                                                      0xffAEAEAE),
                                                                ),
                                                              ),
                                                              child: Padding(
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    vertical: 2,
                                                                    horizontal:
                                                                        4),
                                                                child:
                                                                    CustomSwitch(
                                                                  switchValue:
                                                                      menuState
                                                                          .nonVegStatus,
                                                                  onTap: () {
                                                                    context
                                                                        .read<
                                                                            TestRestaurantMenuCubit>()
                                                                        .changeStatus(
                                                                            'Non Veg');
                                                                  },
                                                                ),
                                                              ),
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          10),
                                                              child: Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              5),
                                                                  border: Border
                                                                      .all(
                                                                    color: const Color(
                                                                        0xffAEAEAE),
                                                                  ),
                                                                ),
                                                                child: Padding(
                                                                  padding: const EdgeInsets
                                                                      .symmetric(
                                                                      vertical:
                                                                          2,
                                                                      horizontal:
                                                                          4),
                                                                  child:
                                                                      CustomSwitch(
                                                                    switchValue:
                                                                        menuState
                                                                            .vegStatus,
                                                                    color: ApplicationColours
                                                                        .greenColor,
                                                                    onTap: () {
                                                                      context
                                                                          .read<
                                                                              TestRestaurantMenuCubit>()
                                                                          .changeStatus(
                                                                              'Veg');
                                                                    },
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            InkWell(
                                                              onTap: () {
                                                                context
                                                                    .read<
                                                                        TestRestaurantMenuCubit>()
                                                                    .changeBestSellerStatus();
                                                              },
                                                              child: Container(
                                                                margin:
                                                                    const EdgeInsets
                                                                        .only(
                                                                        left:
                                                                            0),
                                                                decoration: BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .circular(
                                                                                5),
                                                                    border: Border.all(
                                                                        width:
                                                                            1,
                                                                        color: menuState.bestSellerStatus ==
                                                                                false
                                                                            ? Colors.grey.shade300
                                                                            : ApplicationColours.greenColor)),
                                                                child: Padding(
                                                                  padding: const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          10,
                                                                      vertical:
                                                                          8),
                                                                  child: Text(
                                                                      "Best Seller",
                                                                      style: TextStyle(
                                                                          color: menuState.bestSellerStatus == false
                                                                              ? const Color(
                                                                                  0xff5E5E5E)
                                                                              : ApplicationColours
                                                                                  .greenColor,
                                                                          fontSize:
                                                                              10,
                                                                          fontWeight:
                                                                              FontWeight.w500)),
                                                                ),
                                                              ),
                                                            ),
                                                            // 10.pw,
                                                            // Transform.translate(
                                                            //   offset:
                                                            //       const Offset(
                                                            //           0, -5),
                                                            //   child:
                                                            //       GestureDetector(
                                                            //     onTap: () {
                                                            //       Fluttertoast.showToast(
                                                            //           msg:
                                                            //               "Coming soon",
                                                            //           toastLength:
                                                            //               Toast
                                                            //                   .LENGTH_SHORT,
                                                            //           gravity: ToastGravity
                                                            //               .BOTTOM,
                                                            //           timeInSecForIosWeb:
                                                            //               1,
                                                            //           backgroundColor:
                                                            //               Colors
                                                            //                   .black,
                                                            //           textColor:
                                                            //               Colors
                                                            //                   .white,
                                                            //           fontSize:
                                                            //               12.0);
                                                            //     },
                                                            //     child: Image.asset(
                                                            //         PNGAssetsImages
                                                            //             .cateringNew,
                                                            //         width: 125,
                                                            //         height: 45),
                                                            //   ),
                                                            // )
                                                          ],
                                                        ),
                                                      );
                                                    } else {
                                                      return const SizedBox
                                                          .shrink();
                                                    }
                                                  },
                                                );
                                              }
                                            } else {
                                              return const SizedBox.shrink();
                                            }
                                          },
                                        ),
                                        BlocListener<AddToCartCubit,
                                            AddToCartState>(
                                          listener: (context, cartState) {
                                            print("cart $cartState");
                                            if (cartState
                                                is CartClearedSuccessState) {
                                              final state = context
                                                  .read<
                                                      TestRestaurantMenuCubit>()
                                                  .state;
                                              if (state
                                                      .restaurantMenuData!
                                                      .data[ReplaceIndex]
                                                      .foodItems[ReplaceIndex1]
                                                      .isRestaurantOpened ==
                                                  'Closed') {
                                                FlutterToast.show(context,
                                                    'Currently Kitchen is closed');
                                                return;
                                              }

                                              // print(
                                              //     "11111111...${CartState.CartDiffRestaurant}");
                                              var diffItemHoldData =
                                                  cartState.diffcartitem;
                                              if (diffItemHoldData != null) {
                                                context.read<AddToCartCubit>().addToCart(
                                                    context: context,
                                                    restaurantsId:
                                                        diffItemHoldData!
                                                            .restaurantsId,
                                                    restaurantFoodItemsId:
                                                        diffItemHoldData!
                                                            .restaurantFoodItemsId,
                                                    restaurantFoodItemOptionsId:
                                                        diffItemHoldData!
                                                            .restaurantFoodItemOptionsId,
                                                    restaurantFoodItemAddonsId:
                                                        diffItemHoldData!
                                                            .restaurantFoodItemAddonsId,
                                                    qty: diffItemHoldData.qty,
                                                    mainIndex: diffItemHoldData
                                                        .mainIndex,
                                                    itemIndex: diffItemHoldData
                                                        .itemIndex);
                                              }

                                              CartTempHoldValues
                                                  .cookingRequests = "";
                                              CartTempHoldValues
                                                  .deliveryInstructions = [];
                                              CartTempHoldValues
                                                  .cookingRequests = "";
                                              CartTempHoldValues
                                                  .appliedSmileAmount = "";
                                              CartTempHoldValues
                                                  .appliedCustomerAddressId = '';
                                              print('Cart Cleared');
                                              Navigator.pop(context);
                                            }
                                            if (cartState
                                                is CartClearedErrorState) {
                                              print(cartState.error);
                                              Navigator.pop(context);
                                            }
                                            if (cartState
                                                    is AddToCartDataFound ||
                                                cartState
                                                    is UpdateCartSuccess ||
                                                cartState
                                                    is CartClearedSuccessState) {
                                              context
                                                  .read<CartCountBloc>()
                                                  .add(getCartCount());
                                            }
                                            if (cartState
                                                is AddToCartDiffRestaurant) {
                                              print("RUbi $replaceModalOpen");

                                              if (replaceModalOpen == false) {
                                                replaceModalOpen = true;
                                                showDialog(
                                                    context: context,
                                                    builder:
                                                        (BuildContext context) {
                                                      return ReplaceItemWidegt(
                                                          onPressed: () async {
                                                        print(
                                                            "replace clicked*********");

                                                        context
                                                            .read<
                                                                AddToCartCubit>()
                                                            .ClearCart(cartState
                                                                .CartDiffRestaurant);
                                                        // context
                                                        //     .read<
                                                        //         AddToCartCubit>()
                                                        //     .ClearCart();
                                                        //     if (state
                                                        //             .restaurantMenuData!
                                                        //             .data[
                                                        //                 ReplaceIndex]
                                                        //             .foodItems[
                                                        //                 ReplaceIndex1]
                                                        //             .isRestaurantOpened ==
                                                        //         'Closed') {
                                                        //       FlutterToast.show(
                                                        //           context,
                                                        //           'Currently Kitchen is closed');
                                                        //       return;
                                                        //     }
                                                        //     print(
                                                        //         "11111111...${cartState.CartDiffRestaurant.restaurantsId}");
                                                        //     var diffItemHoldData =
                                                        //         cartState
                                                        //             .CartDiffRestaurant;
                                                        //     context.read<AddToCartCubit>().addToCart(
                                                        //         restaurantsId:
                                                        //             diffItemHoldData
                                                        //                 .restaurantsId,
                                                        //         restaurantFoodItemsId:
                                                        //             diffItemHoldData
                                                        //                 .restaurantFoodItemsId,
                                                        //         restaurantFoodItemOptionsId:
                                                        //             diffItemHoldData
                                                        //                 .restaurantFoodItemOptionsId,
                                                        //         restaurantFoodItemAddonsId:
                                                        //             diffItemHoldData
                                                        //                 .restaurantFoodItemAddonsId,
                                                        //         qty:
                                                        //             diffItemHoldData
                                                        //                 .qty,
                                                        //         mainIndex:
                                                        //             diffItemHoldData
                                                        //                 .mainIndex,
                                                        //         itemIndex:
                                                        //             diffItemHoldData
                                                        //                 .itemIndex);
                                                      });
                                                    });
                                              }
                                            } else if (cartState
                                                is UpdateCartSuccess) {
                                              setState(() {
                                                if (cartState.qty == '0') {
                                                  final state = context
                                                      .read<
                                                          TestRestaurantMenuCubit>()
                                                      .state;
                                                  state
                                                      .restaurantMenuData!
                                                      .data[cartState.mainIndex]
                                                      .foodItems[cartState
                                                          .foodItemIndex]
                                                      .tempCartObj = [];
                                                  state
                                                      .restaurantMenuData!
                                                      .data[cartState.mainIndex]
                                                      .foodItems[cartState
                                                          .foodItemIndex]
                                                      .totalQty = '0';
                                                } else {
                                                  final state = context
                                                      .read<
                                                          TestRestaurantMenuCubit>()
                                                      .state;
                                                  // Always set to the new quantity from backend
                                                  int qtyIndex = state
                                                          .restaurantMenuData!
                                                          .data[cartState
                                                              .mainIndex]
                                                          .foodItems[cartState
                                                              .foodItemIndex]
                                                          .tempCartObj
                                                          .length -
                                                      1;
                                                  state
                                                          .restaurantMenuData!
                                                          .data[cartState.mainIndex]
                                                          .foodItems[cartState
                                                              .foodItemIndex]
                                                          .tempCartObj[qtyIndex]
                                                      ['qty'] = cartState.qty;
                                                  state
                                                      .restaurantMenuData!
                                                      .data[cartState.mainIndex]
                                                      .foodItems[cartState
                                                          .foodItemIndex]
                                                      .totalQty = cartState.qty;
                                                }
                                              });
                                            }
                                            if (cartState
                                                is AddToCartDataFound) {
                                              final state = context
                                                  .read<
                                                      TestRestaurantMenuCubit>()
                                                  .state;
                                              Map<String, dynamic> someMap = {};
                                              someMap.addAll({
                                                "id":
                                                    cartState.tempcartmodel.id,
                                                "restaurant_food_items_id":
                                                    cartState.tempcartmodel
                                                        .restaurantFoodItemsId,
                                                "restaurant_food_item_options_id":
                                                    cartState.tempcartmodel
                                                        .restaurantFoodItemOptionsId,
                                                "restaurant_food_item_addons_id":
                                                    cartState.tempcartmodel
                                                        .restaurantFoodItemAddonsId,
                                                "qty": '1'
                                              });

                                              setState(() {
                                                state
                                                    .restaurantMenuData!
                                                    .data[cartState.mainIndex]
                                                    .foodItems[
                                                        cartState.itemIndex]
                                                    .tempCartObj
                                                    .add(someMap);
                                                print(state
                                                    .restaurantMenuData!
                                                    .data[cartState.mainIndex]
                                                    .foodItems[
                                                        cartState.itemIndex]
                                                    .tempCartObj);
                                              });
                                            }

                                            if (cartState is CartData) {}
                                          },
                                          child: BlocBuilder<
                                              TestRestaurantMenuCubit,
                                              TestRestaurantMenuState>(
                                            builder: (context, state) {
                                              return state.dataLoading == true
                                                  ? const RestaurantMenuListShimmer()
                                                  : ScrollablePositionedList
                                                      .builder(
                                                      itemScrollController:
                                                          itemController,
                                                      itemPositionsListener:
                                                          _itemPositionsListener,
                                                      physics:
                                                          const NeverScrollableScrollPhysics(),
                                                      shrinkWrap: true,
                                                      itemCount: state
                                                          .restaurantMenuData!
                                                          .data
                                                          .length,
                                                      itemBuilder:
                                                          (context, index) {
                                                        return state
                                                                .restaurantMenuData!
                                                                .data[index]
                                                                .foodItems
                                                                .isEmpty
                                                            ? const SizedBox
                                                                .shrink()
                                                            : Column(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  FoodCategoriesTestRepository().showLabelStatus(
                                                                          state
                                                                              .vegStatus,
                                                                          state
                                                                              .nonVegStatus,
                                                                          state
                                                                              .others,
                                                                          state
                                                                              .restaurantMenuData!
                                                                              .data[
                                                                                  index]
                                                                              .foodItems)
                                                                      ? Align(
                                                                          alignment:
                                                                              Alignment.centerLeft,
                                                                          child:
                                                                              Padding(
                                                                            padding: const EdgeInsets.only(
                                                                                left: 15.0,
                                                                                top: 5.0,
                                                                                right: 5.0),
                                                                            child:
                                                                                Row(
                                                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                              children: [
                                                                                SizedBox(width: MediaQuery.sizeOf(context).width * 0.8, child: Text('${state.restaurantMenuData!.data[index].name.toUpperCase()} (${state.restaurantMenuData!.data[index].foodItems.length})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.0, color: Colors.black))),
                                                                                InkWell(
                                                                                  onTap: () {
                                                                                    print(index);
                                                                                    context.read<TestRestaurantMenuCubit>().toggleExpansion(index);
                                                                                  },
                                                                                  child: Icon(
                                                                                    state.restaurantMenuData!.data[index].isExpanded == true ? Icons.keyboard_arrow_down_outlined : Icons.keyboard_arrow_up_outlined,
                                                                                    size: 25,
                                                                                  ),
                                                                                )
                                                                              ],
                                                                            ),
                                                                          ),
                                                                        )
                                                                      : const SizedBox
                                                                          .shrink(),
                                                                  if (state
                                                                          .restaurantMenuData!
                                                                          .data[
                                                                              index]
                                                                          .isExpanded ==
                                                                      true)
                                                                    ListView
                                                                        .builder(
                                                                      padding:
                                                                          EdgeInsets
                                                                              .zero,
                                                                      shrinkWrap:
                                                                          true,
                                                                      physics:
                                                                          const NeverScrollableScrollPhysics(),
                                                                      itemCount: state
                                                                          .restaurantMenuData!
                                                                          .data[
                                                                              index]
                                                                          .foodItems
                                                                          .length,
                                                                      itemBuilder:
                                                                          (context,
                                                                              index1) {
                                                                        late bool
                                                                            showDialog;
                                                                        var restaurantData = state
                                                                            .restaurantMenuData!
                                                                            .data[index]
                                                                            .foodItems[index1];

                                                                        var addPriceCubit =
                                                                            context.read<AddPriceCubit>();
                                                                        var myCheckBoxCubit =
                                                                            context.read<CheckBoxCubit>();
                                                                        var defaultSet =
                                                                            context.read<IncDecCubit>();
                                                                        var radioButtonCubit =
                                                                            context.read<RadioButtonCubit>();
                                                                        if (restaurantData.addOns.isNotEmpty ||
                                                                            restaurantData.options.isNotEmpty) {
                                                                          showDialog =
                                                                              true;
                                                                        } else {
                                                                          showDialog =
                                                                              false;
                                                                        }
                                                                        if (state.vegStatus == false &&
                                                                            state.nonVegStatus ==
                                                                                false &&
                                                                            state.bestSellerStatus ==
                                                                                true &&
                                                                            restaurantData.isBestseller ==
                                                                                '1') {
                                                                          print(
                                                                              "Best Seller");
                                                                          print(state
                                                                              .restaurantMenuData!
                                                                              .data[index]
                                                                              .foodItems[index1]);
                                                                          print(
                                                                              index);
                                                                          print(
                                                                              index1);
                                                                          return menuList(
                                                                              state,
                                                                              index,
                                                                              context,
                                                                              showDialog,
                                                                              index1,
                                                                              addPriceCubit: addPriceCubit,
                                                                              myCheckBoxCubit: myCheckBoxCubit,
                                                                              defaultSet: defaultSet,
                                                                              radioButtonCubit: radioButtonCubit);
                                                                        } else if (state.vegStatus &&
                                                                            restaurantData.foodType ==
                                                                                "Veg" &&
                                                                            state.bestSellerStatus ==
                                                                                false) {
                                                                          print(
                                                                              "Veg");
                                                                          return menuList(
                                                                              state,
                                                                              index,
                                                                              context,
                                                                              showDialog,
                                                                              index1,
                                                                              addPriceCubit: addPriceCubit,
                                                                              myCheckBoxCubit: myCheckBoxCubit,
                                                                              defaultSet: defaultSet,
                                                                              radioButtonCubit: radioButtonCubit);
                                                                        } else if (state.vegStatus &&
                                                                            restaurantData.foodType ==
                                                                                "Veg" &&
                                                                            state.bestSellerStatus ==
                                                                                true &&
                                                                            restaurantData.isBestseller ==
                                                                                '1') {
                                                                          print(
                                                                              "Veg");
                                                                          return menuList(
                                                                              state,
                                                                              index,
                                                                              context,
                                                                              showDialog,
                                                                              index1,
                                                                              addPriceCubit: addPriceCubit,
                                                                              myCheckBoxCubit: myCheckBoxCubit,
                                                                              defaultSet: defaultSet,
                                                                              radioButtonCubit: radioButtonCubit);
                                                                        } else if (state.nonVegStatus &&
                                                                            restaurantData.foodType ==
                                                                                "Non Veg" &&
                                                                            state.bestSellerStatus ==
                                                                                false) {
                                                                          print(
                                                                              "Non Veg");
                                                                          return menuList(
                                                                              state,
                                                                              index,
                                                                              context,
                                                                              showDialog,
                                                                              index1,
                                                                              addPriceCubit: addPriceCubit,
                                                                              myCheckBoxCubit: myCheckBoxCubit,
                                                                              defaultSet: defaultSet,
                                                                              radioButtonCubit: radioButtonCubit);
                                                                        } else if (state.nonVegStatus &&
                                                                            restaurantData.foodType ==
                                                                                "Non Veg" &&
                                                                            state.bestSellerStatus ==
                                                                                true &&
                                                                            restaurantData.isBestseller ==
                                                                                '1') {
                                                                          print(
                                                                              "Non Veg");
                                                                          return menuList(
                                                                              state,
                                                                              index,
                                                                              context,
                                                                              showDialog,
                                                                              index1,
                                                                              addPriceCubit: addPriceCubit,
                                                                              myCheckBoxCubit: myCheckBoxCubit,
                                                                              defaultSet: defaultSet,
                                                                              radioButtonCubit: radioButtonCubit);
                                                                        } else if (state.vegStatus == false &&
                                                                            state.nonVegStatus ==
                                                                                false &&
                                                                            state.bestSellerStatus ==
                                                                                false) {
                                                                          return menuList(
                                                                              state,
                                                                              index,
                                                                              context,
                                                                              showDialog,
                                                                              index1,
                                                                              addPriceCubit: addPriceCubit,
                                                                              myCheckBoxCubit: myCheckBoxCubit,
                                                                              defaultSet: defaultSet,
                                                                              radioButtonCubit: radioButtonCubit);
                                                                        }

                                                                        if (state
                                                                            .restaurantMenuData!
                                                                            .data
                                                                            .isEmpty) {
                                                                          return const NoMenuDataFound();
                                                                        }
                                                                        return Container();
                                                                      },
                                                                    ),
                                                                ],
                                                              );
                                                      },
                                                    );
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              ]),
                          bottomNavigationBar:
                              BlocBuilder<CartCountBloc, CartCountState>(
                            bloc: context.read<CartCountBloc>(),
                            builder: (context, cartCountState) {
                              if (cartCountState
                                  is cartCountDetailsLoadedSuccess) {
                                var cartCountSubtotal =
                                    cartCountState.cartCountModel.subTotal;
                                var cartCountCount =
                                    cartCountState.cartCountModel.count;
                                return ViewCartWidget(
                                    from: '',
                                    addToCartCubitInstance:
                                        context.read<AddToCartCubit>(),
                                    cartCountCount: cartCountCount,
                                    onTap: () {
                                      Navigator.pop(context);
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  const GetCartTestScreeen(
                                                    fromScreen:
                                                        'restarunt_view',
                                                  )));
                                    },
                                    cartCountSubtotal: cartCountSubtotal);
                              }
                              return const SizedBox.shrink();
                            },
                          ),
                          floatingActionButton: FloatingActionButton(
                            onPressed: () {
                              setState(() {
                                isMenuClicked = !isMenuClicked;
                              });
                            },
                            backgroundColor: isMenuClicked
                                ? ApplicationColours.whiteColor
                                : ApplicationColours.mainColor,
                            child: BlocBuilder<TestRestaurantMenuCubit,
                                TestRestaurantMenuState>(
                              builder: (context, state) {
                                if (state.dataLoading == true) {
                                  return Container();
                                }
                                if (state.restaurantMenuData != null) {
                                  return Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: PopupMenuButton<String>(
                                      onOpened: () {
                                        setState(() {
                                          isMenuClicked = !isMenuClicked;
                                        });
                                      },
                                      onCanceled: () {
                                        setState(() {
                                          isMenuClicked = !isMenuClicked;
                                        });
                                        print("Cancelled$isMenuClicked");
                                      },
                                      padding: const EdgeInsets.all(0.0),
                                      color: ApplicationColours
                                          .walletTranstionsCard,
                                      shadowColor: Colors.black,
                                      itemBuilder: (BuildContext context) {
                                        return state.restaurantMenuData!.data
                                            .map((entry) {
                                          final isSelected =
                                              selectedMenuIndex ==
                                                  state.restaurantMenuData!.data
                                                      .indexOf(entry);
                                          return PopupMenuItem<String>(
                                            height: 40,
                                            value: entry.id,
                                            child: Row(
                                              children: [
                                                SizedBox(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.5,
                                                  child: Text(
                                                    entry.name,
                                                    maxLines: 2,
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      fontWeight: isSelected
                                                          ? FontWeight.bold
                                                          : FontWeight.w400,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                ),
                                                // const Spacer(),
                                                // Text(
                                                //   entry.foodItems.length
                                                //       .toString(),
                                                //   style: TextStyle(
                                                //     fontSize: 14,
                                                //     fontWeight: isSelected
                                                //         ? FontWeight.bold
                                                //         : FontWeight.w400,
                                                //     color: ApplicationColours
                                                //         .headingColor,
                                                //   ),
                                                // )
                                              ],
                                            ),
                                            onTap: () {
                                              setState(() {
                                                isMenuClicked = !isMenuClicked;
                                                targetIndex = state
                                                    .restaurantMenuData!.data
                                                    .indexOf(entry);
                                                // Set all isExpanded properties to true
                                                for (var item in state
                                                    .restaurantMenuData!.data) {
                                                  item.isExpanded = true;
                                                }
                                              });
                                              _scrollToIndex(
                                                  context,
                                                  state.restaurantMenuData!.data
                                                      .indexOf(entry),
                                                  entry.foodItems,
                                                  state.restaurantMenuData!);

                                              // Navigator.pop(context);
                                            },
                                          );
                                        }).toList();
                                      },
                                      elevation: 1000,
                                      offset: const Offset(-50, -150),
                                      constraints: const BoxConstraints(
                                        maxHeight: 200,
                                        maxWidth: 230,
                                        minWidth: 230,
                                      ),
                                      shape: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(4),
                                        borderSide: BorderSide.none,
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                            'assets/home_page/menu_icon.svg',
                                            colorFilter: isMenuClicked
                                                ? ColorFilter.mode(
                                                    ApplicationColours
                                                        .mainColor,
                                                    BlendMode.srcIn)
                                                : const ColorFilter.mode(
                                                    Colors.white,
                                                    BlendMode.srcIn),
                                          ),
                                          5.ph,
                                          Text(
                                            "MENU",
                                            style: TextStyle(
                                              fontSize: 8,
                                              fontWeight: FontWeight.bold,
                                              color: isMenuClicked
                                                  ? ApplicationColours.mainColor
                                                  : ApplicationColours
                                                      .whiteColor,
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                } else {
                                  return const SizedBox.shrink();
                                }
                              },
                            ),
                          )),
                    );
                  }
                },
              ));
        }
      },
    );
  }

  MenuDataListWidget menuList(TestRestaurantMenuState state, int index,
      BuildContext context, bool showCart, int index1,
      {required AddPriceCubit addPriceCubit,
      required CheckBoxCubit myCheckBoxCubit,
      required IncDecCubit defaultSet,
      required RadioButtonCubit radioButtonCubit}) {
    ValueNotifier<bool> enableCountNotifier = ValueNotifier(true);
    bool isLoading = false;
    context.read<AddToCartCubit>().stream.listen((state) {
      isLoading = state is AddToCarLoading;
    });
    var restaurantData =
        state.restaurantMenuData!.data[index].foodItems[index1];
    return MenuDataListWidget(
      menuData: state,
      enableCountNotifier: enableCountNotifier,
      index: index,
      index1: index1,
      addToCartCubitInstance: context.read<AddToCartCubit>(),
      addPress: () async {
        setState(() {
          replaceModalOpen = false;
          ReplaceIndex = index;
          ReplaceIndex1 = index1;
        });
        var item = state.restaurantMenuData!.data[index].foodItems[index1];
        if (item.isRestaurantOpened == 'Closed') {
          FlutterToast.show(context, 'Currently Kitchen is closed');
          return;
        }
        // If item has options/addons, show customisation dialog
        if (item.addOns.isNotEmpty || item.options.isNotEmpty) {
          if (item.options.isNotEmpty) {
            await context
                .read<RadioButtonCubit>()
                .setOption(item.options[0].id);
            await context
                .read<GetOptionPriceCubit>()
                .setOptionPrice(item.options[0].applicablePrice);
          } else {
            await context.read<RadioButtonCubit>().setOption('');
            await context.read<GetOptionPriceCubit>().setOptionPrice(0);
          }
          await FoodCategoriesComponents.foodCategoriesAddOns(
            context,
            state.restaurantMenuData!,
            index,
            index1,
            addPrice: addPriceCubit,
            myCheckBoxCubit: myCheckBoxCubit,
            defaultSet: defaultSet,
            radioButtonCubit: radioButtonCubit,
            bctx: context,
          );
          state.restaurantMenuData!.data[index].foodItems[index1].totalQty =
              "1";
        } else {
          // If item is not in cart, add new; else update quantity
          if (item.tempCartObj.isEmpty) {
            await context.read<AddToCartCubit>().addToCart(
                  context: context,
                  enableCountNotifier: enableCountNotifier,
                  restaurantsId: item.restaurantsId,
                  restaurantFoodItemsId: item.id,
                  restaurantFoodItemOptionsId: '',
                  restaurantFoodItemAddonsId: '',
                  qty: '1',
                  mainIndex: index,
                  itemIndex: index1,
                );
            state.restaurantMenuData!.data[index].foodItems[index1].totalQty =
                "1";
          } else {
            int newQty = int.parse(item.tempCartObj[0]['qty']) + 1;
            await context.read<AddToCartCubit>().updateItemQty(
                  enableCountNotifier: enableCountNotifier,
                  context: context,
                  id: item.tempCartObj[0]['id'],
                  qty: newQty.toString(),
                  mainIndex: index,
                  foodItemIndex: index1,
                );
            state.restaurantMenuData!.data[index].foodItems[index1].totalQty =
                newQty.toString();
          }
        }
      },
      addNewPress: () async {
        setState(() {
          replaceModalOpen = false;
          ReplaceIndex = index;
          ReplaceIndex1 = index1;
        });
        var item = state.restaurantMenuData!.data[index].foodItems[index1];
        if (item.isRestaurantOpened == 'Closed') {
          FlutterToast.show(context, 'Currently Kitchen is closed');
          return;
        }
        if (item.addOns.isNotEmpty || item.options.isNotEmpty) {
          if (item.options.isNotEmpty) {
            await context
                .read<RadioButtonCubit>()
                .setOption(item.options[0].id);
            await context
                .read<GetOptionPriceCubit>()
                .setOptionPrice(item.options[0].applicablePrice);
          }
          await FoodCategoriesComponents.foodCategoriesAddOns(
            context,
            state.restaurantMenuData!,
            index,
            index1,
            addPrice: addPriceCubit,
            myCheckBoxCubit: myCheckBoxCubit,
            defaultSet: defaultSet,
            radioButtonCubit: radioButtonCubit,
            bctx: context,
          );
        } else {
          if (item.tempCartObj.isEmpty) {
            await context.read<AddToCartCubit>().addToCart(
                  context: context,
                  enableCountNotifier: enableCountNotifier,
                  restaurantsId: item.restaurantsId,
                  restaurantFoodItemsId: item.id,
                  restaurantFoodItemOptionsId: '',
                  restaurantFoodItemAddonsId: '',
                  qty: '1',
                  mainIndex: index,
                  itemIndex: index1,
                );
          } else {
            int newQty = int.parse(item.tempCartObj[0]['qty']) + 1;
            await context.read<AddToCartCubit>().updateItemQty(
                  enableCountNotifier: enableCountNotifier,
                  context: context,
                  id: item.tempCartObj[0]['id'],
                  qty: newQty.toString(),
                  mainIndex: index,
                  foodItemIndex: index1,
                );
          }
        }
        restaurantData.totalQty =
            (int.parse(restaurantData.totalQty) + 1).toString();
        Navigator.pop(context);
      },
      replaceIndex: ReplaceIndex,
      replaceIndex1: ReplaceIndex1,
    );
  }

  void _scrollToIndex(BuildContext context, int index,
      List<FoodItem> itemsLength, RestaurantDataManu items) {
    // Calculate the cumulative height of items up to the target index
    print(index);
    setState(() {
      selectedMenuIndex = index;
    });
    double offset = 0.0;
    // for (int i = 0; i < index; i++) {
    // RenderBox renderBox = context.findRenderObject() as RenderBox;
    double itemHeight = 175.0;
    print(index);
    for (var j = 0; j < items.data.length; j++) {
      if (j < index) {
        offset += itemHeight * items.data[j].foodItems.length;
      }
    }

    // }
    print(offset);

    // Scroll to the offset
    _scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  List<GlobalKey> itemKeys = [];
  void _scrollToIndexWithDynamicHeight(
      BuildContext context, int index, List<FoodItem> itemsLength) {
    itemKeys = List.generate(itemsLength.length, (_) => GlobalKey());
    if (index < 0 || index >= itemsLength.length) return;

    // Get the context of the target item using the GlobalKey
    final targetContext = itemKeys[index].currentContext;

    if (targetContext != null) {
      RenderBox renderBox = targetContext.findRenderObject() as RenderBox;
      double offset = renderBox.localToGlobal(Offset.zero).dy;

      // Scroll to the calculated offset
      _scrollController.animateTo(
        offset,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }
}
