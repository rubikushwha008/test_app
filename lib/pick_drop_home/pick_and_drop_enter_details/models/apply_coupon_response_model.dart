class CouponResponseModel {
  String message;
  final CouponDataModel data;

  CouponResponseModel({
    required this.message,
    required this.data,
  });

  factory CouponResponseModel.fromJson(Map<String, dynamic> json) {
    return CouponResponseModel(
      message: json['message'] ?? '',
      data: CouponDataModel.fromJson(json['data'] ?? {}),
    );
  }
}

class CouponDataModel {
  final String subTotal;
  final String couponCode;
  final String couponDiscountAmount;
  final String couponDiscountType;
  final String appliedCouponDiscountAmount;

  CouponDataModel({
    required this.subTotal,
    required this.couponCode,
    required this.couponDiscountAmount,
    required this.couponDiscountType,
    required this.appliedCouponDiscountAmount,
  });

  factory CouponDataModel.fromJson(Map<String, dynamic> json) {
    return CouponDataModel(
      subTotal: json['sub_total'].toString(),
      couponCode: json['coupon_code'] ?? '',
      couponDiscountAmount: json['coupon_discount_amount'].toString(),
      couponDiscountType: json['coupon_discount_type'] ?? '',
      appliedCouponDiscountAmount:
          json['applied_coupon_discount_amount'].toString(),
    );
  }
}
