// To parse this JSON data, do
//
//     final mainHomeModel = mainHomeModelFromJson(jsonString);

import 'dart:convert';

MainHomeModel mainHomeModelFromJson(String str) =>
    MainHomeModel.fromJson(json.decode(str));

String mainHomeModelToJson(MainHomeModel data) => json.encode(data.toJson());

class MainHomeModel {
  final String errCode;
  final String messsage;
  final List<WelcomePageCategory> welcomePageCategories;
  final List<Banner> banners;
  String errType;
  String title;
  String image;

  MainHomeModel(
      {required this.errCode,
      required this.messsage,
      required this.welcomePageCategories,
      required this.banners,
      required this.errType,
      required this.title,
      required this.image});

  factory MainHomeModel.fromJson(Map<String, dynamic> json) => MainHomeModel(
        errCode: json["err_code"] ?? "",
        messsage: json["messsage"] ?? "",
        title: json['title'] ?? "",
        errType: json['err_type'] ?? "",
        image: json['image'] ?? "",
        welcomePageCategories: json["welcome_page_categories"] != null
            ? List<WelcomePageCategory>.from(json["welcome_page_categories"]
                .map((x) => WelcomePageCategory.fromJson(x)))
            : [],
        banners: json["banners"] != null
            ? List<Banner>.from(json["banners"].map((x) => Banner.fromJson(x)))
            : [],
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "messsage": messsage,
        'err_type': errType,
        "image": image,
        'title': title,
        "welcome_page_categories":
            List<dynamic>.from(welcomePageCategories.map((x) => x.toJson())),
        "banners": List<dynamic>.from(banners.map((x) => x.toJson())),
      };
}

class Banner {
  final String id;
  final String image;
  final String createdAt;
  final String updatedAt;
  final String displayOrder;
  final String status;
  final String citiesId;
  final String restaurantsId;

  Banner({
    required this.id,
    required this.image,
    required this.createdAt,
    required this.updatedAt,
    required this.displayOrder,
    required this.status,
    required this.citiesId,
    required this.restaurantsId,
  });

  factory Banner.fromJson(Map<String, dynamic> json) => Banner(
        id: json["id"],
        image: json["image"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        displayOrder: json["display_order"],
        status: json["status"],
        citiesId: json["cities_id"],
        restaurantsId: json["restaurants_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "image": image,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "display_order": displayOrder,
        "status": status,
        "cities_id": citiesId,
        "restaurants_id": restaurantsId,
      };
}

class WelcomePageCategory {
  final String id;
  final String title;
  final String description;
  final String image;
  final String status;
  final String showStatus;

  WelcomePageCategory({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.status,
    required this.showStatus,
  });

  factory WelcomePageCategory.fromJson(Map<String, dynamic> json) =>
      WelcomePageCategory(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        image: json["image"],
        status: json["status"],
        showStatus: json["show_status"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "image": image,
        "status": status,
        "show_status": showStatus,
      };
}
