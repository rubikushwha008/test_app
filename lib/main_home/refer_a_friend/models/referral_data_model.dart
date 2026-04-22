// To parse this JSON data, do
//
//     final referralsDataModel = referralsDataModelFromJson(jsonString);

import 'dart:convert';

ReferralsDataModel referralsDataModelFromJson(String str) =>
    ReferralsDataModel.fromJson(json.decode(str));

String referralsDataModelToJson(ReferralsDataModel data) =>
    json.encode(data.toJson());

class ReferralsDataModel {
  String errCode;
  String title;
  String message;
  Data data;

  ReferralsDataModel({
    required this.errCode,
    required this.title,
    required this.message,
    required this.data,
  });

  factory ReferralsDataModel.fromJson(Map<String, dynamic> json) =>
      ReferralsDataModel(
        errCode: json["err_code"] ?? "",
        title: json["title"] ?? "",
        message: json["message"] ?? "",
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "title": title,
        "message": message,
        "data": data.toJson(),
      };
}

class Data {
  String referralAmount;
  String singupAmount;
  String minOrderAmount;
  String description;
  String validTill;
  List<ReferallsResult> referallsResults;
  dynamic currentWalletAmount;
  int totalReferalls;
  int totalEarnings;
  String image;
  String iosAppLink;
  String referralCode;

  Data({
    required this.referralAmount,
    required this.singupAmount,
    required this.minOrderAmount,
    required this.description,
    required this.validTill,
    required this.referallsResults,
    required this.currentWalletAmount,
    required this.totalReferalls,
    required this.totalEarnings,
    required this.image,
    required this.iosAppLink,
    required this.referralCode,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        referralAmount: json["referral_amount"] ?? "",
        singupAmount: json["singup_amount"] ?? "",
        minOrderAmount: json["min_order_amount"] ?? "",
        description: json["description"] ?? "",
        validTill: json["valid_till"] ?? "",
        referallsResults: json["referalls_results"] != null
            ? List<ReferallsResult>.from(json["referalls_results"]
                .map((x) => ReferallsResult.fromJson(x)))
            : [],
        currentWalletAmount: json["current_wallet_amount"].toString(),
        totalReferalls: int.parse(json["total_referalls"].toString()),
        totalEarnings: int.parse(json["total_earnings"].toString()),
        image: json["image"] ?? "",
        iosAppLink: json["ios_app_link"] ?? "",
        referralCode: json["referral_code"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "referral_amount": referralAmount,
        "singup_amount": singupAmount,
        "min_order_amount": minOrderAmount,
        "description": description,
        "valid_till": validTill,
        "referalls_results":
            List<dynamic>.from(referallsResults.map((x) => x.toJson())),
        "current_wallet_amount": currentWalletAmount,
        "total_referalls": totalReferalls,
        "total_earnings": totalEarnings,
        "image": image,
        "ios_app_link": iosAppLink,
        "referral_code": referralCode,
      };
}

class ReferallsResult {
  String id;
  String? customerName;
  String createdAt;
  String? type;
  String customersId;
  String comment;

  ReferallsResult(
      {required this.id,
      required this.customerName,
      required this.createdAt,
      required this.type,
      required this.customersId,
      required this.comment});

  factory ReferallsResult.fromJson(Map<String, dynamic> json) =>
      ReferallsResult(
          id: json["id"] ?? "",
          customerName: json["customer_name"] ?? "",
          createdAt: json["created_at"] ?? "",
          type: json["type"] ?? "",
          customersId: json['customers_id'] ?? '',
          comment: json['comment'] ?? '');

  Map<String, dynamic> toJson() => {
        "id": id,
        "customer_name": customerName,
        "created_at": createdAt,
        "type": type,
        'customers_id': customersId,
        'comment': comment
      };
}
