// To parse this JSON data, do
//
//     final membershipBannerModel = membershipBannerModelFromJson(jsonString);

import 'dart:convert';

MembershipBannerModel membershipBannerModelFromJson(String str) =>
    MembershipBannerModel.fromJson(json.decode(str));

String membershipBannerModelToJson(MembershipBannerModel data) =>
    json.encode(data.toJson());

class MembershipBannerModel {
  String errCode;
  String message;
  MemberBanner data;

  MembershipBannerModel({
    required this.errCode,
    required this.message,
    required this.data,
  });

  factory MembershipBannerModel.fromJson(Map<String, dynamic> json) =>
      MembershipBannerModel(
        errCode: json["err_code"] ?? "",
        message: json["message"] ?? "",
        data: json["data"] == null
            ? MemberBanner(
                id: '',
                title: '',
                validity: '',
                description: '',
                price: '',
                minimumOrderAmount: '',
                freeDeliveries: '',
                freeDeliveryRadius: '',
                specialTitle: '',
                specialDescription: '',
                createdAt: '',
                updatedAt: '',
                status: '',
                isMembership: false,
                image: '')
            : MemberBanner.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "message": message,
        "data": data.toJson(),
      };
}

class MemberBanner {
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
  bool isMembership;
  String image;

  MemberBanner({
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
    required this.isMembership,
    required this.image,
  });

  factory MemberBanner.fromJson(Map<String, dynamic> json) => MemberBanner(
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
        isMembership: json["is_membership"] ?? false,
        image: json["image"] ?? "",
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
        "is_membership": isMembership,
        "image": image,
      };
}
