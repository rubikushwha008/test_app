import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/main_home_models/main_home_data_model.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';

import '../food_module/food_home/models/main_home_model.dart';

class MainHomeRepository extends FoodBaseApi {
  MainHomeRepository();
  final authPref = AuthenticationTokenSharedPref();

  // Future<MainHomeResponseModel> featchMainHome() async {
  //   try {
  //     final accesstoken = await authPref.getAccessToken();
  //     final latitude = await authPref.getLatitude();
  //     final longitude = await authPref.getLongitude();
  //     final address = await authPref.getAddress();

  //     return await makeIsolateApiCallWithInternetCheck(
  //       (Map<String, dynamic> params) async {
  //       final accessToken = params['access_token']! as String;
  //       final latitude = params['latitude']! as double;
  //         final longitude = params['longitude']! as double;

  //         return _searchGroupsIsolate(
  //            accessToken: accessToken,
  //            latitude: latitude,
  //           longitude: longitude,

  //         );
  //       },
  //       {'access_token': accesstoken,
  //       'latitude': latitude,
  //       'longitude': longitude,
  //       },
  //     );
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<MainHomeResponseModel> featchMainHome() async {
    try {
      final accessToken = await authPref.getAccessToken();
      final latitude = await authPref.getLatitude();
      final longitude = await authPref.getLongitude();
      FormData data = FormData.fromMap({
        'latitude': latitude,
        'longitude': longitude,
        'access_token': accessToken,
      });
      final dio = dioClient();
      return await dio.post("Home", data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          if (response.data['data'].isEmpty) {
            return MainHomeResponseModel(
                data: DataModel(banners: [], categories: []));
          } else {
            return MainHomeResponseModel.fromJson(response.data);
          }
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

  Future<MainHomeModel> fetchHomeData() async {
    try {
      final latitude = await authPref.getLatitude();
      final longitude = await authPref.getLongitude();
      FormData data = FormData.fromMap({
        'latitude': latitude,
        'longitude': longitude,
      });
      final dio = dioClient();
      return await dio
          .post('Home/welcome_page_data', data: data)
          .then((response) {
        print("Welcome Banner $response");
        if (response.data['err_code'] == "valid") {
          var results = response.data;
          return MainHomeModel.fromJson(results);
          // return response.data['message'];
        } else {
          return MainHomeModel(
              errCode: response.data['err_code'],
              messsage: response.data['message'],
              welcomePageCategories: [],
              banners: [],
              image: response.data['image'],
              errType: response.data['err_type'],
              title: response.data['title']);
          // throw (response.data);
        }
      });
    } catch (e) {
      print("Welcome Banner $e");
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      } else {
        rethrow;
      }
    }
  }
}
