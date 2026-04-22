import 'dart:convert';

CartCountModel cartCountModelFromJson(String str) =>
    CartCountModel.fromJson(json.decode(str));

String cartCountModelToJson(CartCountModel data) => json.encode(data.toJson());

class CartCountModel {
  String subTotal;
  String count;

  CartCountModel({
    required this.subTotal,
    required this.count,
  });

  factory CartCountModel.fromJson(Map<String, dynamic> json) => CartCountModel(
        subTotal: json["sub_total"].toString(),
        count: json["count"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "sub_total": subTotal,
        "count": count,
      };
}
