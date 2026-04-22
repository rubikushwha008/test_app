import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/Load_more_restaurants/models/resto_response_model.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';

class TestRestoRespository extends FoodBaseApi {
  TestRestoRespository();
  final authPref = AuthenticationTokenSharedPref();

  Future<RestResponseModel> loadMoreNearByRestaurants({int page = 1}) async {
    try {
      final latitude = await authPref.getLatitude();
      final longitude = await authPref.getLongitude();
      final accesstoken = await authPref.getAccessToken();
      final updateMap = <String, dynamic>{
        'access_token': accesstoken,
        'latitude': latitude,
        'longitude': longitude,
        'page': page,
        'limit': 10,
      };

      FormData data = FormData.fromMap(updateMap);
      print(data.fields);
      final dio = dioClient();
      return await dio.post('/Restaurants/mobile', data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          var results = response.data['data'];
          print(results);
          return RestResponseModel.fromJson(results);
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
