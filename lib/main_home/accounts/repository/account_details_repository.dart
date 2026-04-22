import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/accounts/models/profile_data_model_for_appbar.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

class ProfileDataRepository extends FoodBaseApi {
  ProfileDataRepository();
  final authPref = AuthenticationTokenSharedPref();

  // Future<CustomerResponseAppBarModel> featchProfileData() async {
  //   try {
  //     final accesstoken = await authPref.getAccessToken();
  //     return await makeIsolateApiCallWithInternetCheck(
  //       (Map<String, dynamic> params) async {
  //         final accessToken = params['access_token']! as String;

  //         return _featchProfileDataIsolate(
  //           accesstoken: accessToken,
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

  Future<CustomerResponseAppBarModel> featchProfileData() async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,
      });
      print(data.fields);
      final dio = dioClient();
      return await dio.post("customer/profile", data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          print('********Dataaa*******');
          return CustomerResponseAppBarModel.fromMap(
              response.data['customer_details']);
        } else if (response.data['err_code'] == "invalid") {
          return CustomerResponseAppBarModel(
              id: '',
              customerName: 'G',
              image: '',
              email: 'guest user',
              mobile: 'guest user',
              accessToken: '',
              currentWalletAmount: '',
              isMembershipTaken: '');
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      print('CATCHHHHHellooo');
      print(e);
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      }
      rethrow;
    }
  }

  //  Future<bool> updateProfileData(String customerName,String alternateMobile,String emailAddress) async {
  //   try {
  //     final accesstoken = await authPref.getAccessToken();
  //     return await makeIsolateApiCallWithInternetCheck(
  //       (Map<String, dynamic> params) async {
  //         final accessToken = params['access_token']! as String;

  //         return _updateProfileDataIsolate(
  //           accesstoken: accessToken,
  //           customerName: customerName,
  //           alternateMobile: alternateMobile,
  //           emailAddress: emailAddress,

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

  Future<bool> updateProfileData({
    required String customerName,
    required String alternateMobile,
    required String emailAddress,
  }) async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,
        'customer_name': customerName,
        'alternate_mobile': alternateMobile,
        'email': emailAddress,
      });

      final dio = dioClient();
      return await dio.post("profile/update", data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          return response.data['err_code'] == "valid";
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

  Future<void> _deleteSavedTokens() async {
    // await FirebaseMessageService().deleteFirebaseMessageToken();
    await AuthenticationTokenSharedPref().deleteCreds();
    return;
  }

  Future<bool> deleteAccount() async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,
      });

      final dio = dioClient();
      return await dio
          .post("customer/Delete_account", data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          _deleteSavedTokens();
          return response.data['err_code'] == "valid";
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

  Future<void> uploadProfilePhoto(File? filePath) async {
    String? fileName = filePath?.path.split('/').last;
    final accesstoken = await authPref.getAccessToken();
    final formData = FormData.fromMap({
      "access_token": accesstoken,
      'image': filePath == null
          ? null
          : await MultipartFile.fromFile(filePath.path, filename: fileName),
    });
    print(formData.fields);
    try {
      Response response =
          await dioClient().post('profile/upload_profile', data: formData);
      if (response.statusCode == 200) {
        var result = response.data;
        print(result);
        ThemeToast.successToast(response.data['message']);
        return result;
      }
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          Fluttertoast.showToast(
              msg: 'Server Error', backgroundColor: Colors.red);
        } else {
          Fluttertoast.showToast(
              msg: e.response.toString(),
              fontSize: 12,
              gravity: ToastGravity.BOTTOM,
              textColor: Colors.white);
        }
      }
      rethrow;
    }
  }
}
