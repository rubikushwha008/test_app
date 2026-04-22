import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';

class PlusMembershipRepository extends FoodBaseApi {
  PlusMembershipRepository();
  final authPref = AuthenticationTokenSharedPref();
  Future<dynamic> loadMembershipDetails() async {
    try {
      final updateMap = <String, dynamic>{
        'access_token': await authPref.getAccessToken(),
      };
      FormData data = FormData.fromMap(updateMap);
      final dio = dioClient();
      return await dio
          .post('/customer/Plusone_benefits', data: data)
          .then((response) {
        print(jsonEncode(response.data));
        if (response.data['err_code'] == "valid") {
          print(response.data['title']);
          return response.data;
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        } else {
          throw ("Unable to get membership Details");
        }
      } else {
        rethrow;
      }
    }
  }

  Future<dynamic> createMembershipOrder(String planAmount) async {
    try {
      final updateMap = <String, dynamic>{
        'access_token': await authPref.getAccessToken(),
        'plan_amount': planAmount
      };
      FormData data = FormData.fromMap(updateMap);
      final dio = dioClient();
      return await dio
          .post('/customer/Plusone_benefits/create_order', data: data)
          .then((response) {
        print(jsonEncode(response.data));
        if (response.data['err_code'] == "valid") {
          print('hello');
          return response.data;
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        } else {
          throw ("Unable to create membership");
        }
      } else {
        rethrow;
      }
    }
  }

  Future<dynamic> confirmMemberShipOrder(
      String razorpayOrderId, String paymentRefId) async {
    try {
      final updateMap = <String, dynamic>{
        'access_token': await authPref.getAccessToken(),
        'razorpay_order_id': razorpayOrderId.toString(),
        'ref_id': paymentRefId.toString()
      };
      FormData data = FormData.fromMap(updateMap);
      final dio = dioClient();
      return await dio
          .post('/customer/Plusone_benefits/purchase_status_update', data: data)
          .then((response) {
        print(jsonEncode(response.data));
        if (response.data['err_code'] == "valid") {
          return response.data;
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        } else {
          throw ("Unable to create membership");
        }
      } else {
        rethrow;
      }
    }
  }
}
