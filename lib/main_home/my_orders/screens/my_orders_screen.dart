// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/authentication/screens/sign_up_screen.dart';
import 'package:willcartfood/internet/logic/cubit/internet_check_cubit.dart';
import 'package:willcartfood/internet/screens/no_internet.dart';
import 'package:willcartfood/location/screens/address_book_screen.dart';
import 'package:willcartfood/main_home/my_orders/screens/past_screen.dart';
import 'package:willcartfood/main_home/my_orders/screens/upcoming_screen.dart';
import 'package:willcartfood/main_home/my_orders/widgets/tab_bar_widget.dart';
import 'package:willcartfood/main_home/notifications/screens/norifications_screen.dart';
import 'package:willcartfood/main_home/support/screens/Support.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/utility/constant/common_app_bar.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

import '../../food_module/food_bottom_bar/bottom_bar/food_bottom_sscreen.dart';
import 'pick_drop/rides_list_data_screen.dart';

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key});

  static const routeName = 'myorders';

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen>
    with TickerProviderStateMixin {
  late final TabController _foodTabController;
  bool isFoodSelected = true;
  String _addressType = '';

  String? _address;
  final authPref = AuthenticationTokenSharedPref();
  Future<void> _loadAddress() async {
    final address = await authPref.getAddress();
    final addressType = await authPref.getAddressType();
    if (mounted) {
      setState(() {
        _address = address ?? "";
        _addressType = addressType ?? "";
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _loadAddress();
    _foodTabController = TabController(length: 2, vsync: this, initialIndex: 1);
  }

  @override
  void dispose() {
    _foodTabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.of(context).popUntil((route) => route.isFirst);
        return true;
      },
      child: BlocBuilder<InternetCheckCubit, InternetCheckState>(
        builder: (context, internetCheckState) {
          if (internetCheckState.disconnected) {
            return const NoInterNetScreen();
          } else {
            return Scaffold(
              backgroundColor: ApplicationColours.whiteColor,
              appBar: CommonAppBar(
                elevation: 0,
                backgroundColor: Colors.white,
                showBackButton: false,
                titleSpacing: 10,
                appBarHeight: 100,
                ontapOnNotifications: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const Notifications()));
                },
                supportTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SupportScreen()));
                },
                title: Row(
                  children: [
                    SvgPicture.asset(SVGAssetsImages.pinIcon,
                        colorFilter: ColorFilter.mode(
                            ApplicationColours.mainColor, BlendMode.srcIn)),
                    const SizedBox(
                      width: 5,
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () async {
                          String? accessToken = await authPref.getAccessToken();
                          if (accessToken == 'null' || accessToken.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Please Login')));
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => const SignUpScreen()));
                            // GoRouter.of(context)
                            //     .pushNamed(SignUpScreen.routeName);
                          } else {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) =>
                                    const AddressBookDataScreen(
                                      type: 'trimmit_main',
                                    )));
                            // GoRouter.of(context).pushNamed(
                            //   AddressBookDataScreen.routeName,
                            //   extra: 'trimmit_main',
                            // );
                          }
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CommonProximaNovaTextWidget(
                                  text: '$_addressType ',
                                  color: ApplicationColours.blackColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                                SvgPicture.asset(SVGAssetsImages.downArrow),
                              ],
                            ),
                            _address != null
                                ? CommonProximaNovaTextWidget(
                                    text: _address!,
                                    color: ApplicationColours.blackColor,
                                    fontWeight: FontWeight.w400,
                                    textOverflow: TextOverflow.ellipsis,
                                    fontSize: 10,
                                  )
                                : const CommonProximaNovaTextWidget(
                                    text: "Select Address",
                                    color: ApplicationColours.blackColor,
                                    fontWeight: FontWeight.w400,
                                    textOverflow: TextOverflow.ellipsis,
                                    fontSize: 10,
                                  ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(60),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    child: Container(
                      height: 48,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  isFoodSelected = true;
                                });
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: isFoodSelected
                                      ? const Color(0xFF0E4D4D)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                child: Text(
                                  'Food',
                                  style: TextStyle(
                                    color: isFoodSelected
                                        ? Colors.white
                                        : Colors.grey,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  isFoodSelected = false;
                                });
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: !isFoodSelected
                                      ? const Color(0xFF0E4D4D)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                child: Text(
                                  'Pick & Drop',
                                  style: TextStyle(
                                    color: !isFoodSelected
                                        ? Colors.white
                                        : Colors.grey,
                                    fontWeight: FontWeight.w600,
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
              ),

              /*  appBar: AppBar(
                backgroundColor: Colors.white,
                elevation: 0,
                automaticallyImplyLeading: false,
                leadingWidth: 40,
                titleSpacing: 0.0,
                actions: [
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const SupportScreen()));
                    },
                    child: Container(
                        height: 30,
                        width: 30,
                        decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: ApplicationColours.blackColor,
                                blurRadius: 2.0,
                              ),
                            ]),
                        child: SvgPicture.asset(SVGAssetsImages.supportIcon)),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Notifications()));
                    },
                    child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        height: 30,
                        width: 30,
                        decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: ApplicationColours.blackColor,
                                blurRadius: 2.0,
                              ),
                            ]),
                        child: SvgPicture.asset(SVGAssetsImages.notificationIcon)),
                  ),
                  BlocBuilder<FeatchProfileDataCubit, FeatchProfileDataState>(
                    builder: (context, featchProfileDataState) {
                      if (featchProfileDataState.dataLoading) {
                        return ThemeSpinner(color: ApplicationColours.lightGrey);
                      } else if (featchProfileDataState.error != null) {
                        return InkWell(
                          onTap: () {
                            GoRouter.of(context).pushNamed(SignUpScreen.routeName);
                          },
                          child: Container(
                              margin: const EdgeInsets.only(right: 10),
                              height: 30,
                              width: 30,
                              decoration: const BoxDecoration(
                                color: Colors.black,
                                shape: BoxShape.circle,
                              ),
                              child: const Center(
                                  child: CommonProximaNovaTextWidget(
                                text: 'G',
                                color: ApplicationColours.whiteColor,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ))),
                        );
                      } else {
                        final profileData = featchProfileDataState.profileDataModel;

                        String formattedName = '';
                        if (
                            profileData.customerName.isNotEmpty) {
                          final nameParts =
                              profileData.customerName.split(' ');
                          if (nameParts.length == 1) {
                            // If only one word, take the first letter
                            formattedName = nameParts[0][0].toUpperCase();
                          } else {
                            // If multiple words, take the first letter of each word
                            formattedName =
                                nameParts.map((part) => part[0].toUpperCase()).join('');
                          }
                          // Take only the first two characters
                          if (formattedName.length > 1) {
                            formattedName = formattedName.substring(0, 2);
                          }
                        }

                        return InkWell(
                           onTap: () {
                            if (profileData.mobile == 'guest user') {
                              GoRouter.of(context).pushNamed(SignUpScreen.routeName);
                            }
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 10),
                            height: 30,
                            width: 30,
                            decoration: const BoxDecoration(
                              color: Colors.black,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: CommonProximaNovaTextWidget(
                                text: formattedName,
                                color: ApplicationColours.whiteColor,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      }
                    },
                  ),
                ],
                title: Row(
                  children: [
                    const SizedBox(
                      width: 5,
                    ),
                    SvgPicture.asset(SVGAssetsImages.pinIcon),
                    const SizedBox(
                      width: 5,
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          GoRouter.of(context).pushNamed(
                            AddressBookDataScreen.routeName,
                            extra: 'food_orders',
                          );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const CommonProximaNovaTextWidget(
                                  text: 'HOME ',
                                  color: ApplicationColours.blackColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                                SvgPicture.asset(SVGAssetsImages.downArrow),
                              ],
                            ),
                            _address != null
                                ? CommonProximaNovaTextWidget(
                                    text: _address!,
                                    color: ApplicationColours.blackColor,
                                    fontWeight: FontWeight.w400,
                                    textOverflow: TextOverflow.ellipsis,
                                    fontSize: 10,
                                  )
                                : const ThemeSpinner(),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                bottom: TabBar(
                  controller: _tabController,
                  isScrollable: false,
                  indicator: ShapeDecoration(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      color: activeTabIndex == 0
                          ? const Color(0xffff5c00)
                          : activeTabIndex == 1
                              ? const Color(0xfff29d00)
                              : activeTabIndex == 2
                                  ? const Color(0xff6593e3)
                                  : const Color(0xffe9c45b)),
                  splashBorderRadius: BorderRadius.circular(15),
                  unselectedLabelStyle: const TextStyle(
                    fontSize: 14,
                    color: Colors.white54,
                  ),
                  indicatorPadding: const EdgeInsets.symmetric(vertical: 3.6),
                  unselectedLabelColor: Colors.white54,
                  labelPadding: const EdgeInsets.symmetric(horizontal: 3),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  tabs: [
                    Tab(
                      child: TabItemWidget(
                          title: 'Food',
                          color: const Color(0xffff5c00).withOpacity(0.5)),
                    ),
                    Tab(
                      child: TabItemWidget(
                          title: 'Rides',
                          color: const Color(0xfff29d00).withOpacity(0.5)),
                    ),
                    Tab(
                      child: TabItemWidget(
                          title: 'Pick & Drop',
                          color: const Color(0xff6593e3).withOpacity(0.5)),
                    ),
                    Tab(
                      child: TabItemWidget(
                          title: 'Services',
                          color: const Color(0xffe9c45b).withOpacity(0.5)),
                    ),
                  ],
                ),
              ),
              */
              body: isFoodSelected
                  ? DefaultTabController(
                      initialIndex: 1,
                      length: 2,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 50,
                            width: 200,
                            child: TabBar(
                              controller: _foodTabController,
                              isScrollable: false,
                              indicatorColor: Colors.black,
                              labelColor: Colors.black,
                              unselectedLabelColor: Colors.black,
                              splashBorderRadius: BorderRadius.circular(15),
                              unselectedLabelStyle: const TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                              indicatorPadding:
                                  const EdgeInsets.symmetric(vertical: 3.6),
                              labelPadding:
                                  const EdgeInsets.symmetric(horizontal: 3),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              tabs: const [
                                Tab(
                                    child: TabItemWidget(
                                        title: 'Past', color: Colors.white)),
                                Tab(
                                    child: TabItemWidget(
                                        title: 'On Going', color: Colors.white)),
                              ],
                            ),
                          ),
                          Expanded(
                            child: TabBarView(
                              physics: const NeverScrollableScrollPhysics(),
                              controller: _foodTabController,
                              children: const [
                                // PAST Orders Screen
                                Padding(
                                  padding: EdgeInsets.only(top: 8.0),
                                  child: PastOrdersScreen(
                                    type: 'Past',
                                  ),
                                ),
                                // ON-GOING Orders Screen
                                Padding(
                                  padding: EdgeInsets.only(top: 8.0),
                                  child: UpcommingOrdersScreen(
                                    type: 'Upcoming',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  : const RidesListDataScreen(
                      type: 'pickup_and_drop',
                    ),
            );
          }
        },
      ),
    );
  }
}

// class MyOrdersScreen extends StatefulWidget {
//   const MyOrdersScreen({super.key});

//   static const routeName = 'myorders';

//   @override
//   State<MyOrdersScreen> createState() => _MyOrdersScreenState();
// }

// class _MyOrdersScreenState extends State<MyOrdersScreen>
//     with TickerProviderStateMixin {
//   late final TabController _tabController;
//   late final TabController _foodTabController;
//   int activeTabIndex = 0;

//   String? _address;
//   final authPref = AuthenticationTokenSharedPref();
//   Future<void> _loadAddress() async {
//     final address = await authPref.getAddress();
//     if (mounted) {
//       setState(() {
//         _address = address;
//       });
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     _loadAddress();
//     _tabController = TabController(length: 4, vsync: this);
//     _foodTabController = TabController(length: 2, vsync: this, initialIndex: 1);
//     _tabController.addListener(() {
//       if (mounted) {
//         setState(() {
//           activeTabIndex = _tabController.index;
//         });
//       }
//       // Do something with the activeTabIndex
//     });
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     _foodTabController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(
//               builder: (context) => const FoodBottomBar(initialIndex: 0)),
//         );
//         return true;
//       },
//       child: BlocBuilder<InternetCheckCubit, InternetCheckState>(
//         builder: (context, internetCheckState) {
//           if (internetCheckState.disconnected) {
//             return const NoInterNetScreen();
//           } else {
//             return Scaffold(
//               backgroundColor: ApplicationColours.whiteColor,
//               appBar: CommonAppBar(
//                 elevation: 0,
//                 backgroundColor: Colors.white,
//                 showBackButton: false,
//                 titleSpacing: 10,
//                 appBarHeight: 50,
//                 ontapOnNotifications: () {
//                   Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                           builder: (context) => const Notifications()));
//                 },
//                 supportTap: () {
//                   Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                           builder: (context) => const SupportScreen()));
//                 },
//                 title: Row(
//                   children: [
//                     SvgPicture.asset(SVGAssetsImages.pinIcon,
//                         colorFilter: ColorFilter.mode(
//                             ApplicationColours.mainColor, BlendMode.srcIn)),
//                     const SizedBox(
//                       width: 5,
//                     ),
//                     Expanded(
//                       child: InkWell(
//                         onTap: () async {
//                           String? accessToken = await authPref.getAccessToken();
//                           if (accessToken == 'null' || accessToken.isEmpty) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(content: Text('Please Login')));
//                             Navigator.of(context).push(MaterialPageRoute(
//                                 builder: (context) => const SignUpScreen()));
//                             // GoRouter.of(context)
//                             //     .pushNamed(SignUpScreen.routeName);
//                           } else {
//                             Navigator.of(context).push(MaterialPageRoute(
//                                 builder: (context) =>
//                                     const AddressBookDataScreen(
//                                       type: 'trimmit_main',
//                                     )));
//                             // GoRouter.of(context).pushNamed(
//                             //   AddressBookDataScreen.routeName,
//                             //   extra: 'trimmit_main',
//                             // );
//                           }
//                         },
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 const CommonProximaNovaTextWidget(
//                                   text: 'HOME ',
//                                   color: ApplicationColours.blackColor,
//                                   fontWeight: FontWeight.w600,
//                                   fontSize: 12,
//                                 ),
//                                 SvgPicture.asset(SVGAssetsImages.downArrow),
//                               ],
//                             ),
//                             _address != null
//                                 ? CommonProximaNovaTextWidget(
//                                     text: _address!,
//                                     color: ApplicationColours.blackColor,
//                                     fontWeight: FontWeight.w400,
//                                     textOverflow: TextOverflow.ellipsis,
//                                     fontSize: 10,
//                                   )
//                                 : const CommonProximaNovaTextWidget(
//                                     text: "Select Address",
//                                     color: ApplicationColours.blackColor,
//                                     fontWeight: FontWeight.w400,
//                                     textOverflow: TextOverflow.ellipsis,
//                                     fontSize: 10,
//                                   ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 // bottom: TabBar(
//                 //   controller: _tabController,
//                 //   isScrollable: false,
//                 //   indicator: ShapeDecoration(
//                 //       shape: RoundedRectangleBorder(
//                 //         borderRadius: BorderRadius.circular(6),
//                 //       ),
//                 //       color: activeTabIndex == 0
//                 //           ? const Color(0xffff5c00)
//                 //           : activeTabIndex == 1
//                 //               ? const Color(0xfff29d00)
//                 //               : activeTabIndex == 2
//                 //                   ? const Color(0xff6593e3)
//                 //                   : const Color(0xffe9c45b)),
//                 //   splashBorderRadius: BorderRadius.circular(15),
//                 //   unselectedLabelStyle: const TextStyle(
//                 //     fontSize: 14,
//                 //     color: Colors.white,
//                 //   ),
//                 //   indicatorPadding: const EdgeInsets.symmetric(vertical: 5),
//                 //   unselectedLabelColor: Colors.white70,
//                 //   labelPadding: const EdgeInsets.symmetric(horizontal: 3),
//                 //   padding: const EdgeInsets.symmetric(horizontal: 10),
//                 //   tabs: [
//                 //     Tab(
//                 //       child: TabItemWidget(
//                 //           title: 'Food',
//                 //           color: const Color(0xffff5c00).withOpacity(0.7)),
//                 //     ),
//                 //     Tab(
//                 //       child: TabItemWidget(
//                 //           title: 'Rides',
//                 //           color: const Color(0xfff29d00).withOpacity(0.7)),
//                 //     ),
//                 //     Tab(
//                 //       child: TabItemWidget(
//                 //           title: 'Pick & Drop',
//                 //           color: const Color(0xff6593e3).withOpacity(0.7)),
//                 //     ),
//                 //     Tab(
//                 //       child: TabItemWidget(
//                 //           title: 'Services',
//                 //           color: const Color(0xffe9c45b).withOpacity(0.7)),
//                 //     ),
//                 //   ],
//                 // ),
//               ),

//               /*  appBar: AppBar(
//                 backgroundColor: Colors.white,
//                 elevation: 0,
//                 automaticallyImplyLeading: false,
//                 leadingWidth: 40,
//                 titleSpacing: 0.0,
//                 actions: [
//                   InkWell(
//                     onTap: () {
//                       Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) => const SupportScreen()));
//                     },
//                     child: Container(
//                         height: 30,
//                         width: 30,
//                         decoration: const BoxDecoration(
//                             color: Colors.white,
//                             shape: BoxShape.circle,
//                             boxShadow: [
//                               BoxShadow(
//                                 color: ApplicationColours.blackColor,
//                                 blurRadius: 2.0,
//                               ),
//                             ]),
//                         child: SvgPicture.asset(SVGAssetsImages.supportIcon)),
//                   ),
//                   InkWell(
//                     onTap: () {
//                       Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) => const Notifications()));
//                     },
//                     child: Container(
//                         margin: const EdgeInsets.symmetric(horizontal: 6),
//                         height: 30,
//                         width: 30,
//                         decoration: const BoxDecoration(
//                             color: Colors.white,
//                             shape: BoxShape.circle,
//                             boxShadow: [
//                               BoxShadow(
//                                 color: ApplicationColours.blackColor,
//                                 blurRadius: 2.0,
//                               ),
//                             ]),
//                         child: SvgPicture.asset(SVGAssetsImages.notificationIcon)),
//                   ),
//                   BlocBuilder<FeatchProfileDataCubit, FeatchProfileDataState>(
//                     builder: (context, featchProfileDataState) {
//                       if (featchProfileDataState.dataLoading) {
//                         return ThemeSpinner(color: ApplicationColours.lightGrey);
//                       } else if (featchProfileDataState.error != null) {
//                         return InkWell(
//                           onTap: () {
//                             GoRouter.of(context).pushNamed(SignUpScreen.routeName);
//                           },
//                           child: Container(
//                               margin: const EdgeInsets.only(right: 10),
//                               height: 30,
//                               width: 30,
//                               decoration: const BoxDecoration(
//                                 color: Colors.black,
//                                 shape: BoxShape.circle,
//                               ),
//                               child: const Center(
//                                   child: CommonProximaNovaTextWidget(
//                                 text: 'G',
//                                 color: ApplicationColours.whiteColor,
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                               ))),
//                         );
//                       } else {
//                         final profileData = featchProfileDataState.profileDataModel;
              
//                         String formattedName = '';
//                         if (
//                             profileData.customerName.isNotEmpty) {
//                           final nameParts =
//                               profileData.customerName.split(' ');
//                           if (nameParts.length == 1) {
//                             // If only one word, take the first letter
//                             formattedName = nameParts[0][0].toUpperCase();
//                           } else {
//                             // If multiple words, take the first letter of each word
//                             formattedName =
//                                 nameParts.map((part) => part[0].toUpperCase()).join('');
//                           }
//                           // Take only the first two characters
//                           if (formattedName.length > 1) {
//                             formattedName = formattedName.substring(0, 2);
//                           }
//                         }
              
//                         return InkWell(
//                            onTap: () {
//                             if (profileData.mobile == 'guest user') {
//                               GoRouter.of(context).pushNamed(SignUpScreen.routeName);
//                             }
//                           },
//                           child: Container(
//                             margin: const EdgeInsets.only(right: 10),
//                             height: 30,
//                             width: 30,
//                             decoration: const BoxDecoration(
//                               color: Colors.black,
//                               shape: BoxShape.circle,
//                             ),
//                             child: Center(
//                               child: CommonProximaNovaTextWidget(
//                                 text: formattedName,
//                                 color: ApplicationColours.whiteColor,
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         );
//                       }
//                     },
//                   ),
//                 ],
//                 title: Row(
//                   children: [
//                     const SizedBox(
//                       width: 5,
//                     ),
//                     SvgPicture.asset(SVGAssetsImages.pinIcon),
//                     const SizedBox(
//                       width: 5,
//                     ),
//                     Expanded(
//                       child: InkWell(
//                         onTap: () {
//                           GoRouter.of(context).pushNamed(
//                             AddressBookDataScreen.routeName,
//                             extra: 'food_orders',
//                           );
//                         },
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 const CommonProximaNovaTextWidget(
//                                   text: 'HOME ',
//                                   color: ApplicationColours.blackColor,
//                                   fontWeight: FontWeight.w600,
//                                   fontSize: 12,
//                                 ),
//                                 SvgPicture.asset(SVGAssetsImages.downArrow),
//                               ],
//                             ),
//                             _address != null
//                                 ? CommonProximaNovaTextWidget(
//                                     text: _address!,
//                                     color: ApplicationColours.blackColor,
//                                     fontWeight: FontWeight.w400,
//                                     textOverflow: TextOverflow.ellipsis,
//                                     fontSize: 10,
//                                   )
//                                 : const ThemeSpinner(),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 bottom: TabBar(
//                   controller: _tabController,
//                   isScrollable: false,
//                   indicator: ShapeDecoration(
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(6),
//                       ),
//                       color: activeTabIndex == 0
//                           ? const Color(0xffff5c00)
//                           : activeTabIndex == 1
//                               ? const Color(0xfff29d00)
//                               : activeTabIndex == 2
//                                   ? const Color(0xff6593e3)
//                                   : const Color(0xffe9c45b)),
//                   splashBorderRadius: BorderRadius.circular(15),
//                   unselectedLabelStyle: const TextStyle(
//                     fontSize: 14,
//                     color: Colors.white54,
//                   ),
//                   indicatorPadding: const EdgeInsets.symmetric(vertical: 3.6),
//                   unselectedLabelColor: Colors.white54,
//                   labelPadding: const EdgeInsets.symmetric(horizontal: 3),
//                   padding: const EdgeInsets.symmetric(horizontal: 10),
//                   tabs: [
//                     Tab(
//                       child: TabItemWidget(
//                           title: 'Food',
//                           color: const Color(0xffff5c00).withOpacity(0.5)),
//                     ),
//                     Tab(
//                       child: TabItemWidget(
//                           title: 'Rides',
//                           color: const Color(0xfff29d00).withOpacity(0.5)),
//                     ),
//                     Tab(
//                       child: TabItemWidget(
//                           title: 'Pick & Drop',
//                           color: const Color(0xff6593e3).withOpacity(0.5)),
//                     ),
//                     Tab(
//                       child: TabItemWidget(
//                           title: 'Services',
//                           color: const Color(0xffe9c45b).withOpacity(0.5)),
//                     ),
//                   ],
//                 ),
//               ),
//               */
//               body: DefaultTabController(
//                 initialIndex: 1,
//                 length: 2,
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     SizedBox(
//                       height: 50,
//                       width: 200,
//                       child: TabBar(
//                         controller: _foodTabController,
//                         isScrollable: false,
//                         indicatorColor: ApplicationColours.headingColor,
//                         labelColor: ApplicationColours.headingColor,
//                         unselectedLabelColor: ApplicationColours.headingColor,
//                         splashBorderRadius: BorderRadius.circular(15),
//                         unselectedLabelStyle: TextStyle(
//                           fontSize: 14,
//                           color: ApplicationColours.headingColor,
//                         ),
//                         indicatorPadding:
//                             const EdgeInsets.symmetric(vertical: 3.6),
//                         labelPadding: const EdgeInsets.symmetric(horizontal: 3),
//                         padding: const EdgeInsets.symmetric(horizontal: 10),
//                         tabs: const [
//                           Tab(
//                               child: TabItemWidget(
//                                   title: 'Past', color: Colors.white)),
//                           Tab(
//                               child: TabItemWidget(
//                                   title: 'On Going', color: Colors.white)),
//                         ],
//                       ),
//                     ),
//                     Expanded(
//                       child: TabBarView(
//                         physics: const NeverScrollableScrollPhysics(),
//                         controller: _foodTabController,
//                         children: const [
//                           // PAST Orders Screen
//                           Padding(
//                             padding: EdgeInsets.only(top: 8.0),
//                             child: PastOrdersScreen(
//                               type: 'Past',
//                             ),
//                           ),
//                           // ON-GOING Orders Screen
//                           Padding(
//                             padding: EdgeInsets.only(top: 8.0),
//                             child: UpcommingOrdersScreen(
//                               type: 'Upcoming',
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           }
//         },
//       ),
//     );
//   }
// }
