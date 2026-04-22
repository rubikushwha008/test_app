// To parse this JSON data, do
//
//     final walletPhonepeResponse = walletPhonepeResponseFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

WalletPhonepeResponse walletPhonepeResponseFromJson(String str) =>
    WalletPhonepeResponse.fromJson(json.decode(str));

String walletPhonepeResponseToJson(WalletPhonepeResponse data) =>
    json.encode(data.toJson());

class WalletPhonepeResponse {
  String callbackUrl;
  String enviroment;
  String merchantId;
  String saltKey;
  String refId;
  String amount;
  String customerMobile;
  String customerEmail;
  String customerId;
  String iosEnviroment;
  String token;

  WalletPhonepeResponse(
      {required this.callbackUrl,
      required this.enviroment,
      required this.merchantId,
      required this.saltKey,
      required this.refId,
      required this.amount,
      required this.customerMobile,
      required this.customerEmail,
      required this.customerId,
      required this.iosEnviroment,
      required this.token});

  factory WalletPhonepeResponse.fromJson(Map<String, dynamic> json) =>
      WalletPhonepeResponse(
          callbackUrl: json["callbackUrl"] ?? "",
          enviroment: json["enviroment"] ?? "",
          merchantId: json["merchantID"] ?? "",
          saltKey: json["salt_key"] ?? "",
          refId: json["ref_id"] ?? "",
          amount: json["amount"].toString() ?? "",
          customerMobile: json["customer_mobile"] ?? "",
          customerEmail: json["customer_email"] ?? "",
          customerId: json['customers_id'] ?? '',
          iosEnviroment: json['ios_environment'] ?? "",
          token: json['access_token'] ?? "");

  Map<String, dynamic> toJson() => {
        "callbackUrl": callbackUrl,
        "enviroment": enviroment,
        "merchantID": merchantId,
        "salt_key": saltKey,
        "ref_id": refId,
        "amount": amount,
        "customer_mobile": customerMobile,
        "customer_email": customerEmail,
        'customers_id': customerId,
        'ios_environment': iosEnviroment,
        'access_token': token
      };
}
