import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:meta/meta.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiHeaders.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiResponseErrorMassage.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/main_home/food_module/payment_method/logic/clear_cart/clear_cart_api_cubit.dart';
import 'package:willcartfood/main_home/food_module/payment_method/model/invalid_proceed_pay_model.dart';
import 'package:willcartfood/main_home/food_module/payment_method/model/online_payment_failure_model.dart';
import 'package:willcartfood/main_home/food_module/payment_method/model/online_payment_success_model.dart';
import 'package:willcartfood/main_home/food_module/payment_method/model/proceed_pay_model.dart';
import 'package:willcartfood/main_home/food_module/payment_method/model/wallet_pay_success_model.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';

import '../../model/razorpay_fail_model.dart';
import '../../model/razorpay_success_model.dart';
part 'ProceedtoPay_state.dart';

class ProceedPayCubit extends Cubit<ProceedPay> {
  ProceedPayCubit() : super(ProceedPayInitial());

  final authPref = AuthenticationTokenSharedPref();
  void postRepository({
    required String walletChecked,
    required String couponCode,
    required String paymentMode,
    required String deliveryType,
    required String serviceDate,
    required String serviceTime,
    required String orderType,
    required String specialInstructions,
    required String cookingInstructions,
    required String audioInstructions,
    required String isWalletPartPayment,
    required BuildContext context,
  }) async {
    emit(ProceedPayLoading());

    String? seSCartId = await authPref.getSessionId();
    String? token = await authPref.getAccessToken();
    try {
      API api = API(url: '$baseUrl/create_order');
      var data = ApiHeaders.defaultProceedPay(
          accessToken: token!,
          sesCartId: seSCartId!,
          isWalletChecked: walletChecked,
          paymentMode: paymentMode,
          deliveryType: deliveryType,
          serviceDate: serviceDate,
          serviceTime: serviceTime,
          orderType: orderType,
          couponCode: couponCode,
          specialInstructions: specialInstructions,
          cookingInstructions: cookingInstructions,
          audioInstructions: audioInstructions,
          isWalletPartPayment: isWalletPartPayment);
      print('**create order payload***');
      print(jsonEncode(data));
      // return;
      api.postApi(data, (response) {
        print('**create order response***');
        print(response);
        print(jsonEncode(response));

        if (response['err_code'] == ApiResponseErrorMassage.valid) {
          if (paymentMode != 'Pay On Delivery' && paymentMode != 'Wallet') {
            ProceedPayModel value = ProceedPayModel.fromJson(response);
            print(value);
            emit(openRazorPayPaymentGateway(paymentResponse: value));
          }

          if (paymentMode == 'Pay On Delivery') {
            ProceedPayModel value = ProceedPayModel.fromJson(response);
            BlocProvider.of<ClearCartApiCubit>(context)
                .postRepository(seSCartId: seSCartId, token: token);

            emit(ProceedPayError(
                error: value.message, errorCode: value.errCode));
            emit(ProceedPayDataFound(ProceedPayModel.fromJson(response)));
            // emit(ProceedPayInitial());
            // emit(WalletUseLoading(false, true));
          }
          if (paymentMode == 'Wallet') {
            print('****Wallet Payment****');

            BlocProvider.of<ClearCartApiCubit>(context)
                .postRepository(seSCartId: seSCartId, token: token);

            emit(ProceedPayError(
                error: response['message'], errorCode: response['err_code']));
            // emit((ProceedPayErrorCode(response['err_code'])));
            emit(WalletPaymentSuccessState(
                walletPaymentSuccessData:
                    WalletpaymentsuccessModel.fromJson(response)));
            // emit(ProceedPayInitial());
            // emit(WalletUseLoading(false, true));
          }
        } else {
          InvaliProceedPayModel invalidValue =
              InvaliProceedPayModel.fromJson(response);
          emit(ProceedPayError(
              error: invalidValue.message, errorCode: invalidValue.errCode));
          emit(ProceedPayInitial());
          // emit(WalletUseLoading(false, true));
        }
      }, (error) {
        print("ERROR $error");
        emit(ProceedPayError(error: error.toString()));
        emit(ProceedPayInitial());
        // emit(WalletUseLoading(false, true));
      });
    } catch (ex) {
      print("EX $ex");
      emit(ProceedPayError(error: ex.toString()));
      emit(ProceedPayInitial());
      // emit(WalletUseLoading(false, true));
    }
  }

  void setDefaultInitial() {
    emit(ProceedPayInitial());
  }

  void updatePhoneSdkSuccess({
    required String refId,
    required BuildContext context,
  }) async {
    emit(ProceedPayLoading());

    String? seSCartId = await authPref.getSessionId();
    String? token = await authPref.getAccessToken();
    try {
      if (seSCartId == null) {
        // Handle null session ID or token
        return;
      }

      API api = API(
        url: '$baseUrl/create_order/payment_success/$refId/$seSCartId',
      );
      print(api.url);
      Map<String, String> data = {};
      print("dataa ${jsonEncode(data)}");

      api.getRequest(data, (response) {
        print("test ${response}");
        final datanew = response;
        print("DATAA $datanew");

        if (datanew['err_code'] == ApiResponseErrorMassage.valid) {
          RazorpaySuccessModel paymentResponse =
              RazorpaySuccessModel.fromJson(datanew);
          BlocProvider.of<ClearCartApiCubit>(context)
              .postRepository(seSCartId: seSCartId ?? "", token: token ?? "");
          emit(phonepeSuccessState(
              onlinepaymentsuccess: paymentResponse, refId: refId));
          emit(ProceedPayInitial());
        } else {
          print(jsonEncode(datanew));
          RazorpayFailModel paymentResponse =
              RazorpayFailModel.fromJson(datanew);
          print("online paymeny failure : ${paymentResponse}");
          emit(phonepeFailureState(onlinepaymentfailure: paymentResponse));
          emit(ProceedPayInitial());
        }
      }, (error) {
        print('Error: ${error.toString()}');
        phonepeFailureState(
            onlinepaymentfailure: RazorpayFailModel(
                errCode: 'invalid',
                title: 'Error',
                message: 'Server Error, Try again later'));
        emit(ProceedPayInitial());
      });
    } catch (ex) {}
  }

  updatePhoneSdkFail() {
    RazorpayFailModel paymentResponse = RazorpayFailModel(
        errCode: 'invalid',
        title: 'Error',
        message: 'Server Error, Try again later');
    print("online paymeny failure : ${paymentResponse}");
    emit(phonepeFailureState(onlinepaymentfailure: paymentResponse));
    emit(ProceedPayInitial());
  }

  void updateRazorPaySuccess({
    required String refId,
    // required String paymentId,
    required BuildContext context,
  }) async {
    emit(ProceedPayLoading());

    String? seSCartId = await authPref.getSessionId();
    String? token = await authPref.getAccessToken();
    try {
      API api = API(
          url: '$baseUrl/customer/Mark_as_payment_successful/with_razor_pay');
      Map<String, String> data = {
        "access_token": token ?? "",
        "m_sess_cart_id": seSCartId ?? "",
        "ref_id": refId,
        // "payment_id": paymentId
      };
      print(jsonEncode(data));
      // return;
      api.postApi(data, (response) {
        print(jsonEncode(response));

        if (response['err_code'] == ApiResponseErrorMassage.valid) {
          OnlinePaymentSuccessModel paymentResponse =
              OnlinePaymentSuccessModel.fromJson(response);
          BlocProvider.of<ClearCartApiCubit>(context)
              .postRepository(seSCartId: seSCartId ?? "", token: token ?? "");
          emit(onlinePaymentSuccessState(
              onlinepaymentsuccess: paymentResponse, refId: refId));
          // emit(ProceedPayInitial());
        } else {
          print(jsonEncode(response));
          OnlinePaymentFailureModel paymentResponse =
              OnlinePaymentFailureModel.fromJson(response);
          print("online paymeny failure : ${paymentResponse}");
          emit(
              onlinePaymentFailureState(onlinepaymentfailure: paymentResponse));
          // emit(ProceedPayInitial());
        }
      }, (error) {
        print('Error: ${error.toString()}');
        onlinePaymentFailureState(
            onlinepaymentfailure: OnlinePaymentFailureModel(
                errCode: 'invalid',
                title: 'Error',
                message: 'Server Error, Try again later'));
        // emit(ProceedPayInitial());
      });
    } catch (ex) {}
  }

  void updatePhonepeSuccessState({
    required String refId,
    required BuildContext context,
  }) async {
    emit(ProceedPayLoading());

    String? seSCartId = await authPref.getSessionId();
    String? token = await authPref.getAccessToken();
    try {
      if (seSCartId == null) {
        // Handle null session ID or token
        return;
      }

      API api = API(
        url: '$baseUrl/phonepe/payment_success/$refId/$seSCartId',
      );
      print(api.url);
      Map<String, String> data = {};
      print(jsonEncode(data));

      api.getRequest(data, (response) {
        print(jsonDecode(response));
        final datanew = jsonDecode(response);

        if (datanew['err_code'] == ApiResponseErrorMassage.valid) {
          OnlinePaymentSuccessModel paymentResponse =
              OnlinePaymentSuccessModel.fromJson(datanew);
          BlocProvider.of<ClearCartApiCubit>(context)
              .postRepository(seSCartId: seSCartId, token: token);
          emit(onlinePaymentSuccessState(
              onlinepaymentsuccess: paymentResponse, refId: refId));
          emit(ProceedPayInitial());
        } else {
          OnlinePaymentFailureModel paymentResponse =
              OnlinePaymentFailureModel.fromJson(response);
          print("online payment failure : ${paymentResponse}");
          emit(
              onlinePaymentFailureState(onlinepaymentfailure: paymentResponse));
          emit(ProceedPayInitial());
        }
      }, (error) {
        print('Error: ${error.toString()}');
        onlinePaymentFailureState(
            onlinepaymentfailure: OnlinePaymentFailureModel(
                errCode: 'invalid',
                title: 'Error',
                message: 'Server Error, Try again later'));
        emit(ProceedPayInitial());
      });
    } catch (ex) {
      // Handle exceptions
    }
  }

  void walletUse({required bool status, required String amount}) async {
    print(amount);
    if (status == true) {
      String? token = await authPref.getAccessToken();
      try {
        emit(WalletUseLoading(true, true, '', false));
        API api = API(url: '$baseUrl/customer/wallet');
        api.getRequest(
          ApiHeaders.defaultWalletUse(
              accessToken: token,
              amount: amount.toString().replaceAll(',', '')),
          (response) {
            print(response);
            if (response['err_code'] == 'valid') {
              final orderRemainingAmount =
                  double.parse(response['order_remaining_amount'].toString());
              final roundedAmount = orderRemainingAmount.toStringAsFixed(2);
              if (double.parse(roundedAmount) == 0) {
                emit(WalletUseLoading(false, false, roundedAmount, true));
              } else {
                emit(WalletUseLoading(false, true, roundedAmount, true));
              }
            } else if (response['err_code'] == 'invalid_expired_items') {
              emit(WalletUseLoading(false, true, '', false));
            } else {
              emit(WalletUseLoading(false, true, '', false));
            }
          },
          (error) {
            emit(WalletUseLoading(false, true, '', false));
          },
        );
      } catch (ex) {
        emit(WalletUseLoading(false, true, '', false));
      }
    } else {
      emit(WalletUseLoading(false, true, '', false));
    }
  }
}
