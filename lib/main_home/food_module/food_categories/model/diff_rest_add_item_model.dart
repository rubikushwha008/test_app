// To parse this JSON data, do
//
//     final diffRestAddItemModel = diffRestAddItemModelFromJson(jsonString);

import 'dart:convert';

DiffRestAddItemModel diffRestAddItemModelFromJson(String str) =>
    DiffRestAddItemModel.fromJson(json.decode(str));

String diffRestAddItemModelToJson(DiffRestAddItemModel data) =>
    json.encode(data.toJson());

class DiffRestAddItemModel {
  String restaurantsId;
  String restaurantFoodItemsId;
  String restaurantFoodItemOptionsId;
  String restaurantFoodItemAddonsId;
  String qty;
  int mainIndex;
  int itemIndex;

  DiffRestAddItemModel({
    required this.restaurantsId,
    required this.restaurantFoodItemsId,
    required this.restaurantFoodItemOptionsId,
    required this.restaurantFoodItemAddonsId,
    required this.qty,
    required this.mainIndex,
    required this.itemIndex,
  });

  factory DiffRestAddItemModel.fromJson(Map<String, dynamic> json) =>
      DiffRestAddItemModel(
        restaurantsId: json["restaurants_id"],
        restaurantFoodItemsId: json["restaurantFoodItemsId"],
        restaurantFoodItemOptionsId: json["restaurantFoodItemOptionsId"],
        restaurantFoodItemAddonsId: json["restaurantFoodItemAddonsId"],
        qty: json["qty"],
        mainIndex: json["mainIndex"],
        itemIndex: json["itemIndex"],
      );

  Map<String, dynamic> toJson() => {
        "restaurants_id": restaurantsId,
        "restaurantFoodItemsId": restaurantFoodItemsId,
        "restaurantFoodItemOptionsId": restaurantFoodItemOptionsId,
        "restaurantFoodItemAddonsId": restaurantFoodItemAddonsId,
        "qty": qty,
        "mainIndex": mainIndex,
        "itemIndex": itemIndex,
      };
}
