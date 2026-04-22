import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiHeaders.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/main_home/food_module/my_wallet/model/wallet_recharge_razorpay_model.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';

import '../model/my_rewards_model.dart';
import 'my_wallet_state.dart';

class MyWalletCubit extends Cubit<MyWalletState> {
  String page;
  MyWalletCubit({required this.page}) : super(MyWalletLoadingStates()) {
    fetchRepository();
  }
  final authPref = AuthenticationTokenSharedPref();
  void fetchRepository() async {
    print('0000000000000');
    String? token = await authPref.getAccessToken();
    try {
      API api = API(url: '$baseUrl/customer/profile/wallet_tranctions_list');
      api.getRequest(
        ApiHeaders.defaultJobPosts(accessToken: token, page: page),
        (response) {
          emit(MyWalletLoadedState(MyWalletModel.fromJson(response)));
        },
        (error) {
          emit(MyWalletErrorState(error.toString()));
        },
      );
    } catch (ex) {
      print(ex.toString());
      emit(MyWalletErrorState(ex.toString()));
    }
  }

//   var amount;
//   var razorpay_order_id;
//   var ref_id;
//   void addcash_api(BuildContext context, String amount) async {
//     print('@@@@@');
//     String? token = await authPref.getAccessToken();
//     try {
//       print('##########');
//       API api = API(url: '$baseUrl/customer/profile/add_wallet');
//       api.getRequest(
//         ApiHeaders.add_cash_Api(
//           accessToken: token!,
//           amount: amount,
//         ),
//         (response) {
//           print(response);
//           fetchRepository();

//           amount = response['data']['amount'];
//           razorpay_order_id = response['data']['razorpay_order_id'];
//           ref_id = response['data']['ref_id'];
//           WalletRechargeRazorpayResponse RazorpayData =
//               WalletRechargeRazorpayResponse(
//                   paymentGatewayAccessKey: response['data']
//                       ['payment_gateway_access_key'],
//                   amount: response['data']['amount'],
//                   customerMobile: response['data']['customer_mobile'] ?? '',
//                   customerEmail: response['data']['customer_email'] ?? '',
//                   razorpayOrderId: response['data']['razorpay_order_id'],
//                   refId: response['data']['ref_id']);
//           emit(WalletRechargeRazorpayState(RazorpayData));
//           // razorpay(
//           //   response['data']['payment_gateway_access_key'],
//           //   response['data']['amount'],
//           //   response['data']['customer_mobile'],
//           //   response['data']['customer_email'],
//           //   response['data']['razorpay_order_id'],
//           //   response['data']['ref_id'],
//           // );
//         },
//         (error) {
//           emit(MyWalletErrorState(error.toString()));
//         },
//       );
//     } catch (ex) {
//       emit(MyWalletErrorState(ex.toString()));
//     }
//   }

//   void Paymentsuccess_api(
//       String amount, razorpay_order_id, ref_id, payment_gateway_id) async {
//     print('@@@@@');
//     String? token = await authPref.getAccessToken();
//     try {
//       print('##########');
//       API api = API(url: '$baseUrl/customer/profile/add_wallet_status_update');
//       api.getRequest(
//         ApiHeaders.add_wallet_razorpay_cash_Api(
//           accessToken: token!,
//           amount: amount,
//           razorpay_order_id: razorpay_order_id,
//           ref_id: ref_id,
//           payment_gateway_id: payment_gateway_id,
//         ),
//         (response) {
//           print('wallet status update response');
//           print(response);
//           fetchRepository();
//         },
//         (error) {
//           emit(MyWalletErrorState(error.toString()));
//         },
//       );
//     } catch (ex) {
//       emit(MyWalletErrorState(ex.toString()));
//     }
//   }

//   razorpay(razorpay_key, amount, contact, email, razorpay_order_id, ref_id) {
//     Razorpay razorpay = Razorpay();
//     var options = {
//       'key': razorpay_key,
//       'amount': int.parse(amount) * 100,
//       'name': 'Willcart Services',
//       'description': 'Plus Membership Purchase',
//       'retry': {'enabled': true, 'max_count': 1},
//       'send_sms_hash': true,
//       'prefill': {'contact': contact, 'email': email},
//       'external': {
//         'wallets': ['paytm']
//       }
//     };
//     razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, handlePaymentErrorResponse);
//     // razorpay.on(
//     //   Razorpay.EVENT_PAYMENT_SUCCESS,
//     //   (response) {},
//     // );
//     razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, handlePaymentSuccessResponse);

//     razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, handleExternalWalletSelected);
//     razorpay.open(options);
//   }

//   void handlePaymentErrorResponse(PaymentFailureResponse response) {
//     /*
//     * PaymentFailureResponse contains three values:
//     * 1. Error Code
//     * 2. Error Description
//     * 3. Metadata
//     * */
//     // showAlertDialog(context, "Payment Failed",
//     //     "Code: ${response.code}\nDescription: ${response.message}\nMetadata:${response.error.toString()}");
//   }

//   void handlePaymentSuccessResponse(PaymentSuccessResponse response, context) {
//     /*
//     * Payment Success Response contains three values:
//     * 1. Order ID
//     * 2. Payment ID
//     * 3. Signature
//     * */

//     print('Hello razorpay payment success Response');
//     print('Amount: ${amount}');
//     print('Razorpay Order Id: ${razorpay_order_id}');
//     print('Ref Id: ${ref_id}');
//     print('Payment Id: ${response.paymentId}');

//     Paymentsuccess_api(
//         amount, razorpay_order_id, ref_id, response.paymentId.toString());
//   }

//   void handleExternalWalletSelected(ExternalWalletResponse response) {
//     // showAlertDialog(
//     //     context, "External Wallet Selected", "${response.walletName}");
//   }
}

//  // void showAlertDialog(BuildContext context, String title, String message) {
//   //   // set up the buttons
//   //   Widget continueButton = ElevatedButton(
//   //     child: const Text("Ok"),
//   //     onPressed: () {
//   //       Navigator.pop(context);
//   //       plusmembershipBloc..add(getMemberShipDetailsEvent());
//   //     },
//   //   );
//   //   // set up the AlertDialog
//   //   AlertDialog alert = AlertDialog(
//   //     title: Text(title),
//   //     content: Text(message),
//   //     actions: [
//   //       continueButton,
//   //     ],
//   //   );
//   //   // show the dialog
//   //   showDialog(
//   //     context: context,
//   //     builder: (BuildContext context) {
//   //       return alert;
//   //     },
//   //   );
//   // }

  