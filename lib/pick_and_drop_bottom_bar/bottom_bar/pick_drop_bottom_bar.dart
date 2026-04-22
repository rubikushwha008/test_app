// ignore_for_file: use_build_context_synchronously

import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import '../../authentication/screens/sign_up_screen.dart';
import '../../internet/logic/cubit/internet_check_cubit.dart';
import '../../internet/screens/no_internet.dart';
import '../../main_home/accounts/screens/my_accounts_screen.dart';
import '../../main_home/food_module/my_wallet/screens/wallet_data_screen.dart';
import '../../main_home/my_orders/screens/my_orders_screen.dart';
import '../../main_home_bottom_bar/models/bottom_bar_model.dart';
import '../../main_home_bottom_bar/widgets/bottom_bar_item_widget.dart';
import '../../pick_drop_home/pick_and_drop_enter_details/screens/enter_pick_and_drop_details_screen.dart';
import '../../pick_drop_home/screens/pick_drop_home.dart';
import '../../ride_module/ride_book_home/screens/ride_booking_home.dart';
import '../../utility/constant/assets_images.dart';
import '../../utility/constant/locale_keys.g.dart';
import '../logic/cubit/pick_drop_bottom_cubit.dart';

class PickDropBottomBar extends StatefulWidget {
  const PickDropBottomBar({super.key});

  static const routeName = 'pickdropbottombar';

  @override
  State<PickDropBottomBar> createState() => _PickDropBottomBarState();
}

class _PickDropBottomBarState extends State<PickDropBottomBar> {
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
        return const EnterPickAndDropScreen();
      case 1:
        return const MyOrdersScreen();
      case 2:
        return const WalletDataScreen();
      case 3:
        return const MyAccountsScrren();
      default:
        throw "Invalid";
    }
  }

  @override
  void initState() {
    context.read<PickDropBottomCubit>().changeScreen(selectedIndex: 0);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final authPref = AuthenticationTokenSharedPref();

    return BlocBuilder<InternetCheckCubit, InternetCheckState>(
      builder: (context, internetCheckState) {
        if (internetCheckState.disconnected) {
          return const NoInterNetScreen();
        }
        return BlocBuilder<PickDropBottomCubit, PickDropBottomState>(
          buildWhen: (previous, current) {
            return previous.currentSelectedScreenIndex !=
                current.currentSelectedScreenIndex;
          },
          builder: (context, pickDropBottomBarState) {
            return WillPopScope(
              onWillPop: () async {
                Navigator.of(context).popUntil((route) => route.isFirst);
                return true;
              },
              child: Scaffold(
                // bottomNavigationBar: AnimatedBottomNavigationBar.builder(
                //   itemCount: bottomBarItems.length,
                //   gapLocation: GapLocation.none,
                //   activeIndex:
                //       pickDropBottomBarState.currentSelectedScreenIndex,
                //   notchSmoothness: NotchSmoothness.verySmoothEdge,
                //   notchMargin: 5,
                //   height: 60,
                //   scaleFactor: 0.2,
                //   onTap: (selectedIndex) async {
                //     if (selectedIndex == 3) {
                //       String? accessToken = await authPref.getAccessToken();
                //       if (accessToken == '' || accessToken.isEmpty) {
                //         Navigator.of(context).push(MaterialPageRoute(
                //             builder: (context) => SignUpScreen()));
                //         // GoRouter.of(context).pushNamed(SignUpScreen.routeName);
                //       } else {
                //         context
                //             .read<PickDropBottomCubit>()
                //             .changeScreen(selectedIndex: selectedIndex);
                //       }
                //     } else {
                //       context
                //           .read<PickDropBottomCubit>()
                //           .changeScreen(selectedIndex: selectedIndex);
                //     }
                //   },
                //   tabBuilder: (index, isActive) {
                //     return BottomBarItem(
                //       bottomBarModel: bottomBarItems[index],
                //       isSelected: isActive,
                //     );
                //   },
                // ),
                body: _selectedScreen(
                  selectedIndex:
                      pickDropBottomBarState.currentSelectedScreenIndex,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
