import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/models/search_dish_response_model.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/models/search_resto_response_model.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';

class LoadMoreSearchRespository extends FoodBaseApi {
  LoadMoreSearchRespository();
  final authPref = AuthenticationTokenSharedPref();

  Future<RestoSearchResponseModel> loadMoreSearchByRestaurants(String searchKey,
      {int page = 1}) async {
    final latitude = await authPref.getLatitude();
    final longitude = await authPref.getLongitude();
    final accesstoken = await authPref.getAccessToken();
    try {
      final updateMap = <String, dynamic>{
        'access_token': accesstoken,
        'latitude': latitude,
        'longitude': longitude,
        "search_key": searchKey.trim(),
        'page': page,
        'limit': 10,
      };
      FormData data = FormData.fromMap(updateMap);
      print('items/by_tag ${data.fields}');
      final dio = dioClient();
      return await dio.post('items/by_tag', data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          var results = response.data['data'];
          print(results);
          return RestoSearchResponseModel.fromJson(results);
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

  Future<DishSearchResponseModel> loadMorefoodDishesSearchApi(String searchKey,
      {int page = 1}) async {
    final latitude = await authPref.getLatitude();
    final longitude = await authPref.getLongitude();
    try {
      final updateMap = <String, dynamic>{
        'latitude': latitude,
        "longitude": longitude,
        "search_key": searchKey.trim(),
        'page': page,
        'limit': 10,
      };

      FormData data = FormData.fromMap(updateMap);
      print(data.fields);
      final dio = dioClient();
      return await dio.post('Restaurant_names', data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          var results = response.data['data'];
          print(results);
          return DishSearchResponseModel.fromJson(results);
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
          throw ("Unable to Get the Food Dishes");
        }
      } else {
        rethrow;
      }
    }
  }
}
