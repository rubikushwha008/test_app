import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

import '../../../main_home/my_orders/screens/pick_drop/models/saved_rides_data.dart';
import '../model/ride_address_list_model.dart';

class RideAddressListRepository extends FoodBaseApi {
  final dio = Dio();
  final authPref = AuthenticationTokenSharedPref();

  Future<List<RideAddressListModel>> featchAddressBookData() async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,
      });
      print('AddressList ${data.fields}');
      final dio = dioClient();
      return await dio.post('customer/Addresses', data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          print('AddressList******** IN');
          print(response.data);
          final List result = response.data['data'];
          return result.map((e) => RideAddressListModel.fromJson(e)).toList();
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      print('ERROR  :::: $e');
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

  //id if edit address
  Future<void> addCabAddressData({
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
      return await dio.post('cab/Addresses/add', data: data).then((response) {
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

  Future<SavedRidesData> getSavedRides({
    required String type,
  }) async {
    try {
      final accessToken = await authPref.getAccessToken();

      FormData data = FormData.fromMap({
        'access_token': accessToken,
        'type': type,
      });
      print({
        'access_token': accessToken,
        'type': type,
      });
      print(data.fields);
      final dio = dioClient();
      return await dio
          .post("cab/ride/saved_riders", data: data)
          .then((response) {
        print("asasas");
        print(response.data);
        if (response.data['err_code'] == "valid") {
          return savedRidesFromJson(response.data);
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      print(e.toString());
      print("sdsdsds");
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      }
      rethrow;
    }
  }

  Future<String?> deleteCabAddress(String addressId) async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accessToken,
        'id': addressId,
      });
      final dio = dioClient();
      return await dio
          .post('cab/Addresses/delete', data: data)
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
}
