import 'package:dio/dio.dart';

import '../../../authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import '../../../utility/api_manager/config/base_api.dart';
import '../../../widgets/theme_toaste.dart';
import '../models/pick_and_drop_address_model.dart';
class PickAndAddressBookRepository extends FoodBaseApi {
  PickAndAddressBookRepository();

  final authPref = AuthenticationTokenSharedPref();

  Future<PickAndDropAddressListModel> featchPickDropAddressBookData() async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,
      });

      final dio = dioClient();
      return await dio.post('customer/Addresses', data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);
          final result = response.data;
          return PickAndDropAddressListModel.fromJson(result);
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        } else {
          throw ("Unable to get address");
        }
      } else {
        rethrow;
      }
    }
  }

  Future<String?> deletePickAddress(String addressId) async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accessToken,
        'id': addressId,
      });
      final dio = dioClient();
      return await dio
          .post('pickanddrop/Addresses/delete', data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          return response.data['message'];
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

  Future<void> addPickAddressData({
    required String addressType,
    required String address,
    required String houseNo,
    required String landmark,
    required String addressDescription,
    required String personMobileNumber,
    required String personName,
    required String other,
    required double latitude,
    required double longitude,
    required String id,
  }) async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,
        'address_type': addressType,
        "address": address,
        "door_no": houseNo,
        "landmark": landmark,
        "address_description": addressDescription,
        "customer_mobile": personMobileNumber,
        "customer_name": personName,
        "address_type_text": other,
        'latitude': latitude,
        'longitude': longitude,
        'id': id,
      });
      final dio = dioClient();
      return await dio
          .post('pickanddrop/Addresses/add', data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          ThemeToast.successToast(response.data['message']);
          return;
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        } else {
          throw ("Unable to get address");
        }
      } else {
        rethrow;
      }
    }
  }
}
