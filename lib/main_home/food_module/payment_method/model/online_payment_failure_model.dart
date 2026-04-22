// To parse this JSON data, do
//
//     final onlinepaymentfailure = onlinepaymentfailureFromJson(jsonString);

import 'dart:convert';

OnlinePaymentFailureModel onlinepaymentfailureFromJson(String str) =>
    OnlinePaymentFailureModel.fromJson(json.decode(str));

String onlinepaymentfailureToJson(OnlinePaymentFailureModel data) =>
    json.encode(data.toJson());

class OnlinePaymentFailureModel {
  String errCode;
  String title;
  String message;

  OnlinePaymentFailureModel({
    required this.errCode,
    required this.title,
    required this.message,
  });

  factory OnlinePaymentFailureModel.fromJson(Map<String, dynamic> json) =>
      OnlinePaymentFailureModel(
        errCode: json["err_code"],
        title: json["title"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "title": title,
        "message": message,
      };
}
