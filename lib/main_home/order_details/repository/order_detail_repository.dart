import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/order_details/model/order_detail_model.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';
import 'package:willcartfood/utility/api_manager/helper/isolate_api_call_internet_checker.dart';

class OrderDetailRepository extends FoodBaseApi {
  final authPref = AuthenticationTokenSharedPref();

  // Future<OrderDetailsModel> featchMyOrdersDetails(String refId) async {
  //   try {
  //     final accesstoken = await authPref.getAccessToken();
  //     return await makeIsolateApiCallWithInternetCheck(
  //       (Map<String, dynamic> params) async {
  //         final accessToken = params['access_token']! as String;

  //         return myOrdersDetails(accessToken, refId);
  //       },
  //       {
  //         'access_token': accesstoken,
  //       },
  //     );
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<OrderDetailsModel> featchMyOrdersDetails(
      String accessToken, String refId) async {
    try {
      final accesstoken = await authPref.getAccessToken();
      final updateMap = <String, dynamic>{
        'ref_id': refId,
        'access_token': accesstoken
      };
      FormData data = FormData.fromMap(updateMap);
      final dio = dioClient();
      return await dio
          .post('/customer/Service_order_view', data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          var results = response.data['data'];
          return OrderDetailsModel.fromJson(results);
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
