import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:willcartfood/pick_drop_home/pick_and_drop_enter_details/models/near_by_riders_model.dart';
import 'package:willcartfood/utility/tools/shared_preference_manager.dart';

import '../../../authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import '../../../ride_module/ride_map/model/near_by_riders_model.dart';
import '../../../ride_module/ride_map/model/ride_coupon_model.dart';
import '../../../utility/api_manager/config/base_api.dart';
import '../../../widgets/theme_toaste.dart';
import '../models/apply_coupon_response_model.dart';
import '../models/check_rides_model.dart';
import '../models/goods_types_model.dart';
import '../models/keep_things_in_mind_model.dart';
import '../models/sever_send_data_model.dart';

class EnterPickDropDetailsRepository extends FoodBaseApi {
  EnterPickDropDetailsRepository();

  final authPref = AuthenticationTokenSharedPref();

  Future<PickUpNearByRidersResponseModel> featchNreaByRiders(
      String sourceLatitude,
      String sourceLongitude,
      String personName,
      String personNumber,
      String fromLocation,
      String destinationLatitude,
      String destinationLongitude,
      String destinationLatlngAr,
      String goodsType) async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'source_latitude': sourceLatitude,
        'source_longitude': sourceLongitude,
        'person_name': personName,
        'person_number': personNumber,
        'source_address': fromLocation,
        'destination_latitude': destinationLatitude,
        'destination_longitude': destinationLongitude,
        'destination_latlng_ar': destinationLatlngAr,
        'goods_type': goodsType,
        'type':
            await authPref.getData(key: SharedPreferenceKeys.pickAndDropType)
      });
      final dio = dioClient();
      print('************FormData**********');
      print(formData.fields);
      final map = {
        'access_token': accessToken,
        'source_latitude': sourceLatitude,
        'source_longitude': sourceLongitude,
        'person_name': personName,
        'person_number': personNumber,
        'source_address': fromLocation,
        'destination_latitude': destinationLatitude,
        'destination_longitude': destinationLongitude,
        'destination_latlng_ar': destinationLatlngAr,
        'goods_type': goodsType,
        'type':
            await authPref.getData(key: SharedPreferenceKeys.pickAndDropType)
      };
      print(map);

      return await dio
          .post("pickanddrop/vehicles", data: formData)
          .then((response) {
        print('***********INNNNNNN***********');
        print(response.data['data']);

        return PickUpNearByRidersResponseModel.fromJson(response.data);
      });
    } catch (e) {
      print('444444444');

      print(e);

      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      }
      rethrow;
    }
  }

  Future<List<RideCouponModel>> featchCoupons() async {
    print('2222222222222');
    try {
      final accessToken = await authPref.getAccessToken();
      FormData formData = FormData.fromMap({'access_token': accessToken});
      final dio = dioClient();
      print('**********************');
      print(formData.fields);
      print('**********************');

      return await dio
          .post("pickanddrop/coupons", data: formData)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          final couponsData = response.data['data'];
          List<RideCouponModel> coupons = couponsData
              .map<RideCouponModel>((model) => RideCouponModel.fromJson(model))
              .toList();
          print(couponsData);
          return coupons;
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

  Future<CouponResponseModel> applyCoupon(
    String couponCode,
    String subTotal,
    String creationSource,
  ) async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'coupon_code': couponCode,
        'sub_total': subTotal.replaceAll(',', ''),
        'creation_source':
            creationSource == 'android_app' ? 'android_app' : 'ios_app',
      });
      final dio = dioClient();
      print('**********************');
      print(formData.fields);
      print('**********************');

      return await dio
          .post("pickanddrop/validate_coupon_code", data: formData)
          .then((response) {
        print(response.data);

        if (response.data['err_code'] == "valid") {
          return CouponResponseModel.fromJson(response.data);
        } else if (response.data['err_code'] == 'invalid') {
          // If the coupon code is invalid, throw an error with the message
          throw Exception(response.data['message']);
        } else {
          // If the error code is not recognized, throw a generic error
          throw Exception('Unknown error occurred');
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

  Future<GoodsDataResponseModel> featchGoodsData() async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,
      });

      final dio = dioClient();
      return await dio
          .post('pickanddrop/goods_type', data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);
          final result = response.data;
          return GoodsDataResponseModel.fromJson(result);
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Unable to get address");
        }
      } else {
        rethrow;
      }
    }
  }

  Future<ThingsToKeepInMindResponseModel> featchKeepThingsData() async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,
      });
      final dio = dioClient();
      return await dio
          .post('pickanddrop/things_to_keep_in_mind', data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);
          final result = response.data;
          return ThingsToKeepInMindResponseModel.fromJson(result);
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Unable to get address");
        }
      } else {
        rethrow;
      }
    }
  }

  Future confirmRide(
      final ConfirmRideServerRequestData confirmRideServerRequestData) async {
    try {
      final accessToken = await authPref.getAccessToken();

      // Convert ConfirmRideServerRequestData to a map
      final Map<String, dynamic> requestData =
          confirmRideServerRequestData.toMap();

      // Add accessToken to requestData
      requestData['access_token'] = accessToken;

      // Create FormData from requestData
      FormData formData = FormData.fromMap(requestData);
      final dio = dioClient();
      print('**********HELOOOOOOOOOOO***********');
      print(requestData);
      print(confirmRideServerRequestData.pickupDate);
      print(confirmRideServerRequestData.pickupTime);
      print(confirmRideServerRequestData.couponCode);

      print(confirmRideServerRequestData.couponCodeDiscount);
      print(confirmRideServerRequestData.couponCodeId);
      print(confirmRideServerRequestData.distance);

      print(accessToken);
      print(formData.fields);
      //0503202434599791394508817456
      //0503202434599791394
      print('**********HELOOOOOOOOOOO************');
      return await dio
          .post("pickanddrop/confirm_ride", data: formData)
          .then((response) {
        print(response.data);
        if (response.data['err_code'] == "valid") {
          return response.data;
        } else {
          ThemeToast.errorToast(response.data['message']);
          throw (response.data['message']);
        }
      });
    } catch (e) {
      print("erorrrr");
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      }
      rethrow;
    }
  }

  Future<CheckRideStatueResponse> checkconfirmRide(String type) async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData formData = FormData.fromMap({
        'access_token': accesstoken,
        'type': type,
      });
      final dio = dioClient();

      print(formData.fields);

      return await dio
          .post("cab/ride/ride_status", data: formData)
          .then((response) {
        print(response);
        if (response.data['err_code'] == "valid") {
          return CheckRideStatueResponse.fromJson(response.data);
        } else {
          return CheckRideStatueResponse(errCode: 'invalid', message: '');
        }
      });
    } catch (e) {
      return CheckRideStatueResponse(errCode: 'invalid', message: '');
    }
  }

  Future<bool> pickMoneyStatus(refId, type) async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,
        'ride_id': refId,
      });
      print('WALLETTTTT ADDDD');
      print(data.fields);

      final dio = dioClient();
      return await dio
          .post(
              type == 'success'
                  ? "pickanddrop/confirm_ride/payment_success"
                  : "pickanddrop/confirm_ride/payment_failed",
              data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          print('*****');
          print(response.data);
          if (type != 'success') {
            ThemeToast.errorToast(response.data['message']);
          }

          return type == 'success' ? true : false;
        } else {
          return false;
        }
      });
    } catch (e) {
      print('Helloooooooooo Hellooooooo');
      print(e);
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        }
      }
      rethrow;
    }
  }
}
