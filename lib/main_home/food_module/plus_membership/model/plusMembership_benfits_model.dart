import 'dart:convert';

PlusMembershipBenfitsModel plusMembershipBenfitsModelFromJson(String str) =>
    PlusMembershipBenfitsModel.fromJson(json.decode(str));

String plusMembershipBenfitsModelToJson(PlusMembershipBenfitsModel data) =>
    json.encode(data.toJson());

class PlusMembershipBenfitsModel {
  String id;
  String image;
  String title;
  String description;
  String createdAt;
  String updatedAt;
  String displayOrder;
  String status;

  PlusMembershipBenfitsModel({
    required this.id,
    required this.image,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
    required this.displayOrder,
    required this.status,
  });

  factory PlusMembershipBenfitsModel.fromJson(Map<String, dynamic> json) =>
      PlusMembershipBenfitsModel(
        id: json["id"],
        image: json["image"],
        title: json["title"],
        description: json["description"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        displayOrder: json["display_order"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "image": image,
        "title": title,
        "description": description,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "display_order": displayOrder,
        "status": status,
      };
}
