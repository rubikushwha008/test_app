


class LogingDataResponse {
  final String errCode;
  final String message;
  final String type;
  final String otp;
 // final UserDetails? userDetails;

  LogingDataResponse({
    required this.errCode,
    required this.message,
    required this.type,
    required this.otp,
    //this.userDetails,
  });

  factory LogingDataResponse.fromJson(Map<String, dynamic> json) {
    return LogingDataResponse(
      errCode: json['err_code'],
      message: json['message'],
      type: json['type'],
      otp: json['otp'] != null? json['otp'].toString():'',
      // userDetails: json.containsKey('user_details')
      //     ? UserDetails.fromJson(json['user_details'])
      //     : null,
    );
  }
}




class UserDetails {
  final String customerName;
  final String email;
  final String countriesId;
  final String mobile;
  final String alternateMobile;
  final String mobileVerified;
  final String accessToken;
  final String referralCode;
  final String referredByCustomersId;
  final String dob;
  final String citiesId;
  final String googleAccountId;
  final String facebookAccountId;
  final String appleId;
  final String deviceType;
  final String userDeliveryType;
  final String deleteAccount;
  final String aadharCardFront;
  final String aadharCardBack;
  final String panCardFront;
  final String panCardBack;
  final String drivingFront;
  final String drivingBack;
  final String profileImage;
  final CountriesDetails countriesDetails;

  UserDetails({
    required this.customerName,
    required this.email,
    required this.countriesId,
    required this.mobile,
    required this.alternateMobile,
    required this.mobileVerified,
    required this.accessToken,
    required this.referralCode,
    required this.referredByCustomersId,
    required this.dob,
    required this.citiesId,
    required this.googleAccountId,
    required this.facebookAccountId,
    required this.appleId,
    required this.deviceType,
    required this.userDeliveryType,
    required this.deleteAccount,
    required this.aadharCardFront,
    required this.aadharCardBack,
    required this.panCardFront,
    required this.panCardBack,
    required this.drivingFront,
    required this.drivingBack,
    required this.profileImage,
    required this.countriesDetails,
  });

  factory UserDetails.fromJson(Map<String, dynamic> json) {
    return UserDetails(
      customerName: json['customer_name'],
      email: json['email'],
      countriesId: json['countries_id'],
      mobile: json['mobile'],
      alternateMobile: json['alternate_mobile'],
      mobileVerified: json['mobile_verified'],
      accessToken: json['access_token'],
      referralCode: json['referral_code'],
      referredByCustomersId: json['referred_by_customers_id'],
      dob: json['dob'],
      citiesId: json['cities_id'],
      googleAccountId: json['google_account_id'],
      facebookAccountId: json['facebook_account_id'],
      appleId: json['apple_id'],
      deviceType: json['device_type'],
      userDeliveryType: json['user_delivery_type'],
      deleteAccount: json['delete_account'],
      aadharCardFront: json['aadhar_card_front'],
      aadharCardBack: json['aadhar_card_back'],
      panCardFront: json['pan_card_front'],
      panCardBack: json['pan_card_back'],
      drivingFront: json['driving_front'],
      drivingBack: json['driving_back'],
      profileImage: json['profile_image'],
      countriesDetails: CountriesDetails.fromJson(json['countries_details']),
    );
  }
}

class CountriesDetails {
  final String id;
  final String name;
  final String flagUrl;
  final String symbol;
  final String countrycode;
  final String currency;
  final String createdAt;
  final String updatedAt;
  final String status;

  CountriesDetails({
    required this.id,
    required this.name,
    required this.flagUrl,
    required this.symbol,
    required this.countrycode,
    required this.currency,
    required this.createdAt,
    required this.updatedAt,
    required this.status,
  });

  factory CountriesDetails.fromJson(Map<String, dynamic> json) {
    return CountriesDetails(
      id: json['id'],
      name: json['name'],
      flagUrl: json['flag_url'],
      symbol: json['symbol'],
      countrycode: json['country_code'],
      currency: json['currency'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      status: json['status'],
    );
  }
}


