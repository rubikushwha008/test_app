import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/my_orders/models/all_order_model.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';
import 'package:willcartfood/utility/api_manager/helper/isolate_api_call_internet_checker.dart';

class OrdersDataRespository extends FoodBaseApi {
  OrdersDataRespository();

  final authPref = AuthenticationTokenSharedPref();

  // Future<AllOrdersResponseModel> featchAddressBookData(String type,
  //     {int page = 1}) async {
  //   try {
  //     final accesstoken = await authPref.getAccessToken();
  //     return await makeIsolateApiCallWithInternetCheck(
  //       (Map<String, dynamic> params) async {
  //         final accessToken = params['access_token']! as String;

  //         return loadMoreMyOrdersFeatch(accessToken, type, page: page);
  //       },
  //       {
  //         'access_token': accesstoken,
  //       },
  //     );
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<AllOrdersResponseModel> featchAddressBookData(String type,
      {int page = 1}) async {
    try {
      final accesstoken = await authPref.getAccessToken();
      final updateMap = <String, dynamic>{
        'type': type,
        'access_token': accesstoken,
        'page': page,
        'limit': 10,
      };
      FormData data = FormData.fromMap(updateMap);
      final dio = dioClient();
      return await dio
          .post('/customer/Service_orders', data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          var results = response.data['data'];
          print("ongoing $results");
          return AllOrdersResponseModel.fromJson(results);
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
