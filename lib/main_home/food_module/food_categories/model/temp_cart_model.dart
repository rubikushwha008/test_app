import 'dart:convert';

Tempcartmodel tempcartmodelFromJson(String str) =>
    Tempcartmodel.fromJson(json.decode(str));

String tempcartmodelToJson(Tempcartmodel data) => json.encode(data.toJson());

class Tempcartmodel {
  String id;
  String restaurantFoodItemsId;
  String restaurantFoodItemOptionsId;
  String restaurantFoodItemAddonsId;
  String qty;

  Tempcartmodel({
    required this.id,
    required this.restaurantFoodItemsId,
    required this.restaurantFoodItemOptionsId,
    required this.restaurantFoodItemAddonsId,
    required this.qty,
  });

  factory Tempcartmodel.fromJson(Map<String, dynamic> json) => Tempcartmodel(
        id: json["id"],
        restaurantFoodItemsId: json["restaurant_food_items_id"],
        restaurantFoodItemOptionsId: json["restaurant_food_item_options_id"],
        restaurantFoodItemAddonsId: json["restaurant_food_item_addons_id"],
        qty: json["qty"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "restaurant_food_items_id": restaurantFoodItemsId,
        "restaurant_food_item_options_id": restaurantFoodItemOptionsId,
        "restaurant_food_item_addons_id": restaurantFoodItemAddonsId,
        "qty": qty,
      };
}
