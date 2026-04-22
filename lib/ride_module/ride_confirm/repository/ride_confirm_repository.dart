import 'package:dio/dio.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

import '../../../../authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import '../model/follow_rule_model.dart';
import '../model/new_fare_model.dart';
import '../model/ride_confirm_model.dart';
import '../model/ride_tip_list_model.dart';

class RideConfirmRepository extends FoodBaseApi {
  final authPref = AuthenticationTokenSharedPref();

  Future<RideConfirmModel> fetchConfirmTripDetails(String rideId) async {
    try {
      final accessToken = await authPref.getAccessToken();
      // final rideId = await authPref.getRideId();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'ride_id': rideId.toString(),
        // 'type': "cab"
      });
      final dio = dioClient();
      print('**********************');
      print(formData.fields);
      print("cabcabcab");
      print('**********************');
      return await dio.post("cab/ride", data: formData).then((response) {
        print("dddds ${response.data['err_code']}");

        if (response.data['err_code'] == "valid") {
          print(response.data);
          return RideConfirmModel.fromJson(response.data['data']);
        } else {
          return RideConfirmModel(
            id: '',
            bokingId: '',
            type: '',
            pin: '',
            vehicleDetails: '',
            deliveryPersonName: '',
            fromLocation: '',
            sourceLatitude: '0',
            sourceLongitude: '0',
            destinationLocations: [],
            grandTotal: '',
            profilePhoto: '',
            vehicleImage: '',
            isPinValidated: '',
            status: 'Cancelled',
            tipAmount: '',
            averageRating: '',
            scheduleType: '',
            pickupDate: '',
            pickupTime: '',
            vehicleName: '',
            mobileNumber: '',
            sosNumber: '',
            deliveryLatitude: '0',
            deliveryLongitude: '0',
            couponCode: '',
            couponCodeDiscount: '',
            fareCharges: '',
            otherTax: '',
            walletPartPayment: '',
            isWalletChecked: '',
            isWalletPartPaymentUsed: '',
            paymentMode: '',
            emergencyNumber: '',
            newLocationModel: NewLocationModel(
                newFareCharge: '',
                newOtherTax: '',
                newGrandTotal: '',
                newSourceLatitude: '0',
                newSourceLongitude: '0',
                newSourceAddress: '',
                newDestinationLat: '0',
                newDestinationLong: '0',
                newDestinationAddress: '',
                isChanged: false),
            userWalletAmount: '',
            trackingLink: '',
            userId: '',
            driverId: '',
            userName: '',
            userProfilePic: '',
            waitingCharges: '',
            reachedTime: '',
            cancellationAmount: '',
            nightCharges: '0',
          );
        }
      });
    } catch (e) {
      print(e);
      if (e is DioException) {
        if (e.response?.statusCode == 500 || e.response?.statusCode == 508) {
          return fetchConfirmTripDetails(rideId);
        } else {
          throw Exception("Failed to fetch trip details: ${e.message}");
        }
      }

      rethrow;
    }
  }

  Future<dynamic> cancelRide(rideId, note, cancellationAmount) async {
    try {
      final accessToken = await authPref.getAccessToken();
      // final rideId = await authPref.getRideId();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'cancellation_note': note,
        'ride_id': rideId,
        'cancellation_amount': cancellationAmount
      });
      final dio = dioClient();
      print('**********************');
      print(formData.fields);
      print('**********************');

      return await dio
          .post("cab/ride/cancel_ride", data: formData)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);

          return response.data;
        } else {
          return (response.data);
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

  Future<FollowRulesModel> getFollowRulesList(String type) async {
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
          .post("cab/ride/followed_rules", data: formData)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);
          return FollowRulesModel.fromJson(response.data);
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

  Future<String> submitRiderRating(rideId, rating, review, type) async {
    try {
      final accessToken = await authPref.getAccessToken();
      // final rideId = await authPref.getRideId();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'review': review,
        'boking_id': rideId,
        'rating': rating,
        'type': type,
      });
      final dio = dioClient();
      print('rating params');
      print(formData.fields);
      print('**********************');

      return await dio.post("cab/ride/rating", data: formData).then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);

          return response.data["message"];
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      print(e.toString());
      print("error a");
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        }
      }

      rethrow;
    }
  }

  Future<String> updateTipRules(rideId, tip, followedRules, tipType) async {
    try {
      final accessToken = await authPref.getAccessToken();
      // final rideId = await authPref.getRideId();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'ride_id': rideId,
        'tip': tip,
        'followed_rules': followedRules,
        'tip_type': tipType
      });
      final dio = dioClient();
      print('**********************');
      print(formData.fields);
      print('**********************');

      return await dio
          .post("cab/ride/update_tip_followed_rules", data: formData)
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

  Future<NewFareModel> changeFinalLocation(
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
      print(' Chnage location**********************');
      print(formData.fields);

      return await dio
          .post("cab/confirm_ride/change_location", data: formData)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);

          return NewFareModel.fromJson(response.data);
        } else {
          return NewFareModel.fromJson(response.data);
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

  Future<String> confirmFinalLocation(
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
      distance) async {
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
        'distance': distance,
      });
      final dio = dioClient();
      print('**********************');
      print(formData.fields);

      return await dio
          .post("cab/confirm_ride/update_new_address_with_existing_ride",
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
      print(e);
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        }
      }
      rethrow;
    }
  }

  Future<String> changePaymentMethod({
    rideId,
    paymentMode,
    // isWalletPartPaymentUsed,
    // isWalletChecked,
    // walletPartPayment,
    // grandTotal,
    // couponAmount
  }) async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'payment_mode': paymentMode,
        // 'is_wallet_part_payment_used': isWalletPartPaymentUsed,
        // 'is_wallet_checked': isWalletChecked,
        // 'wallet_part_payment': walletPartPayment,
        'ride_id': rideId,
        // 'grand_total': grandTotal,
        // 'coupon_amount': couponAmount
      });
      final dio = dioClient();
      print('**********************');
      print(formData.fields);

      return await dio
          .post("cab/confirm_ride/change_payment_method", data: formData)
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

  Future<String> sosSend({rideId, type}) async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData formData = FormData.fromMap(
          {'access_token': accessToken, 'type': type, 'ride_id': rideId});
      final dio = dioClient();
      print('**********************');
      print(formData.fields);

      return await dio
          .post("cab/ride/emergency_call", data: formData)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          if (type == 'sos') {
            ThemeToast.errorToast("SOS request sent successfully");
          } else {
            ThemeToast.errorToast("Emergency request sent successfully");
          }

          return (response.data['err_code']);
        } else {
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
