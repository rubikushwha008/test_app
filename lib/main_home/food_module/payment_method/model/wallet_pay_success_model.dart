// To parse this JSON data, do
//
//     final walletpaymentsuccessModel = walletpaymentsuccessModelFromJson(jsonString);

import 'dart:convert';

WalletpaymentsuccessModel walletpaymentsuccessModelFromJson(String str) =>
    WalletpaymentsuccessModel.fromJson(json.decode(str));

String walletpaymentsuccessModelToJson(WalletpaymentsuccessModel data) =>
    json.encode(data.toJson());

class WalletpaymentsuccessModel {
  String errCode;
  String title;
  String message;
  String? refId;
  String? discountTotal;
  String? arriveTime;
  String? minDeliveryTime;
  String? rewardPoints;
  String? paymentGatewayWebUrl;
  String? totalPaid;

  WalletpaymentsuccessModel({
    required this.errCode,
    required this.title,
    required this.message,
    required this.refId,
    required this.discountTotal,
    required this.arriveTime,
    required this.minDeliveryTime,
    required this.rewardPoints,
    required this.paymentGatewayWebUrl,
    required this.totalPaid,
  });

  factory WalletpaymentsuccessModel.fromJson(Map<String, dynamic> json) =>
      WalletpaymentsuccessModel(
        errCode: json["err_code"],
        title: json["title"],
        message: json["message"],
        refId: json["ref_id"].toString(),
        discountTotal: json["discount_total"].toString(),
        arriveTime: json["arriveTime"].toString(),
        minDeliveryTime: json["min_delivery_time"].toString(),
        rewardPoints: json["reward_points"].toString(),
        paymentGatewayWebUrl: json["payment_gateway_web_url"].toString(),
        totalPaid: json["total_paid"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "title": title,
        "message": message,
        "ref_id": refId,
        "discount_total": discountTotal,
        "arriveTime": arriveTime,
        "min_delivery_time": minDeliveryTime,
        "reward_points": rewardPoints,
        "payment_gateway_web_url": paymentGatewayWebUrl,
        "total_paid": totalPaid,
      };
}
