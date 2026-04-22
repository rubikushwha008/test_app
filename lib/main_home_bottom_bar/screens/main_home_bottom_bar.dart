// ignore_for_file: use_build_context_synchronously, unnecessary_null_comparison

import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/authentication/logic/authentication_bloc/authentication_bloc.dart';
import 'package:willcartfood/authentication/screens/login_screen.dart';
import 'package:willcartfood/authentication/screens/sign_up_screen.dart';
import 'package:willcartfood/internet/logic/cubit/internet_check_cubit.dart';
import 'package:willcartfood/internet/screens/no_internet.dart';
import 'package:willcartfood/main_home/accounts/screens/my_accounts_screen.dart';
import 'package:willcartfood/main_home/main_home_logic/cubit/main_home_dashboard_cubit.dart';
import 'package:willcartfood/main_home/my_orders/screens/my_orders_screen.dart';
import 'package:willcartfood/main_home/offers_for_you/screens/offers_for_you_screen.dart';
import 'package:willcartfood/main_home/screens/main_home_screen.dart';
import 'package:willcartfood/main_home_bottom_bar/logic/main_bottom_bar_navigator/bottom_bar_navigator_cubit.dart';
import 'package:willcartfood/main_home_bottom_bar/models/bottom_bar_model.dart';
import 'package:willcartfood/main_home_bottom_bar/widgets/bottom_bar_item_widget.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/utility/constant/locale_keys.g.dart';

import '../../main_home/food_module/food_bottom_bar/bottom_bar/food_bottom_sscreen.dart';
import '../../pick_drop_home/pick_and_drop_enter_details/screens/enter_pick_and_drop_details_screen.dart';
import '../../pick_drop_home/screens/pick_drop_home.dart';
import '../../ride_module/ride_book_home/screens/ride_booking_home.dart';

class MainHomeBottomBarScreen extends StatefulWidget {
  const MainHomeBottomBarScreen({super.key});
  static const routeName = 'mainhomebottombar';

  @override
  State<MainHomeBottomBarScreen> createState() =>
      _MainHomeBottomBarScreenState();
}

class _MainHomeBottomBarScreenState extends State<MainHomeBottomBarScreen>
    with TickerProviderStateMixin {
  final authPref = AuthenticationTokenSharedPref();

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
        return const MainHomeScreen();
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
    context.read<BottomBarNavigatorCubit>().changeScreen(selectedIndex: 0);
    context
        .read<MainHomeDashboardCubit>()
        .fetchHomeDashboardData(showLoading: true);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InternetCheckCubit, InternetCheckState>(
      builder: (context, internetCheckState) {
        if (internetCheckState.disconnected) {
          return const NoInterNetScreen();
        } else {
          return BlocBuilder<BottomBarNavigatorCubit, BottomBarNavigatorState>(
            buildWhen: (previous, current) {
              return previous.currentSelectedScreenIndex !=
                  current.currentSelectedScreenIndex;
            },
            builder: (context, bottomBarState) {
              return Scaffold(
                extendBody: true,
                //extendBody: false,
                backgroundColor: Colors.transparent,
                
                bottomNavigationBar: Container(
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
                    activeIndex: bottomBarState.currentSelectedScreenIndex,
                    notchSmoothness: NotchSmoothness.verySmoothEdge,
                    notchMargin: 5,
                    height: 60,
                    scaleFactor: 0.2,
                    onTap: (selectedIndex) async {
                      if (selectedIndex == 3) {
                        String? accessToken = await authPref.getAccessToken();
                        if (accessToken == '' ||
                            accessToken.isEmpty ||
                            accessToken == null) {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                                builder: (context) => LoginScreen()),
                          );
                          context.read<AuthenticationBloc>().add(SignIN());
                        } else {
                          context
                              .read<BottomBarNavigatorCubit>()
                              .changeScreen(selectedIndex: selectedIndex);
                        }
                      } else {
                        context
                            .read<BottomBarNavigatorCubit>()
                            .changeScreen(selectedIndex: selectedIndex);
                      }
                    },
                    tabBuilder: (index, isActive) {
                      // 🔥 Center item special UI
                      final isCurrent =
                          bottomBarState.currentSelectedScreenIndex == index;

                      if (isCurrent) {
                        return SizedBox(
                          height: 46,
                          width: 92, // pill look
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black26,
                                  //blurRadius: 10,
                                  //spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: Center(
                              child: BottomBarItem(
                                bottomBarModel: bottomBarItems[index],
                                isSelected: true,
                                forceWhiteIcon: true,
                              ),
                            ),
                          ),
                        );
                      }

                      return BottomBarItem(
                        bottomBarModel: bottomBarItems[index],
                        isSelected: isActive,
                      );
                    },
                  ),
                ),
                body: _selectedScreen(
                  selectedIndex: bottomBarState.currentSelectedScreenIndex,
                ),
              );
            },
          );
        }
      },
    );
  }
}
