import 'dart:convert';

RazorpaySuccessModel razorpaySuccessModelFromJson(String str) =>
    RazorpaySuccessModel.fromJson(json.decode(str));

String razorpaySuccessModelToJson(RazorpaySuccessModel data) =>
    json.encode(data.toJson());

class RazorpaySuccessModel {
  String? errCode;
  String? title;
  String? message;
  String? discountTotal;
  String? arriveTime;
  String? minDeliveryTime;
  String? rewardPoints;

  RazorpaySuccessModel({
    required this.errCode,
    required this.title,
    required this.message,
    required this.discountTotal,
    required this.arriveTime,
    required this.minDeliveryTime,
    required this.rewardPoints,
  });

  factory RazorpaySuccessModel.fromJson(Map<String, dynamic> json) =>
      RazorpaySuccessModel(
        errCode: json["err_code"].toString() ?? "",
        title: json["title"].toString() ?? "",
        message: json["message"].toString() ?? "",
        discountTotal: json["discount_total"].toString() ?? "",
        arriveTime: json["arriveTime"].toString() ?? "",
        minDeliveryTime: json["min_delivery_time"].toString() ?? "",
        rewardPoints: json["reward_points"].toString() ?? "",
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "title": title,
        "message": message,
        "discount_total": discountTotal,
        "arriveTime": arriveTime,
        "min_delivery_time": minDeliveryTime,
        "reward_points": rewardPoints,
      };
}
