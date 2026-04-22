import 'dart:convert';

RazorpayFailModel razorpayFailModelFromJson(String str) =>
    RazorpayFailModel.fromJson(json.decode(str));

String razorpayFailModelToJson(RazorpayFailModel data) =>
    json.encode(data.toJson());

class RazorpayFailModel {
  String errCode;
  String title;
  String message;

  RazorpayFailModel({
    required this.errCode,
    required this.title,
    required this.message,
  });

  factory RazorpayFailModel.fromJson(Map<String, dynamic> json) =>
      RazorpayFailModel(
        errCode: json["err_code"],
        title: json["title"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "title": title,
        "message": message,
      };
}
