import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'dart:convert';

import 'package:willcartfood/utility/api_manager/config/base_api.dart';

class RatingScreenRespository extends FoodBaseApi {
  RatingScreenRespository();
  final authPref = AuthenticationTokenSharedPref();
  Future<String> RatingRepo(
      {required String refID,
      required String restaurant_feed_back,
      required String restaurant_rating,
      required String delivery_person_feedback,
      required String delivery_person_rating}) async {
    try {
      final updateMap = <String, dynamic>{
        'access_token': await authPref.getAccessToken(),
        "ref_id": refID,
        "restaurant_feed_back": restaurant_feed_back,
        "restaurant_rating": restaurant_rating,
        "delivery_person_feedback": delivery_person_feedback,
        "delivery_person_rating": delivery_person_rating
      };
      print(jsonEncode(updateMap));
      FormData data = FormData.fromMap(updateMap);
      final dio = dioClient();
      return await dio
          .post('/customer/Update_order_feedback', data: data)
          .then((response) {
        print(jsonEncode(response.data));
        if (response.data['err_code'] == "valid") {
          return response.data["message"];
          // return response.data['message'];
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        } else {
          throw ("Unable to update token");
        }
      } else {
        rethrow;
      }
    }
  }
}
