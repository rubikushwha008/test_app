import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/authentication/models/authenticated_user_details.dart';
import 'package:willcartfood/authentication/models/register_user_model.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

class AuthRepository extends FoodBaseApi {
  AuthRepository();
  //final authPref = AuthenticationTokenSharedPref();

  // Future<String?> _getDeviceId() async {
  //   if (Platform.isAndroid) {
  //     return await const AndroidId().getId();
  //   } else if (Platform.isIOS) {
  //     final deviceInfo = await DeviceInfoPlugin().iosInfo;
  //     return deviceInfo.identifierForVendor;
  //   }
  //   return null;
  // }

  // Future<Map<String, dynamic>> _notificationDetails() async {
  //   final deviceId = await _getDeviceId();
  //   final notificationDetailsMap = <String, dynamic>{};
  //   if (deviceId != null) {
  //     notificationDetailsMap.addAll({
  //       'device_id': deviceId,
  //       'push_notification_token':
  //           await FirebaseMessageService().generateFirebaseMessageToken(),
  //       'device_type': Platform.operatingSystem,
  //     });
  //   }
  //   return notificationDetailsMap;
  // }

  final authPref = AuthenticationTokenSharedPref();

  //Standard login
  // Future<bool> verifyMobileNumber({required String phonenumber}) async {
  //   try {
  //     return await makeIsolateApiCallWithInternetCheck(
  //         _verifyPhoneIsolate, phonenumber);
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<bool> verifyMobileNumber({required String phonenumber}) async {
    try {
      FormData data = FormData.fromMap({'mobile': phonenumber});
      final dio = dioClient();
      return await dio.post('login_with_mobile', data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          if (response.data['type'] != "details_found") {
            ThemeToast.successToast(response.data['message']);
          }
          return response.data['type'] == "details_found";
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        } else {
          throw ("Unable to verify phone");
        }
      } else {
        rethrow;
      }
    }
  }

  Future<void> resentOtp({required String phonenumber}) async {
    try {
      FormData data = FormData.fromMap({'mobile': phonenumber});
      final dio = dioClient();
      return await dio.post('login_with_mobile', data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          ThemeToast.successToast('Successfully sent');
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      } else {
        rethrow;
      }
    }
  }

  //  Future<void> registerUser(RegisterUserModel registerUserModel) async {
  //   try {
  //     return await makeIsolateApiCallWithInternetCheck(
  //       (Map<String, dynamic> params) {
  //         return _registerUserIsolate(
  //           registerUserModel:
  //               params['user_details']! as RegisterUserModel,

  //         );
  //       },
  //       {
  //         "user_details": registerUserModel,

  //       },
  //     );
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<void> registerUser(RegisterUserModel registerUserModel) async {
    try {
      Map<String, dynamic> registerMap = {};

      //assign the register user details
      registerMap.addAll(registerUserModel.toMap());

      FormData data = FormData.fromMap(registerMap);
      final dio = dioClient();
      await dio.post('Register', data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          ThemeToast.successToast(response.data['message']);
        } else {
          throw (response.data['message']);
        }
      });
      return;
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      } else {
        rethrow;
      }
    }
  }

  // Future<AuthenticatedUserDetails> verifyOTP({
  //   required String otp,
  //   required String phonenumber,
  // }) async {
  //   try {
  //     return await makeIsolateApiCallWithInternetCheck(
  //       (Map<String, dynamic> params) {

  //         return _verifyOTPIsolate(
  //           otp: params['otp']! as String,
  //           phonenumber: params['mobile']! as String,
  //         );
  //       },
  //       {
  //         "otp": otp,
  //         "mobile": phonenumber,
  //       },
  //     );
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<AuthenticatedUserDetails> verifyRegisterOTP({
    required String otp,
    required String phonenumber,
  }) async {
    try {
      FormData data = FormData.fromMap({
        'otp': otp,
        'mobile': phonenumber,
      });
      print(data.fields);
      final dio = dioClient();
      return await dio.post('Verify_otp', data: data).then((response) {
        print(response);
        if (response.data['err_code'] == "valid") {
          ThemeToast.successToast(response.data['message']);
          return AuthenticatedUserDetails.fromMap(
              response.data['user_details']);
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      } else {
        rethrow;
      }
    }
  }

  Future<AuthenticatedUserDetails> verifyOTP({
    required String otp,
    required String phonenumber,
  }) async {
    try {
      FormData data = FormData.fromMap({
        'otp': otp,
        'mobile': phonenumber,
      });
      final dio = dioClient();
      return await dio
          .post('login_with_mobile/verify_otp', data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          ThemeToast.successToast(response.data['message']);
          return AuthenticatedUserDetails.fromMap(
              response.data['user_details']);
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      } else {
        rethrow;
      }
    }
  }

  Future<void> _deleteSavedTokens() async {
    //await FirebaseMessageService().deleteFirebaseMessageToken();
    await AuthenticationTokenSharedPref().deleteCreds();
    return;
  }

  // Future<void> logout() async {
  //   try {
  //     return await makeIsolateApiCallWithInternetCheck(
  //       (Map<String, dynamic> params) {
  //         return _logoutIsolate(
  //           accessToken: params['access_token']!,
  //         );
  //       },
  //       {
  //         "access_token": await authPref.getAccessToken(),
  //       },
  //     ).then((response) async {
  //       await _deleteSavedTokens();

  //     });
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<String> logout() async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,
      });
      final dio = dioClient();
      return await dio.post('Logout', data: data).then((response) async {
        if (response.data['err_code'] == "valid") {
          await _deleteSavedTokens();
          return response.data['err_code'];
        } else {
          await _deleteSavedTokens();
          return response.data['err_code'];
          // throw (response.data);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      } else {
        rethrow;
      }
    }
  }
}
