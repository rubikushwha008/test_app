// To parse this JSON data, do
//
//     final pickupPhonepe = pickupPhonepeFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

PickupPhonepe pickupPhonepeFromJson(String str) =>
    PickupPhonepe.fromJson(json.decode(str));

String pickupPhonepeToJson(PickupPhonepe data) => json.encode(data.toJson());

class PickupPhonepe {
  final String errCode;
  final String errType;
  final String message;
  final String rideId;
  final String saltKey;
  final String keyIndex;
  final String enviroment;
  final String iosEnvironment;
  final String customersId;
  final String customerEmail;
  final String customerMobile;
  final String merchantId;
  final String amount;
  final String callbackUrl;
  final String token;

  PickupPhonepe(
      {required this.errCode,
      required this.errType,
      required this.message,
      required this.rideId,
      required this.saltKey,
      required this.keyIndex,
      required this.enviroment,
      required this.iosEnvironment,
      required this.customersId,
      required this.customerEmail,
      required this.customerMobile,
      required this.merchantId,
      required this.amount,
      required this.callbackUrl,
      required this.token});

  factory PickupPhonepe.fromJson(Map<String, dynamic> json) => PickupPhonepe(
      errCode: json["err_code"] ?? "",
      errType: json["err_type"] ?? "",
      message: json["message"] ?? "",
      rideId: json["ride_id"].toString() ?? "",
      saltKey: json["salt_key"] ?? "",
      keyIndex: json["key_index"].toString() ?? "",
      enviroment: json["enviroment"] ?? "",
      iosEnvironment: json["ios_environment"] ?? "",
      customersId: json["customers_id"] ?? "",
      customerEmail: json["customer_email"] ?? "",
      customerMobile: json["customer_mobile"] ?? "",
      merchantId: json["merchantID"] ?? "",
      amount: json["amount"] ?? "",
      callbackUrl: json["callbackUrl"] ?? "",
      token: json['access_token'] ?? '');

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "err_type": errType,
        "message": message,
        "ride_id": rideId,
        "salt_key": saltKey,
        "key_index": keyIndex,
        "enviroment": enviroment,
        "ios_environment": iosEnvironment,
        "customers_id": customersId,
        "customer_email": customerEmail,
        "customer_mobile": customerMobile,
        "merchantID": merchantId,
        "amount": amount,
        "callbackUrl": callbackUrl,
        "access_token": token
      };
}
