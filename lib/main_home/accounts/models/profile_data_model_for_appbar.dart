// class CustomerResponseAppBarModel {
//   CustomerResponseAppBarModel({
//     required this.customerDetails,
//   });

//   final CustomerDetailsAppBar customerDetails;

//   factory CustomerResponseAppBarModel.fromMap(Map<String, dynamic> json) {
//     return CustomerResponseAppBarModel(
//       customerDetails: CustomerDetailsAppBar.fromMap(json['customer_details']??{
//         'id': 'G',
//       }),
//     );
//   }
// }

class CustomerResponseAppBarModel {
  CustomerResponseAppBarModel(
      {required this.id,
      required this.customerName,
      required this.email,
      required this.image,
      required this.mobile,
      //required this.mobileVerified,
      //required this.emailVerified,
      required this.accessToken,
      // required this.referralCode,
      //required this.rewardPoints,
      required this.currentWalletAmount,
      required this.isMembershipTaken
      //required this.totalReferrals,
      //required this.totalEarnings,
      // required this.referralNotesObj,
      });

  final String id;
  final String customerName;
  final String email;
  final String mobile;
  final String image;
//  final bool mobileVerified;
  // final bool emailVerified;
  final String accessToken;
  //final String referralCode;
  // final String rewardPoints;
  final String currentWalletAmount;
  final String isMembershipTaken;
  //final int totalReferrals;
//  final int totalEarnings;
  // final ReferralNotes referralNotesObj;

  factory CustomerResponseAppBarModel.fromMap(Map<String, dynamic> json) {
    return CustomerResponseAppBarModel(
        id: json['id'],
        customerName: json['customer_name'],
        email: json['email'],
        mobile: json['mobile'],
        image: json['image'] ?? '',
        // mobileVerified: json['mobile_verified'] == '1',
        // emailVerified: json['email_verified'] == '1',
        accessToken: json['access_token'],
        //referralCode: json['referral_code'],
        //rewardPoints: json['reward_points'],
        currentWalletAmount: json['current_wallet_amount'].toString(),
        isMembershipTaken: json['is_membership_taken'] ?? ''

        // totalReferrals: json['total_referalls'],
        //totalEarnings: json['total_earnings'],
        //referralNotesObj: ReferralNotes.fromMap(json['referral_notes_obj']),
        );
  }
}

// class ReferralNotes {
//   ReferralNotes({
//     required this.referralAmount,
//     required this.signupAmount,
//     required this.minOrderAmount,
//     required this.description,
//     required this.validTill,
//     required this.currentWalletAmount,
//     required this.totalReferalls,
//     required this.totalEarnings,
//     required this.image,
//     required this.iosAppLink,
//   });

//   final String referralAmount;
//   final String signupAmount;
//   final String minOrderAmount;
//   final String description;
//   final String validTill;
//   final String currentWalletAmount;
//   final int totalReferalls;
//   final int totalEarnings;
//   final String image;
//   final String iosAppLink;

//   factory ReferralNotes.fromMap(Map<String, dynamic> json) {
//     return ReferralNotes(
//       referralAmount: json['referral_amount'],
//       signupAmount: json['singup_amount'],
//       minOrderAmount: json['min_order_amount'],
//       description: json['description'],
//       validTill: json['valid_till'],
//       currentWalletAmount: json['current_wallet_amount'],
//       totalReferalls: json['total_referalls'],
//       totalEarnings: json['total_earnings'],
//       image: json['image'],
//       iosAppLink: json['ios_app_link'],
//     );
//   }
//}
