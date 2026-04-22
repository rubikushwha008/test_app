// To parse this JSON data, do
//
//     final rideCouponModel = rideCouponModelFromJson(jsonString);

import 'dart:convert';

List<RideCouponModel> rideCouponModelFromJson(String str) =>
    List<RideCouponModel>.from(
        json.decode(str).map((x) => RideCouponModel.fromJson(x)));

String rideCouponModelToJson(List<RideCouponModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class RideCouponModel {
  String id;
  String couponCode;
  String title;
  String citiesIds;
  DateTime startDate;
  DateTime endDate;
  String discountType;
  String discountValue;
  String maxDiscountValue;
  String minimumToApplyDiscount;
  String couponUsageType;
  String couponUsageAttempts;
  String dailyLimit;
  String createdAt;
  String updatedAt;
  String applicableOn;
  String status;
  String displayEndDate;
  String promotionImage;
  String promotionImageInMobile;
  int bookingsCount;
  String description;

  RideCouponModel({
    required this.id,
    required this.couponCode,
    required this.title,
    required this.citiesIds,
    required this.startDate,
    required this.endDate,
    required this.discountType,
    required this.discountValue,
    required this.maxDiscountValue,
    required this.minimumToApplyDiscount,
    required this.couponUsageType,
    required this.couponUsageAttempts,
    required this.dailyLimit,
    required this.createdAt,
    required this.updatedAt,
    required this.applicableOn,
    required this.status,
    required this.displayEndDate,
    required this.promotionImage,
    required this.promotionImageInMobile,
    required this.bookingsCount,
    required this.description,
  });

  factory RideCouponModel.fromJson(Map<String, dynamic> json) =>
      RideCouponModel(
        id: json["id"],
        couponCode: json["coupon_code"],
        title: json["title"],
        citiesIds: json["cities_ids"],
        startDate: DateTime.parse(json["start_date"]),
        endDate: DateTime.parse(json["end_date"]),
        discountType: json["discount_type"],
        discountValue: json["discount_value"],
        maxDiscountValue: json["max_discount_value"],
        minimumToApplyDiscount: json["minimum_to_apply_discount"],
        couponUsageType: json["coupon_usage_type"],
        couponUsageAttempts: json["coupon_usage_attempts"],
        dailyLimit: json["daily_limit"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        applicableOn: json["applicable_on"],
        status: json["status"],
        displayEndDate: json["display_end_date"],
        promotionImage: json["promotion_image"],
        promotionImageInMobile: json["promotion_image_in_mobile"],
        bookingsCount: json["bookings_count"],
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "coupon_code": couponCode,
        "title": title,
        "cities_ids": citiesIds,
        "start_date":
            "${startDate.year.toString().padLeft(4, '0')}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}",
        "end_date":
            "${endDate.year.toString().padLeft(4, '0')}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}",
        "discount_type": discountType,
        "discount_value": discountValue,
        "max_discount_value": maxDiscountValue,
        "minimum_to_apply_discount": minimumToApplyDiscount,
        "coupon_usage_type": couponUsageType,
        "coupon_usage_attempts": couponUsageAttempts,
        "daily_limit": dailyLimit,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "applicable_on": applicableOn,
        "status": status,
        "display_end_date": displayEndDate,
        "promotion_image": promotionImage,
        "promotion_image_in_mobile": promotionImageInMobile,
        "bookings_count": bookingsCount,
        "description": description,
      };
}
