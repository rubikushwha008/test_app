// ignore_for_file: use_build_context_synchronously

import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/authentication/screens/sign_up_screen.dart';
import 'package:willcartfood/internet/logic/cubit/internet_check_cubit.dart';
import 'package:willcartfood/internet/screens/no_internet.dart';
import 'package:willcartfood/main_home/accounts/screens/my_accounts_screen.dart';
import 'package:willcartfood/main_home/food_module/food_bottom_bar/logic/cubit/food_bottom_bar_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_home/screens/food_home_screen.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/widgets/cart_data_widget.dart';
import 'package:willcartfood/main_home/my_orders/screens/my_orders_screen.dart';
import 'package:willcartfood/main_home/offers_for_you/screens/offers_for_you_screen.dart';
import 'package:willcartfood/main_home_bottom_bar/models/bottom_bar_model.dart';
import 'package:willcartfood/main_home_bottom_bar/widgets/bottom_bar_item_widget.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/utility/constant/locale_keys.g.dart';

class FoodBottomBar extends StatefulWidget {
  final int initialIndex;
  const FoodBottomBar({super.key, this.initialIndex = 0});

  static const routeName = 'foodbottombar';

  @override
  State<FoodBottomBar> createState() => _FoodtestHomeState();
}

class _FoodtestHomeState extends State<FoodBottomBar> {
  final List<BottomBarModel> bottomBarItems = [
    BottomBarModel(
      image: SVGAssetsImages.home,
      name: LocaleKeys.home,
    ),
    BottomBarModel(
      image: SVGAssetsImages.orders,
      name: LocaleKeys.orders,
    ),
    BottomBarModel(
      image: SVGAssetsImages.offers,
      name: LocaleKeys.offers,
    ),
    BottomBarModel(
      image: SVGAssetsImages.accounts,
      name: LocaleKeys.myaccount,
    ),
  ];

  Widget _selectedScreen({required int selectedIndex}) {
    switch (selectedIndex) {
      case 0:
        return const FoodHomeScreen();
      case 1:
        return const MyOrdersScreen();
      case 2:
        return const OffersForYouScreen();
      case 3:
        return const MyAccountsScrren();
      default:
        throw "Invalid";
    }
  }

  @override
  void initState() {
    context
        .read<FoodBottomBarCubit>()
        .changeScreen(selectedIndex: widget.initialIndex);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InternetCheckCubit, InternetCheckState>(
      builder: (context, internetCheckState) {
        if (internetCheckState.disconnected) {
          return const NoInterNetScreen();
        }
        return BlocBuilder<FoodBottomBarCubit, FoodBottomBarState>(
          buildWhen: (previous, current) {
            return previous.currentSelectedScreenIndex !=
                current.currentSelectedScreenIndex;
          },
          builder: (context, foodBottomBarState) {
            return Scaffold(
              extendBody: true,
              //extendBody: false,
              backgroundColor: Colors.transparent,
              bottomNavigationBar: SafeArea(
                top: false,
                child: Container(
                  //margin: const EdgeInsets.all(16),
                  margin: const EdgeInsets.fromLTRB(16, 10, 16, 3),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 14,
                      ),
                    ],
                  ),
                  child: AnimatedBottomNavigationBar.builder(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    itemCount: bottomBarItems.length,
                    gapLocation: GapLocation.none,
                    activeIndex: foodBottomBarState.currentSelectedScreenIndex,
                    notchSmoothness: NotchSmoothness.verySmoothEdge,
                    notchMargin: 5,
                    height: 54,
                    scaleFactor: 0.2,
                    onTap: (selectedIndex) async {
                      if (selectedIndex == 3) {
                        String? accessToken = await authPref.getAccessToken();
                        if (accessToken == '' || accessToken.isEmpty) {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => SignUpScreen()),
                          );
                        } else {
                          context
                              .read<FoodBottomBarCubit>()
                              .changeScreen(selectedIndex: selectedIndex);
                        }
                      } else {
                        context
                            .read<FoodBottomBarCubit>()
                            .changeScreen(selectedIndex: selectedIndex);
                      }
                    },
                    tabBuilder: (index, isActive) {
                      return BottomBarItem(
                        bottomBarModel: bottomBarItems[index],
                        isSelected: isActive,
                      );
                    },
                  ),
                ),
              ),
              body: _selectedScreen(
                selectedIndex: foodBottomBarState.currentSelectedScreenIndex,
              ),
            );
          },
        );
      },
    );
  }
}
