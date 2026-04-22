import 'dart:convert';

AddToCartInvalid addToCartInvalidFromJson(String str) =>
    AddToCartInvalid.fromJson(json.decode(str));

String addToCartInvalidToJson(AddToCartInvalid data) =>
    json.encode(data.toJson());

class AddToCartInvalid {
  String errCode;
  String errType;
  String title;
  String message;
  String sessCartId;

  AddToCartInvalid({
    required this.errCode,
    required this.errType,
    required this.title,
    required this.message,
    required this.sessCartId,
  });

  factory AddToCartInvalid.fromJson(Map<String, dynamic> json) =>
      AddToCartInvalid(
        errCode: json["err_code"],
        errType: json["err_type"],
        title: json["title"],
        message: json["message"],
        sessCartId: json["sess_cart_id"],
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "err_type": errType,
        "title": title,
        "message": message,
        "sess_cart_id": sessCartId,
      };
}
