// import 'package:flutter/material.dart';
// import 'package:willcartfood/home_route.dart';
// import 'package:willcartfood/internet/screens/no_internet.dart';
// import 'package:willcartfood/splash/splash_screen.dart';

// Route<dynamic>? onGenerateRoute(RouteSettings settings) {
//   switch (settings.name) {
//     //Home route
//     case HomeRoute.routeName:
//       return MaterialPageRoute(builder: (_) => const HomeRoute());

//     // case NearToPickUp.routeName:
//     //   final Map<String, dynamic>? args =
//     //       settings.arguments as Map<String, dynamic>?;
//     //   final String refId = args?['ref_id'] ?? '';
//     //   final String apptype = args?['apptype'] ?? '';
//     //   // final arguments = settings.arguments as Map<String, String>;
//     //   return MaterialPageRoute(
//     //     builder: (_) => NearToPickUp(
//     //       refId: refId,
//     //       apptype: apptype,
//     //       // type: '',
//     //     ),
//     //   );

//     // case NewOrderScreen.routeName:
//     //   final Map<String, dynamic>? args =
//     //       settings.arguments as Map<String, dynamic>?;
//     //   final String orderId = args?['orderId'] ?? '';
//     //   final String apptype = args?['apptype'] ?? '';
//     //   // final orderId = settings.arguments as String;
//     //   // final apptype = settings.arguments as String;
//     //   return MaterialPageRoute(
//     //     builder: (_) => NewOrderScreen(orderId: orderId, apptype: apptype),
//     //   );

//     case NoInterNetScreen.routeName:
//       return MaterialPageRoute(builder: (_) => const NoInterNetScreen());
//   }
//   return null;
// }
