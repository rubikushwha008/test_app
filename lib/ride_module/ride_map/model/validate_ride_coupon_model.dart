// To parse this JSON data, do
//
//     final validateRideCouponModel = validateRideCouponModelFromJson(jsonString);

import 'dart:convert';

ValidateRideCouponModel validateRideCouponModelFromJson(String str) =>
    ValidateRideCouponModel.fromJson(json.decode(str));

String validateRideCouponModelToJson(ValidateRideCouponModel data) =>
    json.encode(data.toJson());

class ValidateRideCouponModel {
  String errCode;
  String title;
  String message;
  Data? data;

  ValidateRideCouponModel({
    required this.errCode,
    required this.title,
    required this.message,
    this.data,
  });

  factory ValidateRideCouponModel.fromJson(Map<String, dynamic> json) =>
      ValidateRideCouponModel(
        errCode: json["err_code"],
        title: json["title"],
        message: json["message"],
        data: json["data"] != null ? Data.fromJson(json["data"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "title": title,
        "message": message,
        "data": data!.toJson(),
      };
}

class Data {
  String subTotal;
  String couponCode;
  String couponDiscountAmount;
  String couponDiscountType;
  String appliedCouponDiscountAmount;

  Data({
    required this.subTotal,
    required this.couponCode,
    required this.couponDiscountAmount,
    required this.couponDiscountType,
    required this.appliedCouponDiscountAmount,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        subTotal: json["sub_total"].toString(),
        couponCode: json["coupon_code"],
        couponDiscountAmount: json["coupon_discount_amount"].toString(),
        couponDiscountType: json["coupon_discount_type"],
        appliedCouponDiscountAmount:
            json["applied_coupon_discount_amount"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "sub_total": subTotal,
        "coupon_code": couponCode,
        "coupon_discount_amount": couponDiscountAmount,
        "coupon_discount_type": couponDiscountType,
        "applied_coupon_discount_amount": appliedCouponDiscountAmount,
      };
}
