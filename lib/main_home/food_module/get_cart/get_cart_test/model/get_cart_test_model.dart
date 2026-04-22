import 'dart:convert';
import 'package:willcartfood/main_home/food_module/get_cart/model/cart_data_model.dart';

GetCartTestModel getCartModelFromJson(String str) =>
    GetCartTestModel.fromJson(json.decode(str));

String getCartModelToJson(GetCartTestModel data) => json.encode(data.toJson());

class GetCartTestModel {
  String errCode;
  String title;
  String message;
  String sessCartId;
  GetCartData? data;
  GetCartTestModel({
    required this.errCode,
    required this.title,
    required this.message,
    required this.sessCartId,
    required this.data,
  });

  factory GetCartTestModel.fromJson(Map<String, dynamic> json) =>
      GetCartTestModel(
        errCode: json["err_code"] ?? "",
        title: json["title"] ?? "",
        message: json["message"] ?? "",
        sessCartId: json["sess_cart_id"] ?? "",
        data: json['data'] != null ? GetCartData.fromJson(json['data']) : null,
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "title": title,
        "message": message,
        "sess_cart_id": sessCartId,
        "data": data!.toJson(),
      };
}
