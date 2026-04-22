import 'dart:io';

import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';
import 'package:willcartfood/utility/services/firebase_message_service.dart';

class FireBaseRepository extends FoodBaseApi {
  FireBaseRepository();
  final authPref = AuthenticationTokenSharedPref();

  Future<bool> updateFirebaseToken() async {
    try {
      final accesstoken = await authPref.getAccessToken();
      final firebaseToken =
          await FirebaseMessageService().generateFirebaseMessageToken();
      print("fcm $firebaseToken");
      FormData data = FormData.fromMap({
        'device_type': Platform.isAndroid ? 'android' : 'ios',
        'access_token': accesstoken,
        'push_notification_key': firebaseToken,
      });

      final dio = dioClient();
      return await dio
          .post("customer/Update_push_notification_token", data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          response.data['message'] == "Push notification device id updated";
          return response.data['message'] ==
              "Push notification device id updated";
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      }
      rethrow;
    }
  }
}
