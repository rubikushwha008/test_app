import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../utility/api_manager/config/env/env.dart';
import '../utility/constant/application_colours.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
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
        backgroundColor: ApplicationColours.mainColor,
        body: Center(
          child: Image.asset(
            'assets/images/trans_logo.png',
            fit: BoxFit.contain,
          ),
        ));
  }
}
