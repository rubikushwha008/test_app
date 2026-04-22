import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/food_home/models/suggested_food_store_model.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';

class CartCountRespository extends FoodBaseApi {
  CartCountRespository();
  final authPref = AuthenticationTokenSharedPref();

  Future<dynamic> getCartCountDetails() async {
    try {
      String? mSesCartId = await authPref.getSessionId();
      final updateMap = <String, dynamic>{
        "m_sess_cart_id": mSesCartId?.toString()
      };
      FormData data = FormData.fromMap(updateMap);
      print(data);
      final dio = dioClient();
      return await dio
          .post('/cart/get_cart_details', data: data)
          .then((response) {
        print(jsonEncode(response.data));
        if (response.data['err_code'] == "valid") {
          return response.data;
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        } else {
          throw ("Unable to get suggested food stores");
        }
      } else {
        rethrow;
      }
    }
  }

  Future<SuggestedFoodStoresModel> getSuggestedFoodStores() async {
    try {
      final latitude = await authPref.getLatitude();
      final longitude = await authPref.getLongitude();
      final updateMap = <String, dynamic>{
        'latitude': latitude,
        'longitude': longitude,
        "main_home_page_display": "1",
      };
      FormData data = FormData.fromMap(updateMap);
      final dio = dioClient();
      return await dio.post('/Restaurants/mobile', data: data).then((response) {
        print(jsonEncode(response.data));
        if (response.data['err_code'] == "valid") {
          var results = response.data['data']['results'];
          return SuggestedFoodStoresModel(
              results: List<dynamic>.from(results)
                  .map((e) => Result.fromJson(e))
                  .toList(),
              totalPages: response.data['data']['total_pages'],
              totalResultsFound: response.data['data']['total_results_found']);
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        } else {
          throw ("Unable to get suggested food stores");
        }
      } else {
        rethrow;
      }
    }
  }
}
