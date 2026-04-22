import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/offers_for_you/models/load_more_offers_model.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';

class OffersForYouRepository extends FoodBaseApi {
  OffersForYouRepository();
  final authPref = AuthenticationTokenSharedPref();

  Future<OfferBannersDataNewResponseModel> featchOffersForYou(
      {int page = 1}) async {
    try {
      final accessToken = await authPref.getAccessToken();
      final latitude = await authPref.getLatitude();
      final longitude = await authPref.getLongitude();
      FormData data = FormData.fromMap({
        'latitude': latitude,
        'longitude': longitude,
        'access_token': accessToken,
        'page': page,
        'limit': 10,
      });

      final dio = dioClient();
      return await dio
          .post("customer/Food_offers", data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          var results = response.data['data'];
          return OfferBannersDataNewResponseModel.fromJson(results);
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
