import 'dart:math';

import 'package:willcartfood/utility/tools/shared_preference_manager.dart';

class AuthenticationTokenSharedPref extends SharedPreferenceManager {
  Future<bool> storeCreds({
    required SharedPreferenceKeys key,
    required String token,
  }) async {
    return await storeData(
      key: key,
      data: token,
    );
  }

  // Testing latlon part
  Future<bool> storeLatLonCreds({
    required SharedPreferenceKeys latitudeKey,
    required SharedPreferenceKeys longitudeKey,
    required SharedPreferenceKeys addressKey,
    required SharedPreferenceKeys addressTypeKey,
    required double latitude,
    required double longitude,
    required String address,
    required String addressType,
  }) async {
    try {
      // Store latitude
      await storeData(key: latitudeKey, data: latitude.toString());

      // Store longitude
      await storeData(key: longitudeKey, data: longitude.toString());

      // Store address
      await storeData(key: addressKey, data: address);

      await storeData(key: addressTypeKey, data: addressType);

      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> storeIsGuest({
    required SharedPreferenceKeys isGuestKey,
    required String isguest,
  }) async {
    try {
      // Store storeIsGuest
      await storeData(key: isGuestKey, data: isguest.toString());

      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteCreds() async {
    try {
      await deleteData(key: SharedPreferenceKeys.accessToken);
      await deleteData(key: SharedPreferenceKeys.sionId);
      await deleteData(key: SharedPreferenceKeys.customerName);
      await deleteData(key: SharedPreferenceKeys.serviceSionId);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> isOnboardingCompleted() async {
    return await getData(key: SharedPreferenceKeys.onBoarding)
        .then((value) => value == "true");
  }

  Future<bool> setOnboardingComplete() async {
    return await storeData(key: SharedPreferenceKeys.onBoarding, data: 'true');
  }

  Future<String> getAccessToken() async {
    return await getData(key: SharedPreferenceKeys.accessToken) ?? "";
  }

  Future<String> getIsGuest() async {
    return await getData(key: SharedPreferenceKeys.isguest) ?? "";
  }

  Future<String?> getAddress() async {
    // Retrieve the address from SharedPreferences using the unique key
    return await getData(key: SharedPreferenceKeys.address);
  }

  Future<String?> getAddressType() async {
    // Retrieve the address from SharedPreferences using the unique key
    return await getData(key: SharedPreferenceKeys.addressType);
  }

  Future<double?> getLatitude() async {
    // Retrieve the latitude from SharedPreferences using the unique key
    return await getData(key: SharedPreferenceKeys.latitude)
        .then((value) => double.tryParse(value ?? ""));
  }

  Future<double?> getLongitude() async {
    // Retrieve the longitude from SharedPreferences using the unique key
    return await getData(key: SharedPreferenceKeys.longitude)
        .then((value) => double.tryParse(value ?? ""));
  }

  Future<bool> hasToken() async {
    final userToken = await getAccessToken();
    final hasToken = userToken.isNotEmpty;
    return hasToken;
  }

  // Testing session part
  Future<bool> storeSessionId({
    required SharedPreferenceKeys sionIdKey,
    required String sionId,
  }) async {
    try {
      // Store address
      await storeData(key: sionIdKey, data: sionId);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<String?> getSessionId() async {
    // Retrieve the longitude from SharedPreferences using the unique key
    return await getData(key: SharedPreferenceKeys.sionId) ?? "";
  }

  // Testing customer name part
  Future<bool> storeCustomerName({
    required SharedPreferenceKeys customerNameKey,
    required String customerName,
  }) async {
    try {
      // Store address
      await storeData(key: customerNameKey, data: customerName);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<String?> getCustomerName() async {
    // Retrieve the longitude from SharedPreferences using the unique key
    return await getData(key: SharedPreferenceKeys.customerName) ?? "";
  }

  Future<bool> storeTempCartAddress({
    required SharedPreferenceKeys cartAddressKey,
    required String cartAddress,
  }) async {
    try {
      // Store address
      await storeData(key: cartAddressKey, data: cartAddress);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<String?> getTempCartAddress() async {
    // Retrieve the longitude from SharedPreferences using the unique key
    return await getData(key: SharedPreferenceKeys.cartAddress) ?? "";
  }

  // Testing service session part

  static String generateSessionIdKey({String prefix = 'TRM', int length = 7}) {
    const String chars =
        'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    Random rnd = Random();

    // Generate random string of the desired length
    String getRandomString(int length) =>
        String.fromCharCodes(Iterable.generate(
            length, (_) => chars.codeUnitAt(rnd.nextInt(chars.length))));

    // Ensure the total length accounts for the prefix
    return prefix + getRandomString(length);
  }

  generateServiceSessionId() async {
    String serviceSessionId = generateSessionIdKey();
    await storeServicesSessionId(
        serviceSionIdKey: SharedPreferenceKeys.serviceSionId,
        serviceSionId: serviceSessionId);
  }

  Future<bool> storeServicesSessionId({
    required SharedPreferenceKeys serviceSionIdKey,
    required String serviceSionId,
  }) async {
    try {
      // Store address
      await storeData(key: serviceSionIdKey, data: serviceSionId);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<String?> getServicesSessionId() async {
    // Retrieve the longitude from SharedPreferences using the unique key
    return await getData(key: SharedPreferenceKeys.serviceSionId) ?? "";
  }

  Future<bool> storeNavigateCheckId({
    required SharedPreferenceKeys navigateCheckKey,
    required String navigateCheck,
  }) async {
    try {
      // Store address
      await storeData(key: navigateCheckKey, data: navigateCheck);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<String?> getNavigateCheckId() async {
    // Retrieve the longitude from SharedPreferences using the unique key
    return await getData(key: SharedPreferenceKeys.navigateCheck) ?? "";
  }

  // Future<bool> storeRideId({
  //   required SharedPreferenceKeys rideIdKey,
  //   required String rideId,
  // }) async {
  //   try {
  //     // Store address
  //     await storeData(key: rideIdKey, data: rideId);
  //     return true;
  //   } catch (e) {
  //     return false;
  //   }
  // }

  // Future<String?> getRideId() async {
  //   // Retrieve the longitude from SharedPreferences using the unique key
  //   return await getData(key: SharedPreferenceKeys.rideId) ?? "";
  // }
}
