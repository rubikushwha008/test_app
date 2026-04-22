// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';
// import 'package:willcartfood/authentication/screens/login_screen.dart';
// import 'package:willcartfood/authentication/screens/sign_up_screen.dart';
// import 'package:willcartfood/authentication/screens/verify_otp_screen.dart';
// import 'package:willcartfood/home_route.dart';
// import 'package:willcartfood/location/logic/current_location_lat_long/current_location_lat_long_cubit.dart';
// import 'package:willcartfood/location/screens/add_address_from_map.dart';
// import 'package:willcartfood/location/screens/address_book_screen.dart';
// import 'package:willcartfood/location/screens/featch_current_location_screen.dart';
// import 'package:willcartfood/location/screens/search_placess_screen.dart';
// import 'package:willcartfood/main_home/accounts/screens/my_accounts_screen.dart';
// import 'package:willcartfood/main_home/accounts/screens/terms_and_condictions.dart';
// import 'package:willcartfood/main_home/food_module/food_bottom_bar/bottom_bar/food_bottom_sscreen.dart';
// import 'package:willcartfood/main_home/food_module/food_home/screens/food_home_screen.dart';
// import 'package:willcartfood/main_home/pick_drop_module/pick_and_drop_bottom_bar/bottom_bar/pick_drop_bottom_bar.dart';
// import 'package:willcartfood/main_home/pick_drop_module/pick_drop_home/pick_and_drop_enter_details/screens/enter_pick_and_drop_details_screen.dart';
// import 'package:willcartfood/main_home/pick_drop_module/pick_drop_home/screens/pick_drop_home.dart';
// import 'package:willcartfood/main_home/ride_booking_module/ride_book_home/screens/ride_booking_home.dart';
// import 'package:willcartfood/main_home/ride_booking_module/ride_booking_bottom_bar/bottom_bar/ride_booking_bottom_bar.dart';
// import 'package:willcartfood/main_home/screens/main_home_screen.dart';
// import 'package:willcartfood/main_home/services_module/services_bottom_bar/bottom_bar/services_bottom_bar.dart';
// import 'package:willcartfood/main_home/services_module/services_home/screens/services_home_screen.dart';
// import 'package:willcartfood/main_home_bottom_bar/screens/main_home_bottom_bar.dart';
// import 'package:willcartfood/onboarding/screens/onboarding_screen.dart';
// import 'package:willcartfood/router/animated_page_route.dart';

// class GoRouterManager {
//   /// The route configuration.
//   static final rootNavigatorKey = GlobalKey<NavigatorState>();

//   GoRouter router = GoRouter(
//     navigatorKey: rootNavigatorKey,
//     debugLogDiagnostics: true,
//     initialLocation: "/",
//     routes: <RouteBase>[
//       //Onboarding
//       GoRoute(
//         name: OnboardingScreen.routeName,
//         path: "/${OnboardingScreen.routeName}",
//         builder: (BuildContext context, GoRouterState state) {
//           return const OnboardingScreen();
//         },
//       ),

//       //TermsANDConditions
//       GoRoute(
//         name: TermsAndConditionsScreen.routeName,
//         path: "/${TermsAndConditionsScreen.routeName}",
//         builder: (BuildContext context, GoRouterState state) {
//           return const TermsAndConditionsScreen();
//         },
//       ),
//       //Authentication
//       GoRoute(
//         name: SignUpScreen.routeName,
//         path: "/${SignUpScreen.routeName}",
//         builder: (BuildContext context, GoRouterState state) {
//           return const SignUpScreen();
//         },
//       ),
//       //Login
//       GoRoute(
//         name: LoginScreen.routeName,
//         path: "/${LoginScreen.routeName}",
//         builder: (BuildContext context, GoRouterState state) {
//           return const LoginScreen();
//         },
//         routes: [
//           // VerifiyOtp
//           GoRoute(
//             name: VerifyOtpScreen.routeName,
//             path: VerifyOtpScreen.routeName,
//             builder: (BuildContext context, GoRouterState state) {
//               return VerifyOtpScreen(
//                   phoneNumber: state.uri.queryParameters['mobile']!,
//                   fromRoute: state.uri.queryParameters['from_route']!);
//             },
//           ),
//           GoRoute(
//             name: FetchCurrentLocationScreen.routeName,
//             path: FetchCurrentLocationScreen.routeName,
//             builder: (BuildContext context, GoRouterState state) {
//               return const FetchCurrentLocationScreen();
//             },
//           ),

//           // //ChangePassword
//           // GoRoute(
//           //   name: ChangePasswordScreen.routeName,
//           //   path: ChangePasswordScreen.routeName,
//           //   builder: (BuildContext context, GoRouterState state) {
//           //     return ChangePasswordScreen(
//           //       userName: state.uri.queryParameters['user_name']!,
//           //     );
//           //   },
//           // ),

//           // //VerifyOTP
//           // GoRoute(
//           //   name: VerifyOTPScreen.routeName,
//           //   path: VerifyOTPScreen.routeName,
//           //   builder: (BuildContext context, GoRouterState state) {
//           //     final isForgotPassword =
//           //         state.uri.queryParameters['is_forgot_password'];

//           //     return VerifyOTPScreen(
//           //       userName: state.uri.queryParameters['user_name']!,
//           //       isForgetPassword: isForgotPassword == null
//           //           ? false
//           //           : isForgotPassword.toBool(),
//           //     );
//           //   },
//           // ),
//         ],
//       ),

//       GoRoute(
//         parentNavigatorKey: rootNavigatorKey,
//         name: "/",
//         path: "/",
//         builder: (context, state) => const HomeRoute(),
//         routes: [
//           GoRoute(
//               name: MainHomeBottomBarScreen.routeName,
//               path: MainHomeBottomBarScreen.routeName,
//               builder: (BuildContext context, GoRouterState state) {
//                 return const MainHomeBottomBarScreen();
//               },
//               routes: [
//                 //Main Home
//                 GoRoute(
//                   name: MainHomeScreen.routeName,
//                   path: MainHomeScreen.routeName,
//                   builder: (BuildContext context, GoRouterState state) {
//                     return const MainHomeScreen();
//                   },
//                   routes: [
//                     GoRoute(
//                       name: AddressBookDataScreen.routeName,
//                       path: AddressBookDataScreen.routeName,
//                       pageBuilder: (BuildContext context, GoRouterState state) {
//                         final type =
//                             state.extra != null ? state.extra as String : null;
//                         return animatedPageRoute(
//                           pageKey: state.pageKey,
//                           child: AddressBookDataScreen(
//                             type: type,
//                           ),
//                           navigationDirection: NavigationDirection.right,
//                         );
//                       },
//                     ),

//                     //Food Bottom bar
//                     GoRoute(
//                       name: FoodBottomBar.routeName,
//                       path: FoodBottomBar.routeName,
//                       builder: (BuildContext context, GoRouterState state) {
//                         return const FoodBottomBar();
//                       },
//                     ),

//                     GoRoute(
//                         name: PickDropBottomBar.routeName,
//                         path: PickDropBottomBar.routeName,
//                         builder: (BuildContext context, GoRouterState state) {
//                           return const PickDropBottomBar();
//                         },
//                         routes: [
//                           //Main Home
//                           GoRoute(
//                               name: PickAndDropHome.routeName,
//                               path: PickAndDropHome.routeName,
//                               builder:
//                                   (BuildContext context, GoRouterState state) {
//                                 return const PickAndDropHome();
//                               },

//                               ///EnterPickAndDropScreen
//                               routes: [
//                                 //Main Home
//                                 GoRoute(
//                                   name: EnterPickAndDropScreen.routeName,
//                                   path: EnterPickAndDropScreen.routeName,
//                                   builder: (BuildContext context,
//                                       GoRouterState state) {
//                                     return const EnterPickAndDropScreen();
//                                   },
//                                 ),
//                               ]),
//                         ]),

//                     GoRoute(
//                         name: RideBookingBottomBar.routeName,
//                         path: RideBookingBottomBar.routeName,
//                         builder: (BuildContext context, GoRouterState state) {
//                           return const RideBookingBottomBar();
//                         },
//                         routes: [
//                           //Main Home
//                           GoRoute(
//                             name: RideBookingHome.routeName,
//                             path: RideBookingHome.routeName,
//                             builder:
//                                 (BuildContext context, GoRouterState state) {
//                               return const RideBookingHome();
//                             },
//                           ),
//                         ]),
//                     GoRoute(
//                         name: ServicesBottomBar.routeName,
//                         path: ServicesBottomBar.routeName,
//                         builder: (BuildContext context, GoRouterState state) {
//                           return const ServicesBottomBar();
//                         },
//                         routes: [
//                           //Main Home
//                           GoRoute(
//                             name: ServicesHomeScreen.routeName,
//                             path: ServicesHomeScreen.routeName,
//                             builder:
//                                 (BuildContext context, GoRouterState state) {
//                               return const ServicesHomeScreen();
//                             },
//                           ),
//                         ]),

//                     ///food home screen
//                     GoRoute(
//                       name: FoodHomeScreen.routeName,
//                       path: FoodHomeScreen.routeName,
//                       builder: (BuildContext context, GoRouterState state) {
//                         return const FoodHomeScreen();
//                       },
//                     ),

//                     ///search location screen
//                     GoRoute(
//                       name: SearchAddAddressScreen.routeName,
//                       path: SearchAddAddressScreen.routeName,
//                       builder: (BuildContext context, GoRouterState state) {
//                         return const SearchAddAddressScreen();
//                       },
//                     ),

//                     GoRoute(
//                       name: SearchLocationPlacessScreen.routeName,
//                       path: SearchLocationPlacessScreen.routeName,
//                       pageBuilder: (BuildContext context, GoRouterState state) {
//                         return animatedPageRoute(
//                           navigationDirection: NavigationDirection.top,
//                           pageKey: state.pageKey,
//                           child: BlocProvider.value(
//                             value: state.extra as CurrentLocationServiceCubit,
//                             child: const SearchLocationPlacessScreen(),
//                           ),
//                         );
//                       },
//                     ),
//                     GoRoute(
//                       name: MyAccountsScrren.routeName,
//                       path: MyAccountsScrren.routeName,
//                       builder: (BuildContext context, GoRouterState state) {
//                         return const MyAccountsScrren();
//                       },
//                     ),
//                   ],
//                 ),
//               ]),
//         ],
//       ),
//     ],
//   );

// //  void resetRoutesToFirst() {
// //     _rootNavigatorKey.currentState?.pushReplacementNamed("/");
// //   }
// }
