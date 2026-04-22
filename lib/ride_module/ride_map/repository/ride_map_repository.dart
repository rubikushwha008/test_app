import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';
import 'package:intl/intl.dart';

import '../../book_ride/cubit/select_ride_address_cubit.dart';
import '../cubit/ride_coupons_cubit.dart';
import '../cubit/ride_map_cubit.dart';
import '../model/near_by_riders_model.dart';
import '../model/ride_coupon_model.dart';
import '../model/validate_ride_coupon_model.dart';

class RideMapRepository extends FoodBaseApi {
  final authPref = AuthenticationTokenSharedPref();

  Future<PickUpNearByRidersResponseModel> fetchRideMapTrips(
      SelectRideAddressState selectRideAddressState) async {
    try {
      print("in api ${selectRideAddressState.pickupSelectAddress!.lat}");
      final accessToken = await authPref.getAccessToken();
      List<Map<String, String>> destinationLatLngAr = [];
      if (selectRideAddressState.drop1SelectAddress != null) {
        if (selectRideAddressState.drop1SelectAddress!.address != '') {
          destinationLatLngAr.add({
            'lat': selectRideAddressState.drop1SelectAddress!.lat.toString(),
            'lng': selectRideAddressState.drop1SelectAddress!.lng.toString(),
            'address': selectRideAddressState.drop1SelectAddress!.address,
          });
        }
      }
      if (selectRideAddressState.drop2SelectAddress != null) {
        if (selectRideAddressState.drop2SelectAddress!.address != '') {
          destinationLatLngAr.add({
            'lat': selectRideAddressState.drop2SelectAddress!.lat.toString(),
            'lng': selectRideAddressState.drop2SelectAddress!.lng.toString(),
            'address': selectRideAddressState.drop2SelectAddress!.address,
          });
        }
      }
      if (selectRideAddressState.drop3SelectAddress != null) {
        if (selectRideAddressState.drop3SelectAddress!.address != '') {
          destinationLatLngAr.add({
            'lat': selectRideAddressState.drop3SelectAddress!.lat.toString(),
            'lng': selectRideAddressState.drop3SelectAddress!.lng.toString(),
            'address': selectRideAddressState.drop3SelectAddress!.address,
          });
        }
      }
      if (selectRideAddressState.drop4SelectAddress != null) {
        if (selectRideAddressState.drop4SelectAddress!.address != '') {
          destinationLatLngAr.add({
            'lat': selectRideAddressState.drop4SelectAddress!.lat.toString(),
            'lng': selectRideAddressState.drop4SelectAddress!.lng.toString(),
            'address': selectRideAddressState.drop4SelectAddress!.address,
          });
        }
      }
      if (selectRideAddressState.drop5SelectAddress != null) {
        if (selectRideAddressState.drop5SelectAddress!.address != '') {
          destinationLatLngAr.add({
            'lat': selectRideAddressState.drop5SelectAddress!.lat.toString(),
            'lng': selectRideAddressState.drop5SelectAddress!.lng.toString(),
            'address': selectRideAddressState.drop5SelectAddress!.address,
          });
        }
      }
      if (selectRideAddressState.dropSelectAddress != null) {
        if (selectRideAddressState.dropSelectAddress!.address != '') {
          destinationLatLngAr.add({
            'lat': selectRideAddressState.dropSelectAddress!.lat.toString(),
            'lng': selectRideAddressState.dropSelectAddress!.lng.toString(),
            'address': selectRideAddressState.dropSelectAddress!.address,
          });
        }
      }
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'source_latitude': selectRideAddressState.pickupSelectAddress!.lat,
        'source_longitude': selectRideAddressState.pickupSelectAddress!.lng,
        'source_address': selectRideAddressState.pickupSelectAddress!.address,
        'destination_latitude': destinationLatLngAr.isEmpty
            ? selectRideAddressState.dropSelectAddress!.lat
            : destinationLatLngAr.last['lat'],
        'destination_longitude': destinationLatLngAr.isEmpty
            ? selectRideAddressState.dropSelectAddress!.lng
            : destinationLatLngAr.last['lng'],
        'destination_latlng_ar': jsonEncode(destinationLatLngAr),
      });
      final dio = dioClient();
      print('vehicless');
      print(formData.fields);
      print('**********************');

      return await dio.post("cab/vehicles", data: formData).then((response) {
        print(response.data);
        return PickUpNearByRidersResponseModel.fromJson(response.data);
        // if (response.data['err_code'] == "valid") {
        //   return PickUpNearByRidersResponseModel.fromJson(response.data);
        // } else {
        //   throw (response.data['message']);
        // }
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

  Future<dynamic> confirmRideMapTrips(
      RideMapState selectMapData,
      RideCouponsState rideCouponState,
      scheduleType,
      grandTotal,
      walletAmount,
      walletChecked) async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'source_latitude': selectMapData
            .rideMapTrips!.pickUpUserDataModel.userInfo.sourceLatitude,
        'source_longitude': selectMapData
            .rideMapTrips!.pickUpUserDataModel.userInfo.sourceLongitude,
        'destination_latitude': selectMapData
            .rideMapTrips!.pickUpUserDataModel.userInfo.destinationLatitude,
        'destination_longitude': selectMapData
            .rideMapTrips!.pickUpUserDataModel.userInfo.destinationLongitude,
        'destination_latlng_ar': jsonEncode(selectMapData
            .rideMapTrips!.pickUpUserDataModel.userInfo.destinationLatLngAr
            .map((latLngAddress) => latLngAddress.toJson())
            .toList()),
        'for_whom': selectMapData.forWhom,
        'someone_mobile': selectMapData.forWhom == 'myself'
            ? selectMapData.rideMapTrips!.pickUpUserDataModel.userInfo.mobile
            : selectMapData.forWhomMobile!.text,
        'someone_name': selectMapData.forWhom == 'myself'
            ? selectMapData
                .rideMapTrips!.pickUpUserDataModel.userInfo.customerName
            : selectMapData.forWhomName!.text,
        'from_location': selectMapData
            .rideMapTrips!.pickUpUserDataModel.userInfo.sourceAddress,
        'vehicle_name': selectMapData.selectedTripType!.vehicleName,
        'cab_vehicle_name_id': selectMapData.selectedTripType!.cabVehicleNameId,
        'payment_mode': walletChecked == 'yes' ? "Wallet" : 'COD',
        'is_wallet_part_payment_used': walletChecked == 'yes'
            ? grandTotal != '0.00'
                ? 'yes'
                : 'no'
            : 'no',
        'is_wallet_checked': walletChecked,
        'fare_charges': selectMapData
            .selectedTripType!.fareDetails.basicFareAmount
            .toString()
            .replaceAll(',', ''),
        'grand_total': grandTotal.toString().replaceAll(',', ''),
        'wallet_part_payment': walletChecked == 'yes'
            ? walletAmount.toString().replaceAll(',', '')
            : '',
        'tip_amount': '',
        'schedule_type': scheduleType,
        'pickup_date': scheduleType == 'yes'
            ? selectMapData.rideDateController!.text
            : DateFormat('dd-MM-yyyy').format(DateTime.now()),
        'pickup_time': scheduleType == 'yes'
            ? selectMapData.rideTimeController!.text
            : DateFormat('hh:mm a').format(DateTime.now()),
        'distance': selectMapData.selectedTripType!.distance,
        'time': selectMapData.selectedTripType!.estimatedTimeMinutes,
        'other_tax': selectMapData.selectedTripType!.fareDetails.otherCharges
            .toString()
            .replaceAll(',', ''),
        'coupon_code': rideCouponState.appliedCouponCode != ''
            ? rideCouponState.appliedCoupon!.data!.couponCode
            : '',
        'coupon_code_id': rideCouponState.appliedCouponId!.isNotEmpty ||
                rideCouponState.appliedCouponId != ''
            ? rideCouponState.appliedCouponId
            : '',
        'coupon_code_discount': rideCouponState.appliedCouponCode != ''
            ? rideCouponState.appliedCoupon!.data!.appliedCouponDiscountAmount
                .toString()
                .replaceAll(',', '')
            : '',
        'cancellation_amount': selectMapData
            .selectedTripType!.fareDetails.cancellationAmount
            .toString()
            .replaceAll(',', '')
      });
      print("API cab/confirm_ride");
      print(selectMapData.selectedTripType!.fareDetails.cancellationAmount
          .toString()
          .replaceAll(',', ''));
      print(formData.fields);
      final dio = dioClient();
      return await dio
          .post("cab/confirm_ride", data: formData)
          .then((response) {
        print("confirmRide ${response.data}");
        if (response.data['err_code'] == "valid") {
          return response.data;
        } else {
          throw (response.data['message']);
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

  Future<dynamic> searchAgain(rideId, type) async {
    try {
      print(rideId);
      final accessToken = await authPref.getAccessToken();
      FormData formData = FormData.fromMap(
          {'access_token': accessToken, 'ride_id': rideId, 'type': type});
      final dio = dioClient();
      print('**********************');
      print(formData.fields);
      print("typetype");
      print('**********************');

      return await dio
          .post("${type}/confirm_ride/search_ride", data: formData)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);
          return response.data;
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

  Future<List<RideCouponModel>> fetchCouponsList() async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData formData = FormData.fromMap({'access_token': accessToken});
      final dio = dioClient();
      print(formData.fields);

      final response = await dio.post("cab/coupons", data: formData);
      print(response);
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
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      }
      rethrow;
    }
  }

  Future<ValidateRideCouponModel> validateCouponCode(
      code, RideMapState rideMapState) async {
    try {
      print("validate"); // Initialize with default value
      final accessToken = await authPref.getAccessToken();
      FormData formData = FormData.fromMap({
        'access_token': accessToken,
        'coupon_code': code,
        'sub_total': rideMapState.selectedTripType!.fareDetails.basicFareAmount
            .replaceAll(',', '')
      });
      final dio = dioClient();
      print(formData.fields);

      final response =
          await dio.post("cab/validate_coupon_code", data: formData);
      print(response);
      if (response.data['err_code'] == "valid") {
        return ValidateRideCouponModel.fromJson(response.data);
      } else {
        if (code != '') {
          ThemeToast.errorToast(response.data['message']);
        }

        return ValidateRideCouponModel.fromJson(response.data);
      }
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      }
      rethrow;
    }
  }
}
