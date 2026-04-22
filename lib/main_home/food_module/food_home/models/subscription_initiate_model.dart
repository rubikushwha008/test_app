// To parse this JSON data, do
//
//     final subscriptionInitateModel = subscriptionInitateModelFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

SubscriptionInitateModel subscriptionInitateModelFromJson(String str) =>
    SubscriptionInitateModel.fromJson(json.decode(str));

String subscriptionInitateModelToJson(SubscriptionInitateModel data) =>
    json.encode(data.toJson());

class SubscriptionInitateModel {
  String errCode;
  String title;
  String message;
  String refId;
  String merchantId;
  String saltKey;
  String keyIndex;
  String enviroment;
  String customersId;
  String customerEmail;
  String customerMobile;
  String amount;
  String callBackUrl;
  String token;

  SubscriptionInitateModel(
      {required this.errCode,
      required this.title,
      required this.message,
      required this.refId,
      required this.merchantId,
      required this.saltKey,
      required this.keyIndex,
      required this.enviroment,
      required this.customersId,
      required this.customerEmail,
      required this.customerMobile,
      required this.amount,
      required this.callBackUrl,
      required this.token});

  factory SubscriptionInitateModel.fromJson(Map<String, dynamic> json) =>
      SubscriptionInitateModel(
          errCode: json["err_code"] ?? '',
          title: json["title"] ?? '',
          message: json["message"] ?? '',
          refId: json["ref_id"] ?? '',
          merchantId: json["merchantID"] ?? '',
          saltKey: json["salt_key"] ?? '',
          keyIndex: json["key_index"].toString() ?? '',
          enviroment: json["enviroment"] ?? '',
          customersId: json["customers_id"] ?? '',
          customerEmail: json["customer_email"] ?? '',
          customerMobile: json["customer_mobile"] ?? '',
          amount: json["amount"].toString() ?? '',
          callBackUrl: json["call_back_url"] ?? '',
          token: json['access_token'] ?? '');

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "title": title,
        "message": message,
        "ref_id": refId,
        "merchantID": merchantId,
        "salt_key": saltKey,
        "key_index": keyIndex,
        "enviroment": enviroment,
        "customers_id": customersId,
        "customer_email": customerEmail,
        "customer_mobile": customerMobile,
        "amount": amount,
        "call_back_url": callBackUrl,
        'access_token': token
      };
}
