import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/get_cart/cart_hold_values.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/model/get_cart_test_model.dart';
import 'package:willcartfood/main_home/food_module/get_cart/model/tip_amount_model.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';

class GetCartTestRepository extends FoodBaseApi {
  final authPref = AuthenticationTokenSharedPref();
  Future<GetCartTestModel> getCartTestData(
      {String? tipAmount = '',
      String? customerAddressId = '',
      dynamic getcartloadingData,
      String? nDeliveryType = '',
      String? smile = '',
      bool addressChanged = false,
      String? cookingRequests = "",
      String? specialDelieryInstructions = "",
      String? nCouponCode = '',
      required String donation}) async {
    String? access = await authPref.getAccessToken();
    String? seSCartId = await authPref.getSessionId();
    String? appliedDeliveryType = CartTempHoldValues.appliedDeliveryType;
    String? appliedCoupon = CartTempHoldValues.appliedCoupon;
    String? appliedTipAmount = CartTempHoldValues.appliedTipAmount;
    String? appliedSmileAmount = CartTempHoldValues.appliedSmileAmount;
    String? appliedCustomerAddressId =
        CartTempHoldValues.appliedCustomerAddressId;
    String? cookingRequests = CartTempHoldValues.cookingRequests;
    String specialDelieryInstructions = '';

    print('address ${CartTempHoldValues.appliedCustomerAddressId}');
    for (var k = 0; k < CartTempHoldValues.deliveryInstructions.length; k++) {
      if (CartTempHoldValues.deliveryInstructions[k].status) {
        if (specialDelieryInstructions != '') {
          specialDelieryInstructions +=
              ', ${CartTempHoldValues.deliveryInstructions[k].instructionType}';
        } else {
          specialDelieryInstructions +=
              CartTempHoldValues.deliveryInstructions[k].instructionType;
        }
      }
    }
    print(specialDelieryInstructions);
    try {
      var code = nCouponCode == 'remove' ? "" : nCouponCode;
      final latitude = await authPref.getLatitude();
      final longitude = await authPref.getLongitude();

      final updateMap = <String, dynamic>{
        "access_token": access,
        "m_sess_cart_id": seSCartId,
        "delivery_type": appliedDeliveryType,
        "customers_addresses_id": appliedCustomerAddressId,
        "tip_amount": appliedTipAmount,
        "coupon_code": appliedCoupon,
        "smile_amount": '',
        "special_instructions": specialDelieryInstructions,
        "cooking_requests": cookingRequests,
        'donation': donation,
        "creation_source": 'android_app',
        'membership_plan_id': CartTempHoldValues.membershipPlanId,
      };

      if (addressChanged == false && customerAddressId == "") {
        updateMap["latitude"] = latitude;
        updateMap["longitude"] = longitude;
      }
      print(updateMap);

      FormData data = FormData.fromMap(updateMap);
      final dio = dioClient();
      return await dio.post('/cart', data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          var results = response.data;
          print("cart $results");
          return GetCartTestModel.fromJson(results);
        } else {
          throw (response.data['message']);
        }
      });
    } catch (ex) {
      if (ex is DioException) {
        if (ex.response?.statusCode == 500) {
          throw ("Server error");
        } else {
          throw ("Unable to get restaurants");
        }
      } else {
        rethrow;
      }
    }
  }

  // Future<AddressList> getAddressTestList() async {
  //   String? access = await authPref.getAccessToken();
  //   try {
  //     final updateMap = <String, dynamic>{
  //       'access_token': access,
  //     };
  //     print('token');
  //     FormData data = FormData.fromMap(updateMap);
  //     final dio = dioClient();
  //     return await dio.post('/customer/Addresses', data: data).then((response) {
  //       print(response);
  //       if (response.data['err_code'] == "valid") {
  //         dynamic responseData = response.data;
  //         Map<String, dynamic> dataMap = responseData;
  //         return AddressList.fromJson(dataMap);
  //       } else {
  //         throw (response.data['message']);
  //       }
  //     });
  //   } catch (e) {
  //     if (e is DioException) {
  //       if (e.response?.statusCode == 500) {
  //         throw ("Server error");
  //       } else {
  //         throw ("Unable to get restaurants");
  //       }
  //     } else {
  //       rethrow;
  //     }
  //   }
  // }

  Future<TipAmountModel> fetchTipTestList() async {
    String access = await authPref.getAccessToken();
    try {
      final updateMap = <String, dynamic>{
        "access_token": access,
      };

      FormData data = FormData.fromMap(updateMap);
      // print(data.fields);
      final dio = dioClient();
      return await dio.post('/tips_amount_list', data: data).then((response) {
        print(response);
        if (response.data['err_code'] == "valid") {
          dynamic responseData = response.data;
          Map<String, dynamic> dataMap = responseData;

          return TipAmountModel.fromJson(dataMap);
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

  Future<TipAmountModel> fetchDonationList() async {
    String access = await authPref.getAccessToken();
    try {
      final updateMap = <String, dynamic>{
        "access_token": access,
      };

      FormData data = FormData.fromMap(updateMap);
      // print(data.fields);
      final dio = dioClient();
      return await dio.post('/donation_list', data: data).then((response) {
        print(response);
        if (response.data['err_code'] == "valid") {
          dynamic responseData = response.data;
          Map<String, dynamic> dataMap = responseData;

          return TipAmountModel.fromJson(dataMap);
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
