import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum SharedPreferenceKeys {
  accessToken("access_token"),
  latitude("latitude"),
  longitude("longitude"),
  customerName("customerName"),
  sionId("sionId"),
  address("address"),
  addressType("addressType"),
  isguest("isguest"),
  cartAddress("cartAddress"),
  splash("splash"),
  onBoarding("onboarding"),
  rideId("rideId"),
  serviceSionId('serviceSionId'),
  introduction("introduction"),
  navigateCheck('navigateCheck'),
  ifInitial('ifInitial'),
  pickAndDropType('pickAndDropType');

  //groupScreenCoach("group_screen_coach"),
  //pageScreenCoach("page_screen_coach"),
  //addLocationCoach("add_location_coach"),
  //theme("theme");
  //chooseLanguage("choose_language"),
  //serId("user_id"),

  final String value;
  const SharedPreferenceKeys(this.value);
}

abstract class SharedPreferenceManager {
  Future<bool> storeData(
      {required SharedPreferenceKeys key, required String data}) async {
    try {
      final sharedPref = await SharedPreferences.getInstance();
      return await sharedPref.setString(key.value, data);
    } catch (e) {
      return false;
    }
  }

  Future<String?> getData({required SharedPreferenceKeys key}) async {
    final sharedPref = await SharedPreferences.getInstance();
    return sharedPref.getString(key.value);
  }

  Future<bool> deleteData({required SharedPreferenceKeys key}) async {
    try {
      final sharedPref = await SharedPreferences.getInstance();
      return await sharedPref.remove(key.value);
    } catch (e) {
      return false;
    }
  }

  Future<bool> clear() async {
    try {
      final sharedPref = await SharedPreferences.getInstance();
      return await sharedPref.clear();
    } catch (e) {
      return false;
    }
  }
}
