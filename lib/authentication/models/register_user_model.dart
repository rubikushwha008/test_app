import 'dart:convert';



class RegisterUserModel {
  final String customerCame;
  final String email;
  final String mobileNumber;
  final String? referralCode;
  final int? id;
  RegisterUserModel({
    required this.customerCame,
    required this.email,
    required this.mobileNumber,
    this.referralCode,
    this.id,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customer_name': customerCame,
      'email': email,
      'mobile': mobileNumber,
      'referral_code': referralCode,
      'id': id,
    };
  }

  String toJson() => json.encode(toMap());
}
