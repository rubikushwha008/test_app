import 'dart:convert';

UpdateCartResponseModel updateCartResponseModelFromJson(String str) =>
    UpdateCartResponseModel.fromJson(json.decode(str));

String updateCartResponseModelToJson(UpdateCartResponseModel data) =>
    json.encode(data.toJson());

class UpdateCartResponseModel {
  String errCode;
  String title;
  String message;

  UpdateCartResponseModel({
    required this.errCode,
    required this.title,
    required this.message,
  });

  factory UpdateCartResponseModel.fromJson(Map<String, dynamic> json) =>
      UpdateCartResponseModel(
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
