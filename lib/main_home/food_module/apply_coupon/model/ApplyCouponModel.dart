class ApplyCouponModel {
  ApplyCouponModel({
    required this.errCode,
    required this.message,
    required this.data,
  });
  late final String errCode;
  late final String message;
  late final List<Data> data;

  ApplyCouponModel.fromJson(Map<String, dynamic> json) {
    errCode = json['err_code'];
    message = json['message'];
    data = List.from(json['data']).map((e) => Data.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['err_code'] = errCode;
    _data['message'] = message;
    _data['data'] = data.map((e) => e.toJson()).toList();
    return _data;
  }
}

class Data {
  Data({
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
  late final String id;
  late final String couponCode;
  late final String applyForInstaStore;
  late final String displayInMobileHomepage;
  late final String title;
  late final String description;
  late final String startDate;
  late final String endDate;
  late final String maxDiscountValue;
  late final String minimumToApplyDiscount;
  late final String couponUsageAttempts;
  late final String dailyLimit;
  late final String promotionImage;
  late final String promotionImageInMobile;
  late final String termsAndConditions;
  late final String displayEndDate;
  late final int bookingsCount;

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    couponCode = json['coupon_code'];
    applyForInstaStore = json['apply_for_insta_store'];
    displayInMobileHomepage = json['display_in_mobile_homepage'];
    title = json['title'];
    description = json['description'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    maxDiscountValue = json['max_discount_value'];
    minimumToApplyDiscount = json['minimum_to_apply_discount'];
    couponUsageAttempts = json['coupon_usage_attempts'];
    dailyLimit = json['daily_limit'];
    promotionImage = json['promotion_image'];
    promotionImageInMobile = json['promotion_image_in_mobile'];
    termsAndConditions = json['terms_and_conditions'];
    displayEndDate = json['display_end_date'];
    bookingsCount = json['bookings_count'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['coupon_code'] = couponCode;
    _data['apply_for_insta_store'] = applyForInstaStore;
    _data['display_in_mobile_homepage'] = displayInMobileHomepage;
    _data['title'] = title;
    _data['description'] = description;
    _data['start_date'] = startDate;
    _data['end_date'] = endDate;
    _data['max_discount_value'] = maxDiscountValue;
    _data['minimum_to_apply_discount'] = minimumToApplyDiscount;
    _data['coupon_usage_attempts'] = couponUsageAttempts;
    _data['daily_limit'] = dailyLimit;
    _data['promotion_image'] = promotionImage;
    _data['promotion_image_in_mobile'] = promotionImageInMobile;
    _data['terms_and_conditions'] = termsAndConditions;
    _data['display_end_date'] = displayEndDate;
    _data['bookings_count'] = bookingsCount;
    return _data;
  }
}
