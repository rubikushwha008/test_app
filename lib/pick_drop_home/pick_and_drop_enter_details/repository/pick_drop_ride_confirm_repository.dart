import 'package:dio/dio.dart';

import '../../../../../widgets/theme_toaste.dart';
import '../../../authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import '../../../ride_module/ride_confirm/model/follow_rule_model.dart';
import '../../../ride_module/ride_confirm/model/new_fare_model.dart';
import '../../../ride_module/ride_confirm/model/ride_tip_list_model.dart';
import '../../../utility/api_manager/config/base_api.dart';
import '../models/delivery_boy_lat_log_model.dart';
import '../models/pick_up_confirm_ride_details_data_model.dart';

class PickDropRideConfirmRepository extends FoodBaseApi {
  PickDropRideConfirmRepository();

  final authPref = AuthenticationTokenSharedPref();

  Future<String> cancelPickAndRide(rideId, note) async {
    try {
      final accessToken = await authPref.getAccessToken();
      // final rideId = await authPref.getRideId();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'cancellation_note': note,
        'ride_id': rideId,
      });
      final dio = dioClient();
      print('**********formData************');
      print(formData.fields);
      print('**********formData************');

      return await dio
          .post("pickanddrop/ride/cancel_ride", data: formData)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);

          return response.data["message"];
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      print(e);
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        }
      }
      rethrow;
    }
  }

  Future<PickUPRideConfirmDataModel> fetchpickAndDropConfirmTripDetails(
      String rideId) async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'ride_id': rideId,
      });
      print("formdataformdate ${formData}");
      final dio = dioClient();
      print('**********************');
      print(formData.fields);
      print('**********************');

      return await dio
          .post("pickanddrop/ride", data: formData)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);
          return PickUPRideConfirmDataModel.fromJson(response.data['data']);
        } else if (response.data['err_code'] == "invalid") {
          return (response.data['message']);
        } else {
          return (response.data['message']);
        }
      });
    } catch (e) {
      print('FAILLLLLLLLLL');
      print(e);
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          return fetchpickAndDropConfirmTripDetails(rideId);
        } else if (e.response?.statusCode == 508) {
          return fetchpickAndDropConfirmTripDetails(rideId);
        }
      }
      rethrow;
    }
  }

  Future<DeliveryBoyLocationData> fetchDeliveryBoyLatLon(String rideId) async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'ride_id': rideId,
        'type': 'pick_and_drop'
      });
      final dio = dioClient();
      print('**********************');
      print(formData.fields);
      print('**********************');
      return await dio
          .post("cab/ride/delivery_latlngs", data: formData)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);
          return DeliveryBoyLocationData.fromJson(response.data['data']);
        } else if (response.data['err_code'] == "invalid") {
          throw (response.data['message']);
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

//   {{url}}/cab/ride/delivery_latlngs
// access_token
// ride_id
// type

  Future<PickUPRideConfirmDataModel> fetchDeliveryBoylatLon(
      String rideId) async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'ride_id': rideId,
      });
      final dio = dioClient();
      print("pickanddrop/ride");
      print('**********************');
      print(formData.fields);
      print('**********************');

      return await dio
          .post("pickanddrop/ride", data: formData)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);
          return PickUPRideConfirmDataModel.fromJson(response.data['data']);
        } else if (response.data['err_code'] == "invalid") {
          throw (response.data['message']);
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

  Future<String> updateTipRules(rideId, tip, followedRules) async {
    try {
      final accessToken = await authPref.getAccessToken();
      // final rideId = await authPref.getRideId();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'ride_id': rideId,
        'tip': tip,
        'followed_rules': followedRules
      });
      print('**********TIPPPP ${formData.fields}************');

      final dio = dioClient();

      return await dio
          .post("pickanddrop/ride/update_tip_followed_rules", data: formData)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);

          return response.data["message"];
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      print(e);
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        }
      }
      rethrow;
    }
  }

  Future<FollowRulesModel> getFollowRulesList(String type) async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'type': type,
      });
      final dio = dioClient();
      print('**********RULes************');
      print(formData.fields);
      print('**********RULes************');
      print('22222222222222222');

      return await dio
          .post("cab/ride/followed_rules", data: formData)
          .then((response) {
        print('**********RULesresponse************$response');

        if (response.data['err_code'] == "valid") {
          print('**********RULesresponse************');
          print(response.data);
          print('**********RULesresponse************');
          return FollowRulesModel.fromJson(response.data);
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      print('ERRORRR RULES$e');
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        }
      }
      rethrow;
    }
  }

  Future<GetTipListModel> getTipList(String type) async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'type': type,
      });
      final dio = dioClient();
      print('**********************');
      print(formData.fields);
      print('**********************');

      return await dio
          .post("cab/ride/tip_amount", data: formData)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);
          return GetTipListModel.fromJson(response.data);
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      print(e);
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        }
      }
      rethrow;
    }
  }

  Future<NewFareModel> changeFinalDropLocation(
    rideId,
    sourceLatitude,
    sourceLongitude,
    sourceAddress,
    destinationLatitude,
    destinationLongitude,
  ) async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'source_latitude': sourceLatitude,
        'source_longitude': sourceLongitude,
        'source_address': sourceAddress,
        'destination_latitude': destinationLatitude,
        'destination_longitude': destinationLongitude,
        'ride_id': rideId,
      });
      final dio = dioClient();
      return await dio
          .post("pickanddrop/confirm_ride/change_location", data: formData)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          return NewFareModel.fromJson(response.data);
        } else {
          return NewFareModel.fromJson(response.data);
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

  Future<String> confirmFinalDropLocation(
      rideId,
      sourceLatitude,
      sourceLongitude,
      sourceAddress,
      destinationLatitude,
      destinationLongitude,
      newFareCharge,
      newOtherTax,
      newGrandTotal,
      destinationAddress,
      personName,
      personNumber) async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'source_latitude': sourceLatitude,
        'source_longitude': sourceLongitude,
        'source_address': sourceAddress,
        'destination_latitude': destinationLatitude,
        'destination_longitude': destinationLongitude,
        'new_destination_address': destinationAddress,
        'new_fare_charge': newFareCharge,
        'new_other_tax': newOtherTax,
        'new_grand_total': newGrandTotal,
        'ride_id': rideId,
        'person_name': personName,
        'person_number': personNumber,
      });
      final dio = dioClient();
      print('**********************Fieldsss');
      print(formData.fields);

      return await dio
          .post(
              "pickanddrop/confirm_ride/update_new_address_with_existing_ride",
              data: formData)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);

          return (response.data['message']);
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      print('CATCH ERRORRRRR');
      print(e);
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        }
      }
      rethrow;
    }
  }

  Future<String> changePickPaymentMethod(
      {rideId,
      paymentMode,
      isWalletPartPaymentUsed,
      isWalletChecked,
      walletPartPayment,
      grandTotal,
      couponAmount}) async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'payment_mode': paymentMode,
        'is_wallet_part_payment_used': isWalletPartPaymentUsed,
        'is_wallet_checked': isWalletChecked,
        'wallet_part_payment': walletPartPayment,
        'ride_id': rideId,
        'grand_total': grandTotal,
        'coupon_amount': couponAmount
      });
      final dio = dioClient();
      print('**********************');
      print(formData.fields);

      return await dio
          .post("pickanddrop/confirm_ride/change_payment_method",
              data: formData)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);
          return (response.data['err_code']);
        } else {
          ThemeToast.errorToast(response.data['message']);
          throw (response.data['err_code']);
        }
      });
    } catch (e) {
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
