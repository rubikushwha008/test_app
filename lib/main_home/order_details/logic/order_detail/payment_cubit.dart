import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../../../authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import '../../../../utility/api_manager/config/base_api.dart';
import '../../model/payment_response_model.dart';
import 'payment_service.dart';
part 'payment_state.dart';

class OrderPaymentCubit extends Cubit<OrderPaymentState> {
  final AuthenticationTokenSharedPref authPref =
      AuthenticationTokenSharedPref();

  OrderPaymentCubit() : super(OrderPaymentInitial());

  /// ================= PAY ONLINE INIT =================
  Future<void> payOnline(
      {required String refId, required BuildContext context}) async {
    emit(OrderPaymentInitiating());

    try {
      final accesstoken = await authPref.getAccessToken();
      final FoodBaseApi _api = FoodBaseApi();
      final dio = _api.dioClient();

      final formData = FormData.fromMap({
        'ref_id': refId,
        'access_token': accesstoken,
      });

      final response = await dio.post(
        '/customer/pay_now',
        data: formData,
      );
      print(response);

      if (response.data['err_code'] == 'valid') {
        final paymentResponse = PaymentResponseModel.fromJson(response.data);
        final merchantTxnId =
            '${paymentResponse.refId}_${DateTime.now().millisecondsSinceEpoch}';

        /// 🔹 Start PhonePe SDK
        // PhonePePaymentService.initPayment(
        //   environment: Platform.isAndroid
        //       ? paymentResponse.environment
        //       : paymentResponse.iosEnvironment,
        //   saltKey: paymentResponse.saltKey,
        //   keyIndex: paymentResponse.keyIndex,
        //   merchantId: paymentResponse.merchantId,
        //   callbackUrl: paymentResponse.callbackUrl,
        //   orderId: merchantTxnId,
        //   refId: paymentResponse.refId,
        //   amount: paymentResponse.amount,
        //   customerId: paymentResponse.customerId,
        //   packageName: 'com.phonepe.app',
        //   context: context,
        // );
      } else {
        emit(OrderPaymentFailed(response.data['message']));
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        emit(OrderPaymentFailed('Server error'));
      } else {
        emit(OrderPaymentFailed('Payment initialization failed'));
      }
    } catch (e) {
      emit(OrderPaymentFailed(e.toString()));
    }
  }

  /// ================= PAYMENT CALLBACKS =================
  void paymentSuccess(refId) async {
    try {
      final accessToken = await authPref.getAccessToken();
      final FoodBaseApi api = FoodBaseApi();
      final dio = api.dioClient();

      final formData = FormData.fromMap({
        'ref_id': refId,
        'access_token': accessToken,
      });

      final response = await dio.post(
        '/customer/pay_now/payment_success',
        data: formData,
      );

      if (response.data['err_code'] == 'valid') {
        emit(OrderPaymentSuccess());
      } else {
        emit(OrderPaymentFailed(response.data['message']));
      }
    } on DioException catch (e) {
      emit(OrderPaymentFailed(
        e.response?.statusCode == 500
            ? 'Server error'
            : 'Payment success verification failed',
      ));
    } catch (e) {
      emit(OrderPaymentFailed(e.toString()));
    }
  }

  void paymentFailed(refId, String message) async {
    try {
      final accessToken = await authPref.getAccessToken();
      final FoodBaseApi api = FoodBaseApi();
      final dio = api.dioClient();

      final formData = FormData.fromMap({
        'ref_id': refId,
        'access_token': accessToken,
      });

      final response = await dio.post(
        '/customer/pay_now/payment_fail',
        data: formData,
      );

      emit(OrderPaymentFailed(message));
    } catch (e) {
      emit(OrderPaymentFailed(message));
    }
  }
}
