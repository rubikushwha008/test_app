import 'package:willcartfood/utility/tools/shared_preference_manager.dart';

class SplashSharedPref extends SharedPreferenceManager {
  Future<bool> deleteSplashData() async {
    try {
      await deleteData(key: SharedPreferenceKeys.splash);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> isRegularOpen() async {
    return await getData(key: SharedPreferenceKeys.splash)
        .then((value) => value == "true");
  }

  Future<bool> setFreshOpenCompleted() async {
    return await storeData(key: SharedPreferenceKeys.splash, data: 'true');
  }
}
