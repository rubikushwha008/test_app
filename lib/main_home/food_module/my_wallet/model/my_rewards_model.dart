// To parse this JSON data, do
//
//     final myWalletModel = myWalletModelFromJson(jsonString);

import 'dart:convert';

MyWalletModel myWalletModelFromJson(String str) =>
    MyWalletModel.fromJson(json.decode(str));

String myWalletModelToJson(MyWalletModel data) => json.encode(data.toJson());

class MyWalletModel {
  String errCode;
  String title;
  String message;
  List<Datum> data;
  String walletBalance;

  MyWalletModel({
    required this.errCode,
    required this.title,
    required this.message,
    required this.data,
    required this.walletBalance,
  });

  factory MyWalletModel.fromJson(Map<String, dynamic> json) => MyWalletModel(
        errCode: json["err_code"] ?? '',
        title: json["title"] ?? '',
        message: json["message"] ?? '',
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
        walletBalance: json["wallet_balance"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "title": title,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "wallet_balance": walletBalance,
      };
}

class Datum {
  String id;
  String customersId;
  String type;
  String? moduleType;
  String amount;
  String comment;
  String createdAt;

  Datum({
    required this.id,
    required this.customersId,
    required this.type,
    required this.moduleType,
    required this.amount,
    required this.comment,
    required this.createdAt,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"] ?? '',
        customersId: json["customers_id"] ?? '',
        type: json["type"] ?? '',
        moduleType: json["module_type"] ?? '',
        amount: json["amount"] ?? '',
        comment: json["comment"] ?? '',
        createdAt: json["created_at"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "customers_id": customersId,
        "type": type,
        "module_type": moduleType,
        "amount": amount,
        "comment": comment,
        "created_at": createdAt,
      };
}
