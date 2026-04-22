// To parse this JSON data, do
//
//     final invaliProceedPayModel = invaliProceedPayModelFromJson(jsonString);

import 'dart:convert';

InvaliProceedPayModel invaliProceedPayModelFromJson(String str) =>
    InvaliProceedPayModel.fromJson(json.decode(str));

String invaliProceedPayModelToJson(InvaliProceedPayModel data) =>
    json.encode(data.toJson());

class InvaliProceedPayModel {
  String errCode;
  String title;
  String message;

  InvaliProceedPayModel({
    required this.errCode,
    required this.title,
    required this.message,
  });

  factory InvaliProceedPayModel.fromJson(Map<String, dynamic> json) =>
      InvaliProceedPayModel(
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
