import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/location/models/address_book_model.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

class AddressBookRepository extends FoodBaseApi {
  AddressBookRepository();

  final authPref = AuthenticationTokenSharedPref();

  ///get user address
  // Future<List<AddressBookModel>> featchAddressBookData() async {
  //   try {
  //     final accesstoken = await authPref.getAccessToken();
  //     return await makeIsolateApiCallWithInternetCheck(
  //       (Map<String, dynamic> params) async {
  //         final accessToken = params['access_token']! as String;

  //         return _featchAddressBookDataIsolate(
  //           accessToken: accessToken,
  //         );
  //       },
  //       {
  //         'access_token': accesstoken,
  //       },
  //     );
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<List<AddressBookModel>> featchAddressBookData(
      {String? restaurantId}) async {
    try {
      print(restaurantId);
      final accesstoken = await authPref.getAccessToken();
      final latitude = await authPref.getLatitude();
      final longitude = await authPref.getLongitude();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,
        'latitude': restaurantId != null ? latitude : '',
        'longitude': restaurantId != null ? longitude : '',
        'restaurant_id': restaurantId ?? ''
      });
      print('AddressList ${data.fields}');
      final dio = dioClient();
      return await dio.post('customer/Addresses', data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          print('AddressList******** IN');
          print(response.data);
          final List result = response.data['data'];
          return result.map((e) => AddressBookModel.fromJson(e)).toList();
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

  //Delete user addres
  // Future<void> deleteAddress(String addressId) async {
  //   try {
  //     final accessToken = await authPref.getAccessToken();
  //     await makeIsolateApiCallWithInternetCheck(
  //             (_) => _deleteAddressIsolate(accessToken, addressId), {})
  //         .then((value) {
  //       if (value != null) {
  //         ThemeToast.successToast(value);
  //       }
  //     });
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<String?> deleteAddress(String addressId) async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accessToken,
        'id': addressId,
      });
      final dio = dioClient();
      return await dio
          .post('customer/Addresses/delete', data: data)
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

  ///add user address
  // Future<void> addAddressData({
  //   required String addressType,
  //   required String address,
  //   required String houseNo,
  //   required String landmark,
  //   required String addressDescription,
  //   required double latitude,
  //   required double longitude,
  //   required String id,
  // }) async {
  //   try {
  //     final accesstoken = await authPref.getAccessToken();
  //     return await makeIsolateApiCallWithInternetCheck(
  //       (Map<String, dynamic> params) async {
  //         final accessToken = params['access_token']! as String;
  //         return _addAddressIsolate(
  //           accessToken,
  //           address,
  //           addressType,
  //           houseNo,
  //           landmark,
  //           addressDescription,
  //           latitude,
  //           longitude,
  //           id,
  //         );
  //       },
  //       {
  //         'access_token': accesstoken,
  //       },
  //     );
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<void> addAddressData({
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
      print('********************');
      print(data.fields);
      final dio = dioClient();
      return await dio
          .post('customer/Addresses/add', data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          // final List result = response.data['data'];
          print('*****************');
          print(response.data);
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
