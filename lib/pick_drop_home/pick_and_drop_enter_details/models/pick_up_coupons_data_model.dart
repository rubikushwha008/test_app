// class PickUpCouponDataResponseModel {
//   final List<PickUpCouponDataModel> pickUpCouponDataModel;

//   PickUpCouponDataResponseModel({
//     required this.pickUpCouponDataModel,
//   });

//   factory PickUpCouponDataResponseModel.fromJson(Map<String, dynamic> json) {
//     return PickUpCouponDataResponseModel(
//       pickUpCouponDataModel: (json['data'] as List<dynamic>? ?? [])
//           .map((e) => PickUpCouponDataModel.fromJson(e))
//           .toList(),
//     );
//   }
// }

// class PickUpCouponDataModel {
//   final String id;
//   final String couponCode;
//   final String title;
//   final String citiesIds;
//   final String startDate;
//   final String endDate;
//   final String discountType;
//   final String discountValue;
//   final String maxDiscountValue;
//   final String minimumToApplyDiscount;
//   final String couponUsageType;
//   final String couponUsageAttempts;
//   final String dailyLimit;
//   final String createdAt;
//   final String updatedAt;
//   final String applicableOn;
//   final String status;
//   final String displayEndDate;
//   final String promotionImage;
//   final String promotionImageInMobile;
//   final int bookingsCount;
//   final String description;

//   PickUpCouponDataModel({
//     required this.id,
//     required this.couponCode,
//     required this.title,
//     required this.citiesIds,
//     required this.startDate,
//     required this.endDate,
//     required this.discountType,
//     required this.discountValue,
//     required this.maxDiscountValue,
//     required this.minimumToApplyDiscount,
//     required this.couponUsageType,
//     required this.couponUsageAttempts,
//     required this.dailyLimit,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.applicableOn,
//     required this.status,
//     required this.displayEndDate,
//     required this.promotionImage,
//     required this.promotionImageInMobile,
//     required this.bookingsCount,
//     required this.description,
//   });

//   factory PickUpCouponDataModel.fromJson(Map<String, dynamic> json) {
//     return PickUpCouponDataModel(
//       id: json['id'] ?? '',
//       couponCode: json['coupon_code'] ?? '',
//       title: json['title'] ?? '',
//       citiesIds: json['cities_ids'] ?? '',
//       startDate: json['start_date'] ?? '',
//       endDate: json['end_date'] ?? '',
//       discountType: json['discount_type'] ?? '',
//       discountValue: json['discount_value'] ?? '',
//       maxDiscountValue: json['max_discount_value'] ?? '',
//       minimumToApplyDiscount: json['minimum_to_apply_discount'] ?? '',
//       couponUsageType: json['coupon_usage_type'] ?? '',
//       couponUsageAttempts: json['coupon_usage_attempts'] ?? '',
//       dailyLimit: json['daily_limit'] ?? '',
//       createdAt: json['created_at'] ?? '',
//       updatedAt: json['updated_at'] ?? '',
//       applicableOn: json['applicable_on'] ?? '',
//       status: json['status'] ?? '',
//       displayEndDate: json['display_end_date'] ?? '',
//       promotionImage: json['promotion_image'] ?? '',
//       promotionImageInMobile: json['promotion_image_in_mobile'] ?? '',
//       bookingsCount: json['bookings_count'] ?? 0,
//       description: json['description'] ?? '',
//     );
//   }
// }
