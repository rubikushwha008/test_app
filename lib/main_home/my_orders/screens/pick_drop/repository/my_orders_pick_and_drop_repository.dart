import 'package:dio/dio.dart';

import '../../../../../authentication/auth_shared_preference/authentication_token_shared_pref.dart';

import '../../../../../utility/api_manager/config/base_api.dart';
import '../../../../food_module/food_home/models/page_nation_model.dart';
import '../models/load_more_rides_list_model.dart';
import '../models/ride_details_model.dart';

class PickAndDropMyOrdersRepository extends FoodBaseApi {
  PickAndDropMyOrdersRepository();

  final authPref = AuthenticationTokenSharedPref();

  Future<LoadMoreRidesResponseModel> featchPickDropOrders(
      {int page = 1, String? type}) async {
    try {
      final accessToken = await authPref.getAccessToken();

      FormData data = FormData.fromMap({
        'access_token': accessToken,
        'page_no': page,
        'type': type,
      });
      final dio = dioClient();
      print(data.fields);
      return await dio.post("cab/ride/myrides", data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);

          return LoadMoreRidesResponseModel.fromJson(response.data['data']);
        } else if (response.data['err_code'] == "invalid") {}
        {
          return LoadMoreRidesResponseModel(
              results: [],
              paginationTestModel:
                  PaginationTestModel(currentPage: 0, lastPage: 0));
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

  Future<RideDetailsResponseModel?> featchPickDropRideDetails({
    required String rideId,
    required String type,
    String? status,
  }) async {
    try {
      final accessToken = await authPref.getAccessToken();

      FormData data = FormData.fromMap({
        'access_token': accessToken,
        'ride_id': rideId,
        'type': type,
        'status': status,
      });
      print(data.fields);
      final dio = dioClient();
      return await dio
          .post("cab/ride/ridedetails", data: data)
          .then((response) {
        print(response.data);

        print("rideDetailsResponseModel23");
        print(response.data);

        return RideDetailsResponseModel.fromJson(response.data);
      });
    } catch (e) {
      print('Error in fetching pick drop details $e');
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      }
      rethrow;
    }
  }

  Future<dynamic> sendChatNoti({
    required String rideId,
    required String message,
    required String type,
  }) async {
    try {
      final accessToken = await authPref.getAccessToken();

      FormData data = FormData.fromMap({
        'access_token': accessToken,
        'ride_id': rideId,
        'message': message,
        'type': type != 'cab' ? "pickupanddrop" : type
      });
      print("Send noti ${data.fields}");
      final dio = dioClient();
      return await dio
          .post("cab/ride/send_message", data: data)
          .then((response) {
        print("Send noti ${response.data}");
        if (response.data['err_code'] == "valid") {
          return response.data;
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      print('Error in fetching pick drop details $e');
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      }
      rethrow;
    }
  }
}
