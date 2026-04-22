// To parse this JSON data, do
//
//     final restaurantDataManu = restaurantDataManuFromJson(jsonString);

import 'dart:convert';

RestaurantDataManu restaurantDataManuFromJson(String str) =>
    RestaurantDataManu.fromJson(json.decode(str));

String restaurantDataManuToJson(RestaurantDataManu data) =>
    json.encode(data.toJson());

class RestaurantDataManu {
  String errCode;
  String title;
  String message;
  List<Data> data;

  RestaurantDataManu({
    required this.errCode,
    required this.title,
    required this.message,
    required this.data,
  });

  factory RestaurantDataManu.fromJson(Map<String, dynamic> json) =>
      RestaurantDataManu(
        errCode: json["err_code"],
        title: json["title"],
        message: json["message"],
        data: List<Data>.from(json["data"].map((x) => Data.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "title": title,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
  RestaurantDataManu copyWith({
    String? errCode,
    String? title,
    String? message,
    List<Data>? data,
  }) {
    return RestaurantDataManu(
      errCode: errCode ?? this.errCode,
      title: title ?? this.title,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }
}

class Data {
  String id;
  String restaurantsId;
  String name;
  String isRecommened;
  String priority;
  bool available;
  List<FoodItem> foodItems;
  bool isExpanded;

  Data({
    required this.id,
    required this.restaurantsId,
    required this.name,
    required this.isRecommened,
    required this.priority,
    required this.available,
    required this.foodItems,
    this.isExpanded = false,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        restaurantsId: json["restaurants_id"],
        name: json["name"],
        isRecommened: json["is_recommened"],
        priority: json["priority"],
        available: json["available"],
        foodItems: List<FoodItem>.from(
            json["food_items"].map((x) => FoodItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "restaurants_id": restaurantsId,
        "name": name,
        "is_recommened": isRecommened,
        "priority": priority,
        "available": available,
        "food_items": List<dynamic>.from(foodItems.map((x) => x.toJson())),
      };

  Data copyWith({
    required bool isExpanded,
  }) {
    return Data(
      id: this.id,
      restaurantsId: this.restaurantsId,
      name: this.name,
      isRecommened: this.isRecommened,
      priority: this.priority,
      available: this.available,
      foodItems: this.foodItems,
      isExpanded: isExpanded,
    );
  }
}

class FoodItem {
  String id;
  String restaurantsId;
  dynamic productMasterId;
  String restaurantCategoriesId;
  String restaurantSubcategoriesId;
  String stock;
  String itemName;
  int actualPrice;
  int offerPercentage;
  String description;
  String availableFromTime;
  String availableToTime;
  String image;
  String isRecommened;
  String foodType;
  bool available;
  String taxPercentage;
  String adminCommissionPercentage;
  String adminOfferPercentage;
  String weight;
  String createdAt;
  String updatedAt;
  String status;
  String copiedToS3;
  dynamic petpoojaItemId;
  String aliasName;
  String weightMart;
  String gst;
  String sgst;
  String otherCharges;
  String inflatedPrice;
  String serves;
  String type;
  String counts;
  String avgRating;
  int ordersCount;
  dynamic subcategoryName;
  String isRestaurantOpened;
  String itemAvailability;
  String nextAvailability;
  dynamic applicablePrice;
  String displayItemName;
  int displayActualPrice;
  String isPetpoojaLinkedStore;
  String categoryName;
  List<dynamic> tempCartObj;
  List<AddOn> addOns;
  List<Option> options;
  String totalQty;
  String isBestseller;

  FoodItem(
      {required this.id,
      required this.restaurantsId,
      required this.productMasterId,
      required this.restaurantCategoriesId,
      required this.restaurantSubcategoriesId,
      required this.stock,
      required this.itemName,
      required this.actualPrice,
      required this.offerPercentage,
      required this.description,
      required this.availableFromTime,
      required this.availableToTime,
      required this.image,
      required this.isRecommened,
      required this.foodType,
      required this.available,
      required this.taxPercentage,
      required this.adminCommissionPercentage,
      required this.adminOfferPercentage,
      required this.weight,
      required this.createdAt,
      required this.updatedAt,
      required this.status,
      required this.copiedToS3,
      required this.petpoojaItemId,
      required this.aliasName,
      required this.weightMart,
      required this.gst,
      required this.sgst,
      required this.otherCharges,
      required this.inflatedPrice,
      required this.serves,
      required this.type,
      required this.counts,
      required this.avgRating,
      required this.ordersCount,
      required this.subcategoryName,
      required this.isRestaurantOpened,
      required this.itemAvailability,
      required this.nextAvailability,
      required this.applicablePrice,
      required this.displayItemName,
      required this.displayActualPrice,
      required this.isPetpoojaLinkedStore,
      required this.categoryName,
      required this.tempCartObj,
      required this.addOns,
      required this.options,
      required this.totalQty,
      required this.isBestseller});

  factory FoodItem.fromJson(Map<String, dynamic> json) => FoodItem(
      id: json["id"],
      restaurantsId: json["restaurants_id"],
      productMasterId: json["product_master_id"],
      restaurantCategoriesId: json["restaurant_categories_id"],
      restaurantSubcategoriesId: json["restaurant_subcategories_id"],
      stock: json["stock"],
      itemName: json["item_name"],
      actualPrice: json["actual_price"],
      offerPercentage: json["offer_percentage"],
      description: json["description"],
      availableFromTime: json["available_from_time"],
      availableToTime: json["available_to_time"],
      image: json["image"],
      isRecommened: json["is_recommened"],
      foodType: json["food_type"],
      available: json["available"],
      taxPercentage: json["tax_percentage"],
      adminCommissionPercentage: json["admin_commission_percentage"],
      adminOfferPercentage: json['admin_offer_percentage'],
      weight: json["weight"],
      createdAt: json["created_at"],
      updatedAt: json["updated_at"],
      status: json["status"],
      copiedToS3: json["copied_to_s3"],
      petpoojaItemId: json["petpooja_item_id"],
      aliasName: json["alias_name"],
      weightMart: json["weight_mart"],
      gst: json["gst"],
      sgst: json["sgst"],
      otherCharges: json["other_charges"],
      inflatedPrice: json["inflated_price"],
      serves: json["serves"],
      type: json["type"],
      counts: json["counts"],
      avgRating: json['avg_rating'],
      ordersCount: json["orders_count"],
      subcategoryName: json["subcategory_name"],
      isRestaurantOpened: json["is_restaurant_opened"],
      itemAvailability: json["item_availability"],
      nextAvailability: json["next_availability"],
      applicablePrice: json["applicable_price"],
      displayItemName: json["display_item_name"],
      displayActualPrice: json["display_actual_price"],
      isPetpoojaLinkedStore: json["is_petpooja_linked_store"],
      totalQty: json["total_qty"].toString(),
      categoryName: json["category_name"],
      tempCartObj: List<dynamic>.from(json["temp_cart_obj"].map((x) => x)),
      addOns: List<AddOn>.from(json["add_ons"].map((x) => AddOn.fromJson(x))),
      options:
          List<Option>.from(json["options"].map((x) => Option.fromJson(x))),
      isBestseller: json['is_bestseller']);

  Map<String, dynamic> toJson() => {
        "id": id,
        "restaurants_id": restaurantsId,
        "product_master_id": productMasterId,
        "restaurant_categories_id": restaurantCategoriesId,
        "restaurant_subcategories_id": restaurantSubcategoriesId,
        "stock": stock,
        "item_name": itemName,
        "actual_price": actualPrice,
        "offer_percentage": offerPercentage,
        "description": description,
        "available_from_time": availableFromTime,
        "available_to_time": availableToTime,
        "image": image,
        "is_recommened": isRecommened,
        "food_type": foodType,
        "available": available,
        "tax_percentage": taxPercentage,
        "admin_commission_percentage": adminCommissionPercentage,
        "admin_offer_percentage": adminOfferPercentage,
        "weight": weight,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "status": status,
        "copied_to_s3": copiedToS3,
        "petpooja_item_id": petpoojaItemId,
        "alias_name": aliasName,
        "weight_mart": weightMart,
        "gst": gst,
        "sgst": sgst,
        "other_charges": otherCharges,
        "inflated_price": inflatedPrice,
        "serves": serves,
        "type": type,
        "counts": counts,
        "avg_rating": avgRating,
        "orders_count": ordersCount,
        "subcategory_name": subcategoryName,
        "is_restaurant_opened": isRestaurantOpened,
        "item_availability": itemAvailability,
        "next_availability": nextAvailability,
        "applicable_price": applicablePrice,
        "display_item_name": displayItemName,
        "display_actual_price": displayActualPrice,
        "is_petpooja_linked_store": isPetpoojaLinkedStore,
        "category_name": categoryName,
        "total_qty": totalQty,
        "temp_cart_obj": List<dynamic>.from(tempCartObj.map((x) => x)),
        "add_ons": List<dynamic>.from(addOns.map((x) => x.toJson())),
        "options": List<dynamic>.from(options.map((x) => x.toJson())),
        "is_bestseller": isBestseller
      };
}

class AddOn {
  String id;
  String restaurantFoodItemsId;
  dynamic productMasterId;
  String name;
  String price;
  String taxPercentage;
  String isMandatory;
  String createdAt;
  String? updatedAt;
  String status;
  dynamic petpoojaItemAddonId;
  String petpoojaItemAvailable;
  String stock;
  bool available;
  String isMandatoryText;
  String isMandatoryClass;

  AddOn({
    required this.id,
    required this.restaurantFoodItemsId,
    required this.productMasterId,
    required this.name,
    required this.price,
    required this.taxPercentage,
    required this.isMandatory,
    required this.createdAt,
    required this.updatedAt,
    required this.status,
    required this.petpoojaItemAddonId,
    required this.petpoojaItemAvailable,
    required this.stock,
    required this.available,
    required this.isMandatoryText,
    required this.isMandatoryClass,
  });

  factory AddOn.fromJson(Map<String, dynamic> json) => AddOn(
        id: json["id"],
        restaurantFoodItemsId: json["restaurant_food_items_id"],
        productMasterId: json["product_master_id"],
        name: json["name"],
        price: json["price"],
        taxPercentage: json["tax_percentage"],
        isMandatory: json["is_mandatory"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        status: json["status"],
        petpoojaItemAddonId: json["petpooja_item_addon_id"],
        petpoojaItemAvailable: json["petpooja_item_available"],
        stock: json["stock"],
        available: json["available"],
        isMandatoryText: json["is_mandatory_text"],
        isMandatoryClass: json["is_mandatory_class"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "restaurant_food_items_id": restaurantFoodItemsId,
        "product_master_id": productMasterId,
        "name": name,
        "price": price,
        "tax_percentage": taxPercentage,
        "is_mandatory": isMandatory,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "status": status,
        "petpooja_item_addon_id": petpoojaItemAddonId,
        "petpooja_item_available": petpoojaItemAvailable,
        "stock": stock,
        "available": available,
        "is_mandatory_text": isMandatoryText,
        "is_mandatory_class": isMandatoryClass,
      };
}

class Option {
  String id;
  String restaurantFoodItemsId;
  dynamic productMasterId;
  String name;
  int actualPrice;
  int offerPercentage;
  String adminCommissionPercentage;
  String weight;
  String createdAt;
  String updatedAt;
  String status;
  dynamic petpoojaItemOptionId;
  String petpoojaItemAvailable;
  String stock;
  bool available;
  int applicablePrice;
  int displayActualPrice;

  Option({
    required this.id,
    required this.restaurantFoodItemsId,
    required this.productMasterId,
    required this.name,
    required this.actualPrice,
    required this.offerPercentage,
    required this.adminCommissionPercentage,
    required this.weight,
    required this.createdAt,
    required this.updatedAt,
    required this.status,
    required this.petpoojaItemOptionId,
    required this.petpoojaItemAvailable,
    required this.stock,
    required this.available,
    required this.applicablePrice,
    required this.displayActualPrice,
  });

  factory Option.fromJson(Map<String, dynamic> json) => Option(
      id: json["id"],
      restaurantFoodItemsId: json["restaurant_food_items_id"],
      productMasterId: json["product_master_id"],
      name: json["name"],
      actualPrice: json["actual_price"],
      offerPercentage: json["offer_percentage"],
      adminCommissionPercentage: json["admin_commission_percentage"],
      weight: json["weight"],
      createdAt: json["created_at"],
      updatedAt: json["updated_at"],
      status: json["status"],
      petpoojaItemOptionId: json["petpooja_item_option_id"],
      petpoojaItemAvailable: json["petpooja_item_available"],
      stock: json["stock"],
      available: json["available"],
      applicablePrice: json["applicable_price"],
      displayActualPrice: json["display_actual_price"]);

  Map<String, dynamic> toJson() => {
        "id": id,
        "restaurant_food_items_id": restaurantFoodItemsId,
        "product_master_id": productMasterId,
        "name": name,
        "actual_price": actualPrice,
        "offer_percentage": offerPercentage,
        "admin_commission_percentage": adminCommissionPercentage,
        "weight": weight,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "status": status,
        "petpooja_item_option_id": petpoojaItemOptionId,
        "petpooja_item_available": petpoojaItemAvailable,
        "stock": stock,
        "available": available,
        "applicable_price": applicablePrice,
        "display_actual_price": displayActualPrice
      };
}
