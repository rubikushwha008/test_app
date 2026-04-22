// To parse this JSON data, do
//
//     final homePageSupportModel = homePageSupportModelFromJson(jsonString);

import 'dart:convert';

HomePageSupportModel homePageSupportModelFromJson(String str) =>
    HomePageSupportModel.fromJson(json.decode(str));

String homePageSupportModelToJson(HomePageSupportModel data) =>
    json.encode(data.toJson());

class HomePageSupportModel {
  final String errCode;
  final HomePageData data;

  HomePageSupportModel({
    required this.errCode,
    required this.data,
  });

  factory HomePageSupportModel.fromJson(Map<String, dynamic> json) =>
      HomePageSupportModel(
        errCode: json["err_code"] ?? "",
        data: HomePageData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "data": data.toJson(),
      };
}

class HomePageData {
  final String contactNumber;
  final String whatsappContactNumber;

  HomePageData({
    required this.contactNumber,
    required this.whatsappContactNumber,
  });

  factory HomePageData.fromJson(Map<String, dynamic> json) => HomePageData(
        contactNumber: json["contact_number"] ?? "",
        whatsappContactNumber: json["whatsapp_contact_number"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "contact_number": contactNumber,
        "whatsapp_contact_number": whatsappContactNumber,
      };
}
