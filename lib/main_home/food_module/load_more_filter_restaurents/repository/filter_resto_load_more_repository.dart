import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/load_more_filter_restaurents/models/filter_resto_response_data_model.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';

class FilterRestoLoadMoreRespository extends FoodBaseApi {
  FilterRestoLoadMoreRespository();
  final authPref = AuthenticationTokenSharedPref();

  Future<FilterRestoResponseDataModel> filterLoadMoreNearRestaurants(
      String? searchKey,
      String deliveryType,
      String cuisines,
      String foodType,
      String sort,
      {int page = 1}) async {
    try {
      final latitude = await authPref.getLatitude();
      final longitude = await authPref.getLongitude();
      final accesstoken = await authPref.getAccessToken();
      final updateMap = <String, dynamic>{
        'access_token': accesstoken,
        'latitude': latitude,
        'longitude': longitude,
        'mobile_filters': '',
        'delivery_type': deliveryType,
        'cuisines': cuisines,
        'food_type': foodType,
        'search_key': searchKey,
        'page': page,
        'limit': 10,
      };

      if (sort != "") {
        if (sort == "low_to_high" || sort == "high_to_low") {
          updateMap['mobile_filters'] = jsonEncode({"m_price": sort});
        } else if (sort == "delivery_time" || sort == "rating") {
          updateMap['mobile_filters'] = jsonEncode({"m_sort": sort});
          //data['m_sort'] = sort;
        }
      }
      if (deliveryType != "") {
        updateMap['delivery_type'] = deliveryType;
      }
      if (foodType != "") {
        updateMap['food_type'] = foodType;
      }

      //

      FormData data = FormData.fromMap(updateMap);
      print('HELLOOOOO *******');
      print(data.fields);
      final dio = dioClient();
      return await dio.post('items/by_tag', data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          var results = response.data['data'];
          print(results);
          return FilterRestoResponseDataModel.fromJson(results);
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
          throw ("Unable to get restaurants");
        }
      } else {
        rethrow;
      }
    }
  }
}
