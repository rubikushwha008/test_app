// import 'dart:convert';

// import 'package:awesome_notifications/awesome_notifications.dart';
// import 'package:awesome_notifications_fcm/awesome_notifications_fcm.dart';
// import 'package:deep_route/deep_route.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:willcartfood/main.dart';
// import 'package:willcartfood/main_home/food_module/food_bottom_bar/bottom_bar/food_bottom_sscreen.dart';
// import 'package:willcartfood/notification/model/payload_model.dart';
// import 'package:willcartfood/router/go_routes.dart';

// import '../../main_home_bottom_bar/screens/main_home_bottom_bar.dart';
// // import 'package:flymengo_delivery_boy_app/delivery_boy_screens/new_order/repository/new_order_repository.dart';
// // import 'package:flymengo_delivery_boy_app/delivery_boy_screens/new_order/screens/new_order_screen.dart';
// // import 'package:flymengo_delivery_boy_app/main.dart';
// // import 'package:flymengo_delivery_boy_app/notification/model/payload_model.dart';

// ///  *********************************************
// ///     NOTIFICATION CONTROLLER
// ///  *********************************************
// ///
// class NotificationController {
//   /// *********************************************
//   ///   INITIALIZATION METHODS
//   /// *********************************************
//   ///

//   static Future<void> initializeLocalNotifications({
//     required bool debug,
//   }) async {
//     print("FirstROute1${MyApp.navigatorKey.currentState}");
//     final buzzerNotificationChannel = NotificationChannel(
//       channelKey: 'buzzer_channel', // id
//       channelName: 'Buzzer', // channel title
//       channelDescription:
//           'This channel is used for notifications Buzzer.', // description
//       channelShowBadge: true,
//       importance: NotificationImportance.High,
//       soundSource: "resource://raw/warning",
//       defaultPrivacy: NotificationPrivacy.Private,
//       defaultColor: Colors.deepPurple,
//       ledColor: Colors.deepPurple,
//     );
//     final normalNotificationChannel = NotificationChannel(
//       channelKey: 'alerts',
//       channelName: 'Alerts',
//       channelDescription: 'Notification to recieve the updates',
//       playSound: true,
//       importance: NotificationImportance.High,
//       defaultPrivacy: NotificationPrivacy.Private,
//       defaultColor: Colors.deepPurple,
//       ledColor: Colors.deepPurple,
//     );
//     await AwesomeNotifications().initialize(
//         null, //'resource://drawable/res_app_icon',//
//         [buzzerNotificationChannel, normalNotificationChannel],
//         debug: debug);

//     // Get initial notification action is optional
//     // initialAction =
//     await AwesomeNotifications()
//         .getInitialNotificationAction(removeFromActionEvents: false);
//   }

//   static Future<void> initializeRemoteNotifications({
//     required bool debug,
//   }) async {
//     print("FirstROute2${MyApp.navigatorKey.currentState}");
//     await AwesomeNotificationsFcm().initialize(
//       onFcmSilentDataHandle: NotificationController.mySilentDataHandle,
//       onFcmTokenHandle: NotificationController.myFcmTokenHandle,
//       onNativeTokenHandle: NotificationController.myNativeTokenHandle,
//       licenseKeys:
//           // On this example app, the app ID / Bundle Id are different
//           // for each platform, so i used the main Bundle ID + 1 variation
//           [
//         // me.carda.awesomeNotificationsFcmExample
//         'B3J3yxQbzzyz0KmkQR6rDlWB5N68sTWTEMV7k9HcPBroUh4RZ/Og2Fv6Wc/lE'
//             '2YaKuVY4FUERlDaSN4WJ0lMiiVoYIRtrwJBX6/fpPCbGNkSGuhrx0Rekk'
//             '+yUTQU3C3WCVf2D534rNF3OnYKUjshNgQN8do0KAihTK7n83eUD60=',

//         // me.carda.awesome_notifications_fcm_example
//         'UzRlt+SJ7XyVgmD1WV+7dDMaRitmKCKOivKaVsNkfAQfQfechRveuKblFnCp4'
//             'zifTPgRUGdFmJDiw1R/rfEtTIlZCBgK3Wa8MzUV4dypZZc5wQIIVsiqi0Zhaq'
//             'YtTevjLl3/wKvK8fWaEmUxdOJfFihY8FnlrSA48FW94XWIcFY=',
//       ],
//       debug: debug,
//     );
//   }

//   ///  *********************************************
//   ///     LOCAL NOTIFICATION EVENTS
//   ///  *********************************************
//   static Future<void> getInitialNotificationAction() async {
//     print("FirstROute3${MyApp.navigatorKey.currentState}");
//     ReceivedAction? receivedAction = await AwesomeNotifications()
//         .getInitialNotificationAction(removeFromActionEvents: true);
//     if (receivedAction == null) return;

//     Fluttertoast.showToast(
//       msg: 'Notification action launched app: $receivedAction',
//       backgroundColor: Colors.deepPurple,
//     );
//     print('Notification action launched app: $receivedAction');
//   }

//   ///  *********************************************
//   ///     REMOTE NOTIFICATION EVENTS
//   ///  *********************************************
//   /// Use this method to execute on background when a silent data arrives
//   /// (even while terminated)
//   @pragma("vm:entry-point")
//   static Future<void> mySilentDataHandle(FcmSilentData silentData) async {
//     print("FirstROute4${MyApp.navigatorKey.currentState}");
//     late String serviceType;
//     if (silentData.createdLifeCycle != NotificationLifeCycle.Foreground) {
//       serviceType = 'BACKGROUND';
//     } else {
//       serviceType = 'FOREGROUND';
//     }
//     NotificationPayloadModel? payloadModel;
//     print("+++++++++++++++++++++++++++++++++++++");
//     print(silentData.toMap());
//     if (silentData.data != null) {
//       print("SIlentData ${silentData.data}");
//       if (silentData.data != null) {
//         payloadModel = NotificationPayloadModel.fromJson(silentData.data);

//         print("**************************payloadModel: $payloadModel");

//         if (payloadModel.showNotification == '1') {
//           if (payloadModel.isOrderAcceptNotification == '1') {
//             final actionButtons = [
//               NotificationActionButton(
//                 key: 'ACCEPT',
//                 label: 'Accept',
//                 color: Colors.green,
//                 actionType: ActionType.SilentBackgroundAction,
//               ),
//               NotificationActionButton(
//                 key: 'DISMISS',
//                 label: 'Dismiss',
//                 actionType: ActionType.DismissAction,
//                 isDangerousOption: true,
//               ),
//             ];
//             await showNotification(
//               notificationContent:
//                   // notificationContent
//                   NotificationContent(
//                 id: -1,
//                 channelKey: payloadModel.androidChannelId ?? "alerts",
//                 title: payloadModel.title,
//                 body: payloadModel.body,
//                 bigPicture: payloadModel.image,
//                 largeIcon: payloadModel.image,
//                 payload: payloadModel.toMap(),
//                 notificationLayout: NotificationLayout.BigPicture,
//                 wakeUpScreen: true,

//                 //If true then on notification application will automatically open from the lock screen,
//                 //when the user unlock the device.
//                 fullScreenIntent: true,
//               ),
//               actionButtons: actionButtons,
//             );
//           } else {
//             await showNotification(
//                 notificationContent:
//                     // notificationContent
//                     NotificationContent(
//               id: -1,
//               channelKey: payloadModel.androidChannelId ?? "alerts",
//               title: payloadModel.title,
//               body: payloadModel.body,
//               bigPicture: payloadModel.image,
//               largeIcon: payloadModel.image,
//               payload: payloadModel.toMap(),
//               notificationLayout: NotificationLayout.BigPicture,
//               wakeUpScreen: true,

//               //If true then on notification application will automatically open from the lock screen,
//               //when the user unlock the device.
//               fullScreenIntent: true,
//             ));
//             print('baloooooooooooooooo');

//             // DeepRoute.to(FoodBottomBar());
//             // MyApp.navigatorKey.currentState?.push(
//             //     MaterialPageRoute(builder: (context) => const FoodBottomBar()));
//           }
//         }
//       } else {
//         // Your code to handle the notification when 'show_notification' is true

//         await executeLongTaskInBackground();
//       }
//     }
//   }

//   /// Use this method to detect when a new fcm token is received
//   @pragma("vm:entry-point")
//   static Future<void> myFcmTokenHandle(String token) async {}

//   /// Use this method to detect when a new native token is received
//   @pragma("vm:entry-point")
//   static Future<void> myNativeTokenHandle(String token) async {}

//   static Future<void> resetBadge() async {
//     await AwesomeNotifications().resetGlobalBadge();
//   }

//   ///  *********************************************
//   ///     REMOTE TOKEN REQUESTS
//   ///  *********************************************

//   static Future<String> requestFirebaseToken() async {
//     if (await AwesomeNotificationsFcm().isFirebaseAvailable) {
//       try {
//         return await AwesomeNotificationsFcm().requestFirebaseAppToken();
//       } catch (exception) {
//         debugPrint('$exception');
//       }
//     } else {
//       debugPrint('Firebase is not available on this project');
//     }
//     return '';
//   }

//   ///  *********************************************
//   ///     NOTIFICATION EVENTS LISTENER
//   ///  *********************************************
//   ///  Notifications events are only delivered after call this method
//   static Future<void> startListeningNotificationEvents() async {
//     print("FirstROute5${MyApp.navigatorKey.currentState}");
//     await AwesomeNotifications()
//         .setListeners(onActionReceivedMethod: onActionReceivedMethod);
//   }

//   ///  *********************************************
//   ///     NOTIFICATION EVENTS
//   ///  *********************************************
//   ///
//   @pragma('vm:entry-point')
//   static Future<void> onActionReceivedMethod(
//       ReceivedAction receivedAction) async {
//     print("FirstROute6${MyApp.navigatorKey.currentState}");
//     try {
//       print("*******************onActionReceivedMethod**********************");
//       print(
//           "receivedAction.buttonKeyPressed: ${receivedAction.buttonKeyPressed}");
//       print(receivedAction.toMap());
//       NotificationPayloadModel? payloadModel;
//       if (receivedAction.payload != null) {
//         payloadModel =
//             NotificationPayloadModel.fromJson(receivedAction.payload!);
//       }
//       print("************payloadModel*********");
//       print(payloadModel?.toMap());

//       if (receivedAction.actionType == ActionType.SilentAction ||
//           receivedAction.actionType == ActionType.SilentBackgroundAction) {
//         const message = "*******************SilentAction**********************";
//         print(message);
//         // Fluttertoast.showToast(
//         //   msg: message,
//         //   backgroundColor: Colors.deepPurple,
//         // );

//         // For background actions, you must hold the execution until the end
//         print(
//             'Message sent via notification input: "${receivedAction.buttonKeyInput}"');
//         // await executeLongTaskInBackground();
//         // if (payloadModel != null &&
//         //     payloadModel.operationId != null &&
//         //     payloadModel.isOrderAcceptNotification &&
//         //     receivedAction.buttonKeyPressed == "ACCEPT") {
//         //   // await NewOrderRepository()
//         //   //     .acceptingOrderApiCall(referId: payloadModel.operationId!);
//         // }
//       } else {
//         const message = "*******************TAP ACTION**********************";
//         print(message);

//         if (payloadModel != null &&
//             payloadModel.apptype == 'homeservices' &&
//             payloadModel.operationId != null) {
//           // await MyApp.navigatorKey.currentContext!
//           //     .read<ServiceBookingCubit>()
//           //     .fetchServiceOrderView(payloadModel.operationId, false);
//           // DeepRoute.to(ServiceBookingDetailsScreen(
//           //   orderId: payloadModel.operationId!,
//           // ));
//         }
//       }
//     } catch (e) {
//       //Error handling
//       Fluttertoast.showToast(
//         msg: e.toString(),
//         backgroundColor: Colors.red,
//       );
//       return;
//     }
//   }

//   ///  *********************************************
//   ///     BACKGROUND TASKS TEST
//   ///  *********************************************
//   static Future<void> executeLongTaskInBackground() async {
//     //API call
//     print("starting long task");
//     // await Future.delayed(const Duration(seconds: 4));
//     // final url = Uri.parse("http://google.com");
//     // final re = await http.get(url);
//     // print(re.body);
//     print("long task done");
//   }

//   static Future<void> showNotification({
//     required NotificationContent notificationContent,
//     List<NotificationActionButton>? actionButtons,
//     NotificationSchedule? schedule,
//   }) async {
//     bool isAllowed = await AwesomeNotifications().isNotificationAllowed();
//     if (!isAllowed) {
//       isAllowed =
//           await AwesomeNotifications().requestPermissionToSendNotifications();
//     }
//     if (!isAllowed) return;
//     await AwesomeNotifications().createNotification(
//       content: notificationContent,
//       actionButtons: actionButtons,
//       schedule: schedule,
//     );
//   }

//   ///Dummy
//   static Future<void> createNewNotification() async {
//     final notificationContent = NotificationContent(
//       id: -1, // -1 is replaced by a random number
//       // channelKey: 'alerts',
//       channelKey: 'buzzer_channel',
//       title: 'Huston! The eagle has landed!',
//       body: "A small step for a man, but a giant leap to Flutter's community!",
//       bigPicture:
//           'https://storage.googleapis.com/cms-storage-bucket/d406c736e7c4c57f5f61.png',
//       largeIcon:
//           'https://storage.googleapis.com/cms-storage-bucket/0dbfcc7a59cd1cf16282.png',
//       //'asset://assets/images/balloons-in-sky.jpg',
//       notificationLayout: NotificationLayout.BigPicture,
//       payload: {'notificationId': '1234567890'},
//     );
//     final actionButtons = [
//       NotificationActionButton(key: 'REDIRECT', label: 'Redirect'),
//       NotificationActionButton(
//           key: 'REPLY',
//           label: 'Reply Message',
//           requireInputText: true,
//           actionType: ActionType.SilentAction),
//       NotificationActionButton(
//           key: 'DISMISS',
//           label: 'Dismiss',
//           actionType: ActionType.DismissAction,
//           isDangerousOption: true)
//     ];

//     await showNotification(
//       notificationContent: notificationContent,
//       actionButtons: actionButtons,
//     );
//   }

//   static Future<void> resetBadgeCounter() async {
//     await AwesomeNotifications().resetGlobalBadge();
//   }

//   static Future<void> cancelNotifications() async {
//     await AwesomeNotifications().cancelAll();
//   }
// }
