// To parse this JSON data, do
//
//     final subscriptionListModel = subscriptionListModelFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

SubscriptionListModel subscriptionListModelFromJson(String str) =>
    SubscriptionListModel.fromJson(json.decode(str));

String subscriptionListModelToJson(SubscriptionListModel data) =>
    json.encode(data.toJson());

class SubscriptionListModel {
  String errCode;
  String message;
  List<SubscriptionData> data;

  SubscriptionListModel({
    required this.errCode,
    required this.message,
    required this.data,
  });

  factory SubscriptionListModel.fromJson(Map<String, dynamic> json) =>
      SubscriptionListModel(
        errCode: json["err_code"] ?? '',
        message: json["message"] ?? '',
        data: List<SubscriptionData>.from(
            json["data"].map((x) => SubscriptionData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class SubscriptionData {
  String id;
  String title;
  String validity;
  String description;
  String price;
  String minimumOrderAmount;
  String freeDeliveries;
  String freeDeliveryRadius;
  String specialTitle;
  String specialDescription;
  String createdAt;
  String updatedAt;
  String status;
  String validityInMonths;

  SubscriptionData({
    required this.id,
    required this.title,
    required this.validity,
    required this.description,
    required this.price,
    required this.minimumOrderAmount,
    required this.freeDeliveries,
    required this.freeDeliveryRadius,
    required this.specialTitle,
    required this.specialDescription,
    required this.createdAt,
    required this.updatedAt,
    required this.status,
    required this.validityInMonths,
  });

  factory SubscriptionData.fromJson(Map<String, dynamic> json) =>
      SubscriptionData(
        id: json["id"] ?? '',
        title: json["title"] ?? '',
        validity: json["validity"] ?? '',
        description: json["description"] ?? '',
        price: json["price"] ?? '',
        minimumOrderAmount: json["minimum_order_amount"] ?? '',
        freeDeliveries: json["free_deliveries"] ?? '',
        freeDeliveryRadius: json["free_delivery_radius"] ?? '',
        specialTitle: json["special_title"] ?? '',
        specialDescription: json["special_description"] ?? '',
        createdAt: json["created_at"] ?? '',
        updatedAt: json["updated_at"] ?? '',
        status: json["status"] ?? '',
        validityInMonths: json["validity_in_months"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "validity": validity,
        "description": description,
        "price": price,
        "minimum_order_amount": minimumOrderAmount,
        "free_deliveries": freeDeliveries,
        "free_delivery_radius": freeDeliveryRadius,
        "special_title": specialTitle,
        "special_description": specialDescription,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "status": status,
        "validity_in_months": validityInMonths,
      };
}
