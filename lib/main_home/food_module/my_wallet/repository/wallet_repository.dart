import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/my_wallet/model/wallet_data_model.dart';
import 'package:willcartfood/main_home/food_module/my_wallet/model/wallet_recharge_razorpay_model.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';
import 'package:willcartfood/utility/api_manager/helper/isolate_api_call_internet_checker.dart';

import '../model/wallet_phonpe_model.dart';

class MyWalletRepository extends FoodBaseApi {
  MyWalletRepository();
  final authPref = AuthenticationTokenSharedPref();

  // Future<WalletDataResponseModel> featchWalletDetails(
  //     {int page = 1}) async {
  //   try {

  //     return await makeIsolateApiCallWithInternetCheck(
  //       (Map<String, dynamic> params) async {
  //         final accessToken = params['access_token']! as String;

  //         return _searchGroupsIsolate(
  //           accessToken: accessToken,

  //           page: page,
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

  Future<WalletDataResponseModel> featchWalletDetails({int page = 1}) async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,

        ///accessToken,
        'page': page,
      });
      print('WALLETTTTT');
      print(data.fields);

      final dio = dioClient();
      return await dio
          .post("customer/profile/wallet_tranctions_list", data: data)
          .then((response) {
        print(response);
        if (response.data['err_code'] == "valid") {
          var results = response.data;

          return WalletDataResponseModel.fromJson(results);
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

  Future<WalletPhonepeResponse> addMoneyToWallet(
    String amount,
  ) async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,

        ///accessToken,
        'amount': amount,
      });
      print('WALLETTTTT ADDDD');
      print(data.fields);

      final dio = dioClient();
      return await dio
          .post("customer/profile/add_wallet", data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          print('*****');
          print(response.data);

          var results = response.data;

          return WalletPhonepeResponse.fromJson(results['data']['data']);
        } else {
          throw (response.data['message']);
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

  Future<bool> addMoneyToWalletUpdate(WalletPhonepeResponse razorData) async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,
        'amount': razorData.amount,
        // 'razorpay_order_id': razorData.razorpayOrderId,
        'ref_id': razorData.refId,
        // 'payment_gateway_id': id
      });
      print('WALLETTTTT ADDDD');
      print(data.fields);

      final dio = dioClient();
      return await dio
          .post("customer/profile/add_wallet_status_update", data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          print('*****');
          print(response.data);

          return true;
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

//   Future<void> addMoneyToWalletStatus(
//       WalletRechargeRazorpayResponse walletRechargeRazorpayResponse) async {
//     try {
//       final accesstoken = await authPref.getAccessToken();

//       return await makeIsolateApiCallWithInternetCheck(
//         (Map<String, dynamic> params) async {
//           final accessToken = params['access_token']! as String;

//           return _addMoneyToWalletStatusIsolate(
//             accessToken: accessToken,
//             walletRechargeRazorpayResponse: WalletRechargeRazorpayResponse(paymentGatewayAccessKey: walletRechargeRazorpayResponse.paymentGatewayAccessKey, amount: walletRechargeRazorpayResponse.amount, customerMobile: walletRechargeRazorpayResponse.customerMobile, customerEmail: walletRechargeRazorpayResponse.customerEmail, razorpayOrderId: walletRechargeRazorpayResponse.razorpayOrderId, refId: walletRechargeRazorpayResponse.refId),
//           );
//         },
//         {
//           'access_token': accesstoken,
//         },
//       );
//     } catch (e) {
//       rethrow;
//     }
//   }
// // "access_token": accessToken,
// //       "amount": amount,
// //       "razorpay_order_id": razorpay_order_id,
// //       "ref_id": ref_id,
// //       "payment_gateway_id": payment_gateway_id
//   Future<void> _addMoneyToWalletStatusIsolate({
//     required String accessToken,
//     required WalletRechargeRazorpayResponse walletRechargeRazorpayResponse,
//   }) async {
//      try {
//       // Create a map to hold form data
//       Map<String, dynamic> formData = {};

//       // Add accessToken to the form data
//       formData['accessToken'] = accessToken;

//       // Add other details from walletRechargeRazorpayResponse
//       formData.addAll(walletRechargeRazorpayResponse.toJson());

//       // Convert the map to FormData
//       FormData data = FormData.fromMap(formData);

//       print('****************');
//       print(data.fields);
//       final dio = dioClient();
//       await dio.post('customer/profile/add_wallet_status_update', data: data).then((response) {
//         if (response.data['err_code'] == "valid") {
//           print(response.data);
//           return response.data;
//         } else {
//           throw (response.data['message']);
//         }
//       });
//       return;
//     } catch (e) {
//       if (e is DioException) {
//         if (e.response?.statusCode == 500) {
//           throw ("Server error");
//         } else {
//           throw ("Unable to register user");
//         }
//       } else {
//         rethrow;
//       }
//     }
//   }

  ///
}
