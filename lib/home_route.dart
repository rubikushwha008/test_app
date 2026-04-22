import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/authentication/logic/authentication_bloc/authentication_bloc.dart';
import 'package:willcartfood/authentication/screens/login_screen.dart';
import 'package:willcartfood/authentication/screens/sign_up_screen.dart';
import 'package:willcartfood/internet/logic/cubit/internet_check_cubit.dart';
import 'package:willcartfood/internet/screens/no_internet.dart';
import 'package:willcartfood/location/screens/featch_current_location_screen.dart';
import 'package:willcartfood/onboarding/screens/onboarding_screen.dart';
import 'package:willcartfood/splash/splash_controller/cubit/splash_controller_cubit.dart';
import 'package:willcartfood/splash/splash_screen.dart';
import 'package:willcartfood/widgets/loading_screen.dart';

import 'utility/api_manager/config/env/env.dart';
import 'utility/constant/application_colours.dart';

class HomeRoute extends StatefulWidget {
  // static const routeName = '/';
  const HomeRoute({super.key});

  @override
  State<HomeRoute> createState() => _HomeRouteState();
}

class _HomeRouteState extends State<HomeRoute> {
  @override
  void initState() {
    // var currentRouteName = ModalRoute.of(context)?.settings.name;
    // // TODO: implement initState
    // print("FirstROute${MyApp.navigatorKey.currentState} $currentRouteName");
    // if (currentRouteName != null) {
    //   authPref.storeNavigateCheckId(
    //       navigateCheckKey: SharedPreferenceKeys.navigateCheck,
    //       navigateCheck: currentRouteName);
    // }
    init();
    super.initState();
  }

  Future<void> init() async {
    await loadAppColors();

    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> loadAppColors() async {
    final dio = Dio();

    final res = await dio.get(
      '$baseUrl/delivery_persons/App_colors',
    );
    print("color $res");
    if (res.data['err_code'] == 'valid') {
      final userColors = res.data['data']['user'];

      ApplicationColours.mainColor = hexToColor(userColors['main_color']);
      ApplicationColours.yellowColor =
          hexToColor(userColors['secondary_color']);
      print(userColors['main_color']);
      ApplicationColours.headingColor =
          hexToColor(userColors['secondary_color']);
    }
  }

  Color hexToColor(String hex) {
    hex = hex.replaceAll('#', '');
    return Color(int.parse('0xFF$hex'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: BlocBuilder<SplashControllerCubit, SplashControllerState>(
      builder: (context, splashState) {
        if (splashState.loadSplash) {
          return const LoadingScreen();
        } else if (splashState.showSplash) {
          return const SplashScreen();
        } else {
          return BlocConsumer<InternetCheckCubit, InternetCheckState>(
            listener: (context, internetState) {
              if (internetState.disconnected) {
                Navigator.popUntil(context, (route) => route.isFirst);
              }
            },
            builder: (context, state) {
              return BlocBuilder<InternetCheckCubit, InternetCheckState>(
                builder: (context, internetState) {
                  if (internetState.disconnected) {
                    return const NoInterNetScreen();
                  } else {
                    return BlocBuilder<AuthenticationBloc, AuthenticationState>(
                      builder: (context, authenticationState) {
                        if (authenticationState
                            is AuthenticationUnauthenticated) {
                          return const OnboardingScreen();
                        } else if (authenticationState is LogInS) {
                          return const LoginScreen();
                        } else if (authenticationState is SignUpS) {
                          return const SignUpScreen();
                        } else if (authenticationState
                            is AuthenticationAuthenticated) {
                          return const FetchCurrentLocationScreen();
                        } else {
                          return const LoadingScreen();
                        }
                      },
                    );
                  }
                },
              );
            },
          );
        }
      },
    ));
  }
}
