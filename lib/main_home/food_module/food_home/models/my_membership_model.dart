// To parse this JSON data, do
//
//     final myMembershipModel = myMembershipModelFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

MyMembershipModel myMembershipModelFromJson(String str) =>
    MyMembershipModel.fromJson(json.decode(str));

String myMembershipModelToJson(MyMembershipModel data) =>
    json.encode(data.toJson());

class MyMembershipModel {
  final String errCode;
  final String message;
  final MembershipData data;

  MyMembershipModel({
    required this.errCode,
    required this.message,
    required this.data,
  });

  factory MyMembershipModel.fromJson(Map<String, dynamic> json) =>
      MyMembershipModel(
        errCode: json["err_code"],
        message: json["message"],
        data: MembershipData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "message": message,
        "data": data.toJson(),
      };
}

class MembershipData {
  final String id;
  final String expiryDate;
  final String refId;
  final String customersId;
  final String amount;
  final String paymentGateway;
  final String membershipPlansId;
  final String createdAt;
  final String updatedAt;
  final String status;
  final String paymentStatus;
  final String type;
  final Membershipdetails membershipdetails;
  final String isMembership;

  MembershipData(
      {required this.id,
      required this.expiryDate,
      required this.refId,
      required this.customersId,
      required this.amount,
      required this.paymentGateway,
      required this.membershipPlansId,
      required this.createdAt,
      required this.updatedAt,
      required this.status,
      required this.paymentStatus,
      required this.type,
      required this.membershipdetails,
      required this.isMembership});

  factory MembershipData.fromJson(Map<String, dynamic> json) => MembershipData(
      id: json["id"] ?? "",
      expiryDate: json['expiry_date'] ?? "",
      refId: json["ref_id"] ?? "",
      customersId: json["customers_id"] ?? "",
      amount: json["amount"] ?? "",
      paymentGateway: json["payment_gateway"] ?? "",
      membershipPlansId: json["membership_plans_id"] ?? "",
      createdAt: json["created_at"] ?? "",
      updatedAt: json["updated_at"] ?? "",
      status: json["status"] ?? "",
      paymentStatus: json["payment_status"] ?? "",
      type: json['type'] ?? '',
      membershipdetails: Membershipdetails.fromJson(json["membershipdetails"]),
      isMembership: json['is_membership'] ?? '');

  Map<String, dynamic> toJson() => {
        "id": id,
        'expiry_date': expiryDate,
        "ref_id": refId,
        "customers_id": customersId,
        "amount": amount,
        "payment_gateway": paymentGateway,
        "membership_plans_id": membershipPlansId,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "status": status,
        "payment_status": paymentStatus,
        'type': type,
        "membershipdetails": membershipdetails.toJson(),
        "is_membership": isMembership
      };
}

class Membershipdetails {
  final String id;
  final String title;
  final String validity;
  final String description;
  final String price;
  final String minimumOrderAmount;
  final String freeDeliveries;
  final String freeDeliveryRadius;
  final String specialTitle;
  final String specialDescription;
  final String createdAt;
  final String updatedAt;
  final String status;

  Membershipdetails({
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
  });

  factory Membershipdetails.fromJson(Map<String, dynamic> json) =>
      Membershipdetails(
        id: json["id"] ?? "",
        title: json["title"] ?? "",
        validity: json["validity"] ?? "",
        description: json["description"] ?? "",
        price: json["price"] ?? "",
        minimumOrderAmount: json["minimum_order_amount"] ?? "",
        freeDeliveries: json["free_deliveries"] ?? "",
        freeDeliveryRadius: json["free_delivery_radius"] ?? "",
        specialTitle: json["special_title"] ?? "",
        specialDescription: json["special_description"] ?? "",
        createdAt: json["created_at"] ?? "",
        updatedAt: json["updated_at"] ?? "",
        status: json["status"] ?? "",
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
      };
}
