import 'dart:convert';
import 'dart:io';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:clarity_flutter/clarity_flutter.dart';

import 'package:deep_route/deep_material_app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:willcartfood/authentication/logic/authentication_bloc/authentication_bloc.dart';
import 'package:willcartfood/authentication/logic/login_bloc.dart';
import 'package:willcartfood/authentication/repository/auth_repository.dart';
import 'package:willcartfood/home_route.dart';
import 'package:willcartfood/internet/logic/cubit/internet_check_cubit.dart';
import 'package:willcartfood/location/logic/add_delete_address/cubit/add_delete_address_cubit.dart';
import 'package:willcartfood/location/logic/current_location_lat_long/current_location_lat_long_cubit.dart';
import 'package:willcartfood/location/repository/address_book_repository.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/cms_data_cubit.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/featch_profile_data_cubit.dart';
import 'package:willcartfood/main_home/accounts/repository/account_details_repository.dart';
import 'package:willcartfood/main_home/accounts/repository/cms_data_repository.dart';
import 'package:willcartfood/main_home/food_module/Load_more_restaurants/logic/test_resto_cubit.dart';
import 'package:willcartfood/main_home/food_module/Load_more_restaurants/repository/test_resto_repo.dart';
import 'package:willcartfood/main_home/food_module/career_view/logic/FileUploadCubit/cubit/testuploadfile_cubit.dart';
import 'package:willcartfood/main_home/food_module/career_view/repository/file_upload_repository.dart';
import 'package:willcartfood/main_home/food_module/catering_request_add/logic/CateringRequest_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_bottom_bar/logic/cubit/food_bottom_bar_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/add_price/add_price_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/add_to_cart/AddToCart_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/cart_count/bloc/cart_count_bloc.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/check_box/check_boxcubit_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/get_option_price/get_option_price_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/inc_dec/inc_dec_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/radio_button/radio_button_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/repository/cart_count_repository.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/logic/test_restaurant_menu/test_restaurant_menu_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/repository/food_categories_test_repository.dart';
import 'package:willcartfood/main_home/food_module/food_home/logic/cubit/food_categories_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_home/logic/cubit/subscription_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_home/logic/home_banners/cubit/food_home_banners_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_home/repository/food_home_repository.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/logic/get_cart_test/get_cart_test_cubit.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/repository/get_cart_test_repository.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/widgets/cart_data_widget.dart';
import 'package:willcartfood/main_home/food_module/get_cart/logic/qutyUpdateApi/quntyUpdate_cubit.dart';
import 'package:willcartfood/main_home/food_module/get_cart/logic/test_time_slot/cubit/testtimeslot_cubit.dart';
import 'package:willcartfood/main_home/food_module/get_cart/repository/time_slot_repository.dart';
import 'package:willcartfood/main_home/food_module/load_more_filter_restaurents/repository/filter_resto_load_more_repository.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/logic/cubit/load_more_dish_search_cubit.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/logic/cubit/load_more_search_cubit.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/repository/load_more_search_repository.dart';
import 'package:willcartfood/main_home/food_module/my_wallet/logic/wallet_data/cubit/wallet_data_cubit.dart';
import 'package:willcartfood/main_home/food_module/my_wallet/repository/wallet_repository.dart';
import 'package:willcartfood/main_home/food_module/order_placed/logic/order_placed/OrderPlaced_cubit.dart';
import 'package:willcartfood/main_home/food_module/payment_method/logic/clear_cart/clear_cart_api_cubit.dart';
import 'package:willcartfood/main_home/food_module/payment_method/logic/proceed_pay/ProceedtoPay_cubit.dart';
import 'package:willcartfood/main_home/food_module/plus_membership/logic/plusmembership_bloc.dart';
import 'package:willcartfood/main_home/food_module/plus_membership/repository/plusmembership_repository.dart';
import 'package:willcartfood/main_home/main_home_logic/cubit/firebasetoken_cubit.dart';
import 'package:willcartfood/main_home/main_home_logic/cubit/main_home_dashboard_cubit.dart';
import 'package:willcartfood/main_home/main_home_repository/firebase_repository.dart';
import 'package:willcartfood/main_home/main_home_repository/main_home_repository.dart';
import 'package:willcartfood/main_home/my_orders/logic/RepeatOrderCubit/repeat_order_cubit.dart';
import 'package:willcartfood/main_home/my_orders/repository/order_repository.dart';
import 'package:willcartfood/main_home/notifications/logic/cubit/notifications_data_cubit.dart';
import 'package:willcartfood/main_home/notifications/repository/notifications_repository.dart';
import 'package:willcartfood/main_home/offers_for_you/logic/cubit/offers_for_you_cubit.dart';
import 'package:willcartfood/main_home/offers_for_you/repository/offers_for_you_repository.dart';
import 'package:willcartfood/main_home/rate_your_meal/logic/bloc/rating_bloc.dart';
import 'package:willcartfood/main_home/rate_your_meal/repository/rating_repo.dart';
import 'package:willcartfood/main_home/refer_a_friend/logic/bloc/referrals_data_bloc.dart';
import 'package:willcartfood/main_home/refer_a_friend/referel_repository/referrals_repository.dart';
import 'package:willcartfood/main_home/track_order/repository/DriverTrackingRepository.dart';
import 'package:willcartfood/main_home_bottom_bar/logic/main_bottom_bar_navigator/bottom_bar_navigator_cubit.dart';

import 'package:willcartfood/notification_latest/awesome_notification/notification_channel_service.dart';
import 'package:willcartfood/notification_latest/notification_implementation.dart';
import 'package:willcartfood/ride_module/ride_confirm/cubit/ride_chat_cubit.dart';
import 'package:willcartfood/splash/splash_controller/cubit/splash_controller_cubit.dart';
import 'package:willcartfood/version_control/cubit/version_control_cubit.dart';
import 'package:willcartfood/widgets/theme_colour.dart';

import 'main_home/food_module/apply_coupon/logic/couponAcailibility/coupon_availibility_check_cubit.dart';
import 'main_home/food_module/food_categories/restaurant_view/update_qty/update_qty_cubit.dart';
import 'main_home/my_orders/logic/cubit/my_all_orders_cubit.dart';
import 'main_home/my_orders/screens/pick_drop/logic/cubit/my_rides_pick_and_drop_cubit.dart';
import 'main_home/my_orders/screens/pick_drop/repository/my_orders_pick_and_drop_repository.dart';
import 'main_home/order_details/logic/download_invoice/cubit/download_invoice_cubit.dart';
import 'main_home/order_details/logic/order_detail/payment_cubit.dart';
import 'main_home/track_order/logic/cubit/delivery_boy_tracking_cubit.dart';
import 'notification_latest/noti_service.dart';
import 'pick_and_drop_bottom_bar/logic/cubit/pick_drop_bottom_cubit.dart';
import 'pick_drop_home/logic/cubit/ongoing_rides_cubit.dart';
import 'pick_drop_home/logic/cubit/pick_drop_home_cubit.dart';
import 'pick_drop_home/pick_and_drop_enter_details/logic/address/cubit/pick_drop_address_cubit.dart';
import 'pick_drop_home/pick_and_drop_enter_details/logic/pick_drop_details/coupons/cubit/featch_pick_up_coupons_cubit.dart';
import 'pick_drop_home/pick_and_drop_enter_details/logic/pick_drop_details/cubit/pick_and_drop_details_cubit.dart';
import 'pick_drop_home/pick_and_drop_enter_details/logic/pick_drop_details/cubit/tips/cubit/tips_and_rules_cubit.dart';
import 'pick_drop_home/pick_and_drop_enter_details/logic/pick_drop_details/payment_method/cubit/payment_method_cubit.dart';
import 'pick_drop_home/pick_and_drop_enter_details/logic/pick_drop_details/pick_drop_confirm_ride/cubit/pick_drop_confirm_ride_cubit.dart';
import 'pick_drop_home/pick_and_drop_enter_details/repository/enter_pick_up_drop_repository.dart';
import 'pick_drop_home/pick_and_drop_enter_details/repository/pick_and_drop_address_repository.dart';
import 'pick_drop_home/pick_and_drop_enter_details/repository/pick_drop_ride_confirm_repository.dart';
import 'pick_drop_home/pick_drop_repository/ongoing_rides_repository.dart';
import 'pick_drop_home/pick_drop_repository/pick_drop_home_repository.dart';
import 'ride_module/book_ride/cubit/location_by_prediction_cubit.dart';
import 'ride_module/book_ride/cubit/ride_address_list_cubit.dart';
import 'ride_module/book_ride/cubit/select_ride_address_cubit.dart';
import 'ride_module/book_ride/repository/location_by_prediction_repository.dart';
import 'ride_module/book_ride/repository/ride_address_list_repository.dart';
import 'ride_module/ride_book_home/logic/cubit/ride_booking_home_cubit.dart';
import 'ride_module/ride_book_home/ride_booking_repository/ride_book_home_repository.dart';
import 'ride_module/ride_confirm/cubit/ride_confirm_cubit.dart';
import 'ride_module/ride_confirm/repository/ride_confirm_repository.dart';
import 'ride_module/ride_map/cubit/ride_map_cubit.dart';
import 'ride_module/ride_map/repository/ride_map_repository.dart';

//To bypass the ssl certificate handshake issue on android 8 below devices
class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

@pragma('vm:entry-point')
Future<void> removeAndRecreateNotificationChannels(
    BuildContext? context, String type) async {
  try {
    // Directly remove the channels if they exist
    final removedAlerts = await AwesomeNotifications().removeChannel('alerts');
    if (removedAlerts) {
      print('alerts channel removed');
    } else {
      print('alerts channel not found (or already removed)');
    }

    final removedBuzzer =
        await AwesomeNotifications().removeChannel('buzzer_channel');
    if (removedBuzzer) {
      print('buzzer_channel removed');
    } else {
      print('buzzer_channel not found (or already removed)');
    }

    // Create notification channels
    const String sound = 'resource://raw/warning';
    final notification = NotificationImplementation(
      awesomeChannelService: AwesomeChannelService(
        sound: sound,
      ),
    );

    // Initialize notifications on a background thread
    await Future.wait<void>([
      notification.initialize(),
      notification.fcmInitialize(),
    ]);

    if (type == 'init' && context != null) {
      final notificationService =
          NotificationService(FlutterLocalNotificationsPlugin());
      await notificationService.initialize(context);
    }
  } catch (e) {
    print('Error in removeAndRecreateNotificationChannels: $e');
  }
}

// Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   // If you're going to use other Firebase services in the background, such as Firestore,
//   // make sure you call `initializeApp` before using other Firebase services.
//   // await FirebaseMessaging.instance.requestPermission();
//   NotificationSettings settings =
//       await FirebaseMessaging.instance.requestPermission();
//   if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//     print('User granted permission for notifications');
//   } else {
//     print('User declined or has not granted permission for notifications');
//   }
//   print('Handling a background message ${message.notification!.title}');
//   print(message.notification!.title);
// }

void main() async {
  // Repeat above line for each channel key you use
  HttpOverrides.global = MyHttpOverrides();
  //Firebase setup
  WidgetsFlutterBinding.ensureInitialized();
  final config = ClarityConfig(
      projectId:
          "uv6dtu7wtn", // You can find it on the Settings page of Clarity dashboard.
      logLevel: LogLevel
          .None // Note: Use "LogLevel.Verbose" value while testing to debug initialization issues.
      );
  // Delete old notification channels to apply new settings
  // await AwesomeNotifications().removeChannel('alerts');
  // await AwesomeNotifications().removeChannel('buzzer_channel');

  await FlutterDownloader.initialize();
  await Firebase.initializeApp();
  await Permission.notification.isDenied.then((value) {
    if (value) {
      Permission.notification.request();
    }
  });

  // Subscribe only USER app to topic
  if (Platform.isAndroid) {
    await FirebaseMessaging.instance.subscribeToTopic("users");
    print("✅ Subscribed to 'users' topic (User app)");
  }

  FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
    // You can display a notification popup here
    if (message.notification != null) {
      print("main first ${message.data.toString()}");
    }
  });

  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
    // Handle foreground messages here
    if (message.notification != null) {
      print("main open initstate ${message.data.toString()}");

      print(message.data);
      print(message.data['type']);
      if (message.data['order_accept_notification'] == '1') {
        // MyApp.navigatorKey.currentState?.pushNamed(
        //   NewOrderScreen.routeName,
        //   arguments: {
        //     'orderId': message.data['operation_id'],
        //     'apptype': message.data['apptype']
        //   },
        // );
      }
    }
  });
  String sound = 'resource://raw/warning';
  final notification = NotificationImplementation(
    awesomeChannelService: AwesomeChannelService(
      // notificationIcon: icon,
      sound: sound,
    ),
  );
  notification.initialize();
  notification.fcmInitialize();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitDown,
    DeviceOrientation.portraitUp,
  ]);

  runApp(ClarityWidget(
    app: const MyApp(),
    clarityConfig: config,
  ));
  // runZonedGuarded(
  //     () {
  //       runApp(const MyApp());
  //     },
  //     (error, stack) {},
  //     zoneSpecification: ZoneSpecification(
  //       print: (self, parent, zone, line) {
  //         if (kDebugMode) {
  //           parent.print(zone, line); // allow only in debug
  //         }
  //         // otherwise do nothing (release/profile = no logs)
  //       },
  //     ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  late AuthenticationBloc authenticationBloc;
  late AuthRepository authRepository;

  @override
  void initState() {
    super.initState();
    // storeHomeSessionId();
    // _initializeClarity();
    String sound = 'resource://raw/warning';
    final notification = NotificationImplementation(
      awesomeChannelService: AwesomeChannelService(
        // notificationIcon: icon,
        sound: sound,
      ),
    );
    notification.initialize();
    notification.fcmInitialize();
    final notificationService =
        NotificationService(FlutterLocalNotificationsPlugin());
    notificationService.initialize(context);
    authRepository = AuthRepository();

    authenticationBloc = AuthenticationBloc(
      authRepository: authRepository,
    );
    authenticationBloc.add(AppStarted());
  }

  // void _initializeClarity() {
  //   final config = ClarityConfig(
  //       projectId:
  //           "uv6dtu7wtn", // You can find it on the Settings page of Clarity dashboard.
  //       logLevel: LogLevel
  //           .None // Note: Use "LogLevel.Verbose" value while testing to debug initialization issues.
  //       );

  //   Clarity.initialize(context, config);
  // }

  @override
  void didChangeDependencies() async {
    super.didChangeDependencies();

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      print("didchange first notidata${jsonEncode(message.toMap())}");
      if (message.notification != null) {
        if (message.data['order_accept_notification'] == '1') {
          // MyApp.navigatorKey.currentState?.pushNamed(
          //   NewOrderScreen.routeName,
          //   arguments: {
          //     'orderId': message.data['operation_id'],
          //     'apptype': message.data['apptype']
          //   },
          // );
        }
      }
    });
    print("notifications");
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
      print("didchange opened notidata${jsonEncode(message.toMap())}");
      if (message.data['order_accept_notification'] == '1') {
        // MyApp.navigatorKey.currentState?.pushNamed(
        //   NewOrderScreen.routeName,
        //   arguments: {
        //     'orderId': message.data['operation_id'],
        //     'apptype': message.data['apptype']
        //   },
        // );
      }
    });
  }

  storeHomeSessionId() async {
    await authPref.generateServiceSessionId();
  }

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: authRepository),
        RepositoryProvider(create: (context) => MainHomeRepository()),
        RepositoryProvider(create: (context) => FoodHomeRepository()),
        RepositoryProvider(create: (context) => AddressBookRepository()),
        RepositoryProvider(create: (context) => OrdersDataRespository()),
        RepositoryProvider(create: (context) => OrdersDataRespository()),
        RepositoryProvider(create: (context) => LoadMoreSearchRespository()),
        RepositoryProvider<CartCountRespository>(
          create: (context) => CartCountRespository(),
        ),
        RepositoryProvider(
            create: (context) => FilterRestoLoadMoreRespository()),
        RepositoryProvider(create: (context) => TestRestoRespository()),
        RepositoryProvider(create: (context) => GetCartTestRepository()),
        RepositoryProvider(create: (context) => TimeSlotRepository()),
        RepositoryProvider(create: (context) => FoodCategoriesTestRepository()),
        RepositoryProvider(create: (context) => ProfileDataRepository()),
        RepositoryProvider(create: (context) => DriverTrackingRepository()),
        RepositoryProvider.value(value: PlusMembershipRepository),
        RepositoryProvider(create: (context) => CmsDataRepository()),
        RepositoryProvider<FileUploadRepository>(
          create: (context) => FileUploadRepository(),
        ),
        RepositoryProvider<FireBaseRepository>(
          create: (context) => FireBaseRepository(),
        ),
        RepositoryProvider<OffersForYouRepository>(
          create: (context) => OffersForYouRepository(),
        ),
        RepositoryProvider<MyWalletRepository>(
          create: (context) => MyWalletRepository(),
        ),
        RepositoryProvider<NotificationsRepository>(
          create: (context) => NotificationsRepository(),
        ),

        //PickUp
        RepositoryProvider(create: (context) => PickAndDropHomeRepository()),
        RepositoryProvider(create: (context) => PickAndAddressBookRepository()),
        RepositoryProvider(
            create: (context) => EnterPickDropDetailsRepository()),
        RepositoryProvider(
            create: (context) => PickDropRideConfirmRepository()),
        RepositoryProvider<PickAndDropMyOrdersRepository>(
          create: (context) => PickAndDropMyOrdersRepository(),
        ),
        RepositoryProvider<RideMapRepository>(
          create: (context) => RideMapRepository(),
        ),
        RepositoryProvider<RideConfirmRepository>(
          create: (context) => RideConfirmRepository(),
        ),
        RepositoryProvider<RideAddressListRepository>(
          create: (context) => RideAddressListRepository(),
        ),
        RepositoryProvider<LocationByPredictionRepository>(
          create: (context) => LocationByPredictionRepository(),
        ),
        RepositoryProvider(create: (context) => RideBookingHomeRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          //splash cubit
          BlocProvider(create: (context) => SplashControllerCubit()),
          BlocProvider(create: (context) => InternetCheckCubit()),
          BlocProvider(create: (context) => VersionControlCubit()),

          //Internet cubit
          BlocProvider(
            create: (context) =>
                InternetCheckCubit(enableInitialConnectionCheck: true),
          ),
          //Bottom bar
          BlocProvider(
            create: (context) => BottomBarNavigatorCubit(),
          ),
          BlocProvider(
            create: (context) => CouponAvailibilityCheckCubit(couponcode: ''),
          ),
          //FoodBottomBar
          BlocProvider(
            create: (context) => FoodBottomBarCubit(),
          ),

          BlocProvider(
            create: (context) =>
                FoodHomeBannersCubit(context.read<FoodHomeRepository>()),
          ),
          BlocProvider(
            create: (context) =>
                CartCountBloc(cartCountRespository: CartCountRespository()),
          ),
          BlocProvider(
            create: (context) =>
                FoodCategoriesCubit(context.read<FoodHomeRepository>()),
          ),
          BlocProvider(
            create: (context) => CurrentLocationServiceCubit(),
          ),
          //Authentication
          BlocProvider.value(value: authenticationBloc),
          //Home Banners
          BlocProvider(
            create: (context) => MainHomeDashboardCubit(
              context.read<MainHomeRepository>(),
            ),
          ),
          BlocProvider(
            create: (context) => LoginBloc(
              authRepository: context.read<AuthRepository>(),
              authenticationBloc: context.read<AuthenticationBloc>(),
            ),
          ),
          BlocProvider(
            create: (context) => AddDeleteAddressCubit(
              context.read<AddressBookRepository>(),
            ),
          ),
          BlocProvider(
            create: (context) =>
                BusinessListCubit(context.read<TestRestoRespository>()),
          ),
          BlocProvider(
            create: (context) =>
                GetCartTestCubit(context.read<GetCartTestRepository>()),
          ),
          BlocProvider(
            create: (context) =>
                LoadMoreSearchCubit(context.read<LoadMoreSearchRespository>()),
          ),

          BlocProvider(
            create: (context) => LoadMoreDishSearchCubit(
                context.read<LoadMoreSearchRespository>()),
          ),

          BlocProvider(
            create: (context) => ProceedPayCubit(),
          ),
          BlocProvider(
            create: (context) =>
                TesttimeslotCubit(context.read<TimeSlotRepository>()),
          ),
          BlocProvider(
            create: (context) =>
                NotificationsDataCubit(context.read<NotificationsRepository>()),
          ),
          BlocProvider(
            create: (context) => AddToCartCubit(),
          ),
          BlocProvider(
            create: (context) => IncDecCubit(),
          ),
          BlocProvider(
            create: (context) => CheckBoxCubit(),
          ),
          BlocProvider(
            create: (context) => AddPriceCubit(),
          ),
          BlocProvider(
            create: (context) => RadioButtonCubit(),
          ),
          BlocProvider(
            create: (context) => GetOptionPriceCubit(),
          ),
          BlocProvider(
            create: (context) => TestRestaurantMenuCubit(
                context.read<FoodCategoriesTestRepository>()),
          ),
          BlocProvider(
            create: (context) => DeliveryBoyTrackingCubit(
                context.read<DriverTrackingRepository>()),
          ),

          BlocProvider(
            create: (context) => ImageSliderCubit(),
          ),
          BlocProvider(
            create: (context) => ClearCartApiCubit(),
          ),
          BlocProvider(
            create: (context) => quntyUpdateCubit(),
          ),
          BlocProvider(
            create: (context) => OrderPlacedCubit(),
          ),
          BlocProvider(
            create: (context) =>
                FeatchProfileDataCubit(context.read<ProfileDataRepository>()),
          ),
          BlocProvider(
            create: (context) =>
                RatingBloc(ratingRepo: RatingScreenRespository()),
          ),
          // BlocProvider(
          //   create: (context) => DriverTrackingBloc(
          //       driverTrackingRepository: DriverTrackingRepository()),
          // ),
          BlocProvider(
            create: (context) =>
                CmsDataCubit(context.read<CmsDataRepository>()),
          ),

          BlocProvider(
            create: (context) => RepeatOrderCubit(),
          ),
          BlocProvider(
            create: (context) =>
                FirebasetokenCubit(context.read<FireBaseRepository>()),
          ),

          BlocProvider(
            create: (context) => PlusmembershipBloc(
                plusMembershipRepository: PlusMembershipRepository()),
          ),

          BlocProvider(
            create: (context) =>
                TestuploadfileCubit(context.read<FileUploadRepository>()),
          ),
          BlocProvider(
            create: (context) => CateringRequestCubit(),
          ),
          BlocProvider(
            create: (context) =>
                OffersForYouCubit(context.read<OffersForYouRepository>()),
          ),
          BlocProvider(
            create: (context) =>
                ReferralsDataBloc(refferalRepository: RefferalRepository()),
          ),
          BlocProvider(
            create: (context) =>
                WalletDataCubit(context.read<MyWalletRepository>()),
          ),

          BlocProvider(
            create: (context) => DownloadInvoiceCubit(),
          ),
          BlocProvider(
            create: (context) => SubscriptionCubit(),
          ),
          BlocProvider(
            create: (context) =>
                MyAllOrdersCubit(context.read<OrdersDataRespository>()),
          ),

          //pickup
          BlocProvider(
            create: (context) =>
                RideBookingHomeCubit(context.read<RideBookingHomeRepository>()),
          ),

          BlocProvider(
              create: (context) => FeatchPickUpCouponsCubit(
                  context.read<EnterPickDropDetailsRepository>())),
          BlocProvider(
              create: (context) => PickAndDropDetailsCubit(
                  context.read<EnterPickDropDetailsRepository>())),
          BlocProvider(
              create: (context) => PickDropConfirmRideCubit(
                  context.read<PickDropRideConfirmRepository>())),
          BlocProvider(
              create: (context) => PickDropAddressCubit(
                  context.read<PickAndAddressBookRepository>())),
          BlocProvider(
              create: (context) =>
                  PickDropHomeCubit(context.read<PickAndDropHomeRepository>())),
          BlocProvider(
            create: (context) => MyRidesPickAndDropCubit(
                context.read<PickAndDropMyOrdersRepository>()),
          ),
          BlocProvider(
            create: (context) => SelectRideAddressCubit(),
          ),
          BlocProvider(
            create: (context) =>
                RideAddressListCubit(context.read<RideAddressListRepository>()),
          ),
          BlocProvider(
            create: (context) => LocationByPredictionCubit(),
          ),
          BlocProvider(
              create: (context) =>
                  OngoingRidesCubit(context.read<PickAndDropHomeRepository>())),
          BlocProvider(
            create: (context) =>
                RideMapCubit(context.read<RideMapRepository>()),
          ),
          BlocProvider(create: (context) => PickUpDropPaymentMethodCubit()),
          BlocProvider(
              create: (context) => TipsAndRulesCubit(
                  context.read<PickDropRideConfirmRepository>())),
          BlocProvider(
            create: (context) =>
                RideConfirmCubit(context.read<RideConfirmRepository>()),
          ),
          BlocProvider(create: (context) => PickDropBottomCubit()),
          BlocProvider(create: (context) => OrderPaymentCubit()),
          BlocProvider(create: (context) => RideChatCubit()),

          BlocProvider(create: (context) => UpdateQtyCubit(qty: 0)),
        ],
        child: SafeArea(
          top: false,
          child: DeepMaterialApp(
            home: const HomeRoute(),
            debugShowCheckedModeBanner: false,
            title: 'Willcart',
            navigatorKey: MyApp.navigatorKey,
            // onGenerateRoute: onGenerateRoute,
            theme: ThemeData(
              primarySwatch: ThemeColor.primarySwatchThemeColor(0xff000000),
              useMaterial3: false,
            ),
          ),
        ),
      ),
    );
  }
}
