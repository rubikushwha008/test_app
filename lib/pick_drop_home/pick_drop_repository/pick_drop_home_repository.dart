import 'package:dio/dio.dart';

import '../../authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import '../../utility/api_manager/config/base_api.dart';
import '../models/pick_drop_home_data_model.dart';
import '../pick_and_drop_enter_details/models/ongoing_rides_model.dart';

class PickAndDropHomeRepository extends FoodBaseApi {
  PickAndDropHomeRepository();
  final authPref = AuthenticationTokenSharedPref();

  Future<PickAndDropHomeResponseModel> featchPickDropHome() async {
    try {
      final accessToken = await authPref.getAccessToken();
      final latitude = await authPref.getLatitude();
      final longitude = await authPref.getLongitude();
      FormData data = FormData.fromMap({
        'latitude': latitude,
        'longitude': longitude,
        'access_token': accessToken,
      });
      final homeDAta = {
        'latitude': latitude,
        'longitude': longitude,
        'access_token': accessToken,
      };
      print(homeDAta);
      final dio = dioClient();
      return await dio.post("pickanddrop/home", data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data['data']);
          print("homedata0");
          if (response.data['data'].isEmpty) {
            return PickAndDropHomeResponseModel(
                data: PickDropDataModel(banners: [], categories: []));
          } else {
            return PickAndDropHomeResponseModel.fromJson(response.data);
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

  Future<List<OngoingRideDetailsModel>> featchPickDropOngoingOrders(
      String type) async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accessToken,
        'type': type,
      });
      final dio = dioClient();
      return await dio
          .post("cab/ride/ongoing_rides", data: data)
          .then((response) {
        print(response.data);
        if (response.data['err_code'] == "valid") {
          print(response.data);
          return OngoingRideDetailsResponseModel.fromMap(response.data)
              .ongoingRideDetailsModel;
        } else {
          return OngoingRideDetailsResponseModel.emptyList()
              .ongoingRideDetailsModel;
        }
      });
    } catch (e) {
      print(e);
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      }
      rethrow;
    }
  }
}
