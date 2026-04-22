import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';

import '../models/ride_book_home_data_model.dart';

class RideBookingHomeRepository extends FoodBaseApi {
  RideBookingHomeRepository();
  final authPref = AuthenticationTokenSharedPref();

  Future<RideBookHomeResponseModel> featchRideBookHome() async {
    try {
      final accessToken = await authPref.getAccessToken();
      final latitude = await authPref.getLatitude();
      final longitude = await authPref.getLongitude();
      FormData data = FormData.fromMap({
        'latitude': latitude,
        'longitude': longitude,
        'access_token': accessToken,
      });
      print(data);
      final dio = dioClient();
      return await dio.post("cab/home", data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          if (response.data['data'].isEmpty) {
            return RideBookHomeResponseModel(
                data: RideDataModel(banners: [], categories: []));
          } else {
            return RideBookHomeResponseModel.fromJson(response.data);
          }
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        }
      }
      rethrow;
    }
  }
}
