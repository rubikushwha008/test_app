import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:phonepe_payment_sdk/phonepe_payment_sdk.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'OrderDetails_cubit.dart';
import 'payment_cubit.dart';

class PhonePePaymentService {
  static String generateSha256Hash(String input) {
    var bytes = utf8.encode(input);
    var digest = sha256.convert(bytes);
    return digest.toString();
  }

  // static void initPayment({
  //   required String environment,
  //   required String saltKey,
  //   required int keyIndex,
  //   required String merchantId,
  //   required String callbackUrl,
  //   required String orderId,
  //   required double amount,
  //   required String refId,
  //   required String customerId,
  //   required String packageName,
  //   required BuildContext context,
  // }) {
  //   PhonePePaymentSdk.init(environment, null, merchantId, true).then((_) {
  //     _startTransaction(
  //       saltKey: saltKey,
  //       keyIndex: keyIndex,
  //       merchantId: merchantId,
  //       callbackUrl: callbackUrl,
  //       orderId: orderId,
  //       amount: amount,
  //       customerId: customerId,
  //       packageName: packageName,
  //       refId: refId,
  //       context: context,
  //     );
  //   }).catchError((e) {
  //     context.read<OrderPaymentCubit>().paymentFailed(refId, e.toString());
  //   });
  // }

  // static void _startTransaction({
  //   required String saltKey,
  //   required int keyIndex,
  //   required String merchantId,
  //   required String callbackUrl,
  //   required String orderId,
  //   required double amount,
  //   required String customerId,
  //   required String packageName,
  //   required String refId,
  //   required BuildContext context,
  // }) {
  //   final data = {
  //     "merchantId": merchantId,
  //     "merchantTransactionId": orderId,
  //     "merchantUserId": customerId,
  //     "amount": (amount * 100).round(), // paise
  //     "callbackUrl": callbackUrl,
  //     "paymentInstrument": {"type": "PAY_PAGE"},
  //   };

  //   final base64Body = base64Encode(utf8.encode(jsonEncode(data)));
  //   const apiEndPoint = "/pg/v1/pay";

  //   final hash = generateSha256Hash(base64Body + apiEndPoint + saltKey);

  //   final checksum = "$hash###$keyIndex";

  //   PhonePePaymentSdk.startTransaction(
  //     base64Body,
  //     callbackUrl,
  //     checksum,
  //     packageName,
  //   ).then((response) {
  //     if (response != null && response['status'] == 'SUCCESS') {
  //       context.read<OrderPaymentCubit>().paymentSuccess(refId);
  //     } else {
  //       context
  //           .read<OrderPaymentCubit>()
  //           .paymentFailed(refId, "Payment failed");
  //     }
  //   }).catchError((e) {
  //     context.read<OrderPaymentCubit>().paymentFailed(refId, e.toString());
  //   });
  // }
}
