import 'dart:convert';

RestaurantCoupons restaurantCouponsFromJson(String str) =>
    RestaurantCoupons.fromJson(json.decode(str));

String restaurantCouponsToJson(RestaurantCoupons data) =>
    json.encode(data.toJson());

class RestaurantCoupons {
  String errCode;
  String message;
  List<Datum> data;

  RestaurantCoupons({
    required this.errCode,
    required this.message,
    required this.data,
  });

  factory RestaurantCoupons.fromJson(Map<String, dynamic> json) =>
      RestaurantCoupons(
        errCode: json["err_code"],
        message: json["message"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  String id;
  String couponCode;
  String applyForInstaStore;
  String displayInMobileHomepage;
  String title;
  String description;
  DateTime startDate;
  DateTime endDate;
  String maxDiscountValue;
  String minimumToApplyDiscount;
  String couponUsageAttempts;
  String dailyLimit;
  String promotionImage;
  String promotionImageInMobile;
  String termsAndConditions;
  String displayEndDate;
  int bookingsCount;

  Datum({
    required this.id,
    required this.couponCode,
    required this.applyForInstaStore,
    required this.displayInMobileHomepage,
    required this.title,
    required this.description,
    required this.startDate,
    required this.endDate,
    required this.maxDiscountValue,
    required this.minimumToApplyDiscount,
    required this.couponUsageAttempts,
    required this.dailyLimit,
    required this.promotionImage,
    required this.promotionImageInMobile,
    required this.termsAndConditions,
    required this.displayEndDate,
    required this.bookingsCount,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        couponCode: json["coupon_code"],
        applyForInstaStore: json["apply_for_insta_store"],
        displayInMobileHomepage: json["display_in_mobile_homepage"],
        title: json["title"],
        description: json["description"],
        startDate: DateTime.parse(json["start_date"]),
        endDate: DateTime.parse(json["end_date"]),
        maxDiscountValue: json["max_discount_value"],
        minimumToApplyDiscount: json["minimum_to_apply_discount"],
        couponUsageAttempts: json["coupon_usage_attempts"],
        dailyLimit: json["daily_limit"],
        promotionImage: json["promotion_image"],
        promotionImageInMobile: json["promotion_image_in_mobile"],
        termsAndConditions: json["terms_and_conditions"],
        displayEndDate: json["display_end_date"],
        bookingsCount: json["bookings_count"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "coupon_code": couponCode,
        "apply_for_insta_store": applyForInstaStore,
        "display_in_mobile_homepage": displayInMobileHomepage,
        "title": title,
        "description": description,
        "start_date":
            "${startDate.year.toString().padLeft(4, '0')}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}",
        "end_date":
            "${endDate.year.toString().padLeft(4, '0')}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}",
        "max_discount_value": maxDiscountValue,
        "minimum_to_apply_discount": minimumToApplyDiscount,
        "coupon_usage_attempts": couponUsageAttempts,
        "daily_limit": dailyLimit,
        "promotion_image": promotionImage,
        "promotion_image_in_mobile": promotionImageInMobile,
        "terms_and_conditions": termsAndConditions,
        "display_end_date": displayEndDate,
        "bookings_count": bookingsCount,
      };
}
