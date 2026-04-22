// class CustomerDetailsResponseModel {
//   final String errCode;
//   final String title;
//   final String message;
//   final CustomerDetails customerDetails;

//   CustomerDetailsResponseModel({
//     required this.errCode,
//     required this.title,
//     required this.message,
//     required this.customerDetails,
//   });

//   factory CustomerDetailsResponseModel.fromJson(Map<String, dynamic> json) {
//     return CustomerDetailsResponseModel(
//       errCode: json['err_code'],
//       title: json['title']??'NA',
//       message: json['message'] ?? 'NA',
//       customerDetails: CustomerDetails.fromJson(json['customer_details']),
//     );
//   }
// }

// class CustomerDetails {
//   final String id;
//   final String customerName;
//   final String email;
//   final String countriesId;
//   final String mobile;
//   final String alternateMobile;
//   final String mobileVerified;
//   final String emailVerified;
//   final String emailVerificationKey;
//   final String accessToken;
//   final String forgotPasswordVerificationCode;
//   final String passwordLinkExpiryTime;
//   final String referralCode;
//   final String referredByCustomersId;
//   final String dob;
//   final String citiesId;
//   final String pushNotificationKey;
//   final String googleAccountId;
//   final String facebookAccountId;
//   final String appleId;
//   final String createdAt;
//   final String updatedAt;
//   final String status;
//   final String deviceType;
//   final String userDeliveryType;
//   final String plusBenefits;
//   final String subscribeStartDate;
//   final String subscribeEndDate;
//   final String rewardPoints;
//   final String deleteAccount;
//   final String lastLogin;
//   final String promotionWalletAmount;
//   final String currentWalletAmount;
//   final int totalReferrals;
//   final int totalEarnings;
//   final ReferralNotes referralNotesObj;

//   CustomerDetails({
//     required this.id,
//     required this.customerName,
//     required this.email,
//     required this.countriesId,
//     required this.mobile,
//     required this.alternateMobile,
//     required this.mobileVerified,
//     required this.emailVerified,
//     required this.emailVerificationKey,
//     required this.accessToken,
//     required this.forgotPasswordVerificationCode,
//     required this.passwordLinkExpiryTime,
//     required this.referralCode,
//     required this.referredByCustomersId,
//     required this.dob,
//     required this.citiesId,
//     required this.pushNotificationKey,
//     required this.googleAccountId,
//     required this.facebookAccountId,
//     required this.appleId,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.status,
//     required this.deviceType,
//     required this.userDeliveryType,
//     required this.plusBenefits,
//     required this.subscribeStartDate,
//     required this.subscribeEndDate,
//     required this.rewardPoints,
//     required this.deleteAccount,
//     required this.lastLogin,
//     required this.promotionWalletAmount,
//     required this.currentWalletAmount,
//     required this.totalReferrals,
//     required this.totalEarnings,
//     required this.referralNotesObj,
//   });

//   factory CustomerDetails.fromJson(Map<String, dynamic> json) {
//     return CustomerDetails(
//       id: json['id'],
//       customerName: json['customer_name'] ?? 'NA',
//       email: json['email'] ?? 'NA',
//       countriesId: json['countries_id'] ?? 'NA',
//       mobile: json['mobile'] ?? 'NA',
//       alternateMobile: json['alternate_mobile'] ?? 'NA',
//       mobileVerified: json['mobile_verified'] ?? 'NA',
//       emailVerified: json['email_verified'] ?? 'NA',
//       emailVerificationKey: json['email_verification_key'] ?? 'NA',
//       accessToken: json['access_token'] ?? 'NA',
//       forgotPasswordVerificationCode: json['forgot_password_verfication_code'] ?? 'NA',
//       passwordLinkExpiryTime: json['password_link_expiry_time'] ?? 'NA',
//       referralCode: json['referral_code'] ?? 'NA',
//       referredByCustomersId: json['reffered_by_customers_id'] ?? 'NA',
//       dob: json['dob'] ?? 'NA',
//       citiesId: json['cities_id'] ?? 'NA',
//       pushNotificationKey: json['push_notification_key'] ?? 'NA',
//       googleAccountId: json['google_account_id'] ?? 'NA',
//       facebookAccountId: json['facebook_account_id'] ?? 'NA',
//       appleId: json['apple_id'] ?? 'NA',
//       createdAt: json['created_at'] ?? 'NA',
//       updatedAt: json['updated_at'] ?? 'NA',
//       status: json['status'] ?? 'NA',
//       deviceType: json['device_type'] ?? 'NA',
//       userDeliveryType: json['user_delivery_type'] ?? 'NA',
//       plusBenefits: json['plus_benefits'] ?? 'NA',
//       subscribeStartDate: json['subscribe_start_date'] ?? 'NA',
//       subscribeEndDate: json['subscribe_end_date'] ?? 'NA',
//       rewardPoints: json['reward_points'] ?? 'NA',
//       deleteAccount: json['delete_account'] ?? 'NA',
//       lastLogin: json['last_login'] ?? 'NA',
//       promotionWalletAmount: json['promotion_wallet_amount'] ?? 'NA',
//       currentWalletAmount: json['current_wallet_amount'] ?? 'NA',
//       totalReferrals: json['total_referalls'] ?? 'NA',
//       totalEarnings: json['total_earnings'] ?? 'NA',
//       referralNotesObj: ReferralNotes.fromJson(json['referral_notes_obj']),
//     );
//   }
// }

// class ReferralNotes {
//   final String referralAmount;
//   final String signupAmount;
//   final String minOrderAmount;
//   final String description;
//   final String validTill;
//   final int currentWalletAmount;
//   final int totalReferrals;
//   final int totalEarnings;
//   final String image;
//   final String iosAppLink;

//   ReferralNotes({
//     required this.referralAmount,
//     required this.signupAmount,
//     required this.minOrderAmount,
//     required this.description,
//     required this.validTill,
//     required this.currentWalletAmount,
//     required this.totalReferrals,
//     required this.totalEarnings,
//     required this.image,
//     required this.iosAppLink,
//   });

//   factory ReferralNotes.fromJson(Map<String, dynamic> json) {
//     return ReferralNotes(
//       referralAmount: json['referral_amount'] ?? 'NA',
//       signupAmount: json['singup_amount'] ?? 'NA',
//       minOrderAmount: json['min_order_amount'] ?? 'NA',
//       description: json['description'] ?? 'NA',
//       validTill: json['valid_till'] ?? 'NA',
//       currentWalletAmount: json['current_wallet_amount'] ?? 'NA',
//       totalReferrals: json['total_referalls'] ?? 'NA',
//       totalEarnings: json['total_earnings'] ?? 'NA',
//       image: json['image'] ?? 'NA',
//       iosAppLink: json['ios_app_link'] ?? 'NA',
//     );
//   }
// }
