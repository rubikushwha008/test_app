// To parse this JSON data, do
//
//     final suggestedFoodStoresModel = suggestedFoodStoresModelFromJson(jsonString);

import 'dart:convert';

SuggestedFoodStoresModel suggestedFoodStoresModelFromJson(String str) =>
    SuggestedFoodStoresModel.fromJson(json.decode(str));

String suggestedFoodStoresModelToJson(SuggestedFoodStoresModel data) =>
    json.encode(data.toJson());

class SuggestedFoodStoresModel {
  int totalResultsFound;
  int totalPages;
  List<Result> results;

  SuggestedFoodStoresModel({
    required this.totalResultsFound,
    required this.totalPages,
    required this.results,
  });

  factory SuggestedFoodStoresModel.fromJson(Map<String, dynamic> json) =>
      SuggestedFoodStoresModel(
        totalResultsFound: json["total_results_found"],
        totalPages: json["total_pages"],
        results:
            List<Result>.from(json["results"].map((x) => Result.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "total_results_found": totalResultsFound,
        "total_pages": totalPages,
        "results": List<dynamic>.from(results.map((x) => x.toJson())),
      };
}

class Result {
  String id;
  String isExclusive;
  String isTrending;
  String foodType;
  String isProvidingOrderLater;
  String restaurantName;
  String secondaryMobile;
  String minFoodPreparationTime;
  String maxFoodPreparationTime;
  String minDeliveryTime;
  String maxDeliveryTime;
  String minimumOrderAmount;
  String displayImage;
  String latitude;
  String longitude;
  int rating;
  String isRecommended;
  String isMostPopular;
  String pushNotificationToken;
  String mobileVerified;
  String gstNumber;
  String? fssaiLicenseNumber;
  String marketingExecutivesId;
  String deliveryRadius;
  String copiedToS3;
  String registerThrough;
  String isPetpoojaLinkedStore;
  dynamic petpoojaStoreId;
  dynamic otp;
  String deliveryType;
  String storeType;
  String cateringProvide;
  String mealpassProvide;
  String taxApply;
  String deleteAccount;
  String mainHomePageDisplay;
  String isOpened;
  String distance;
  String isWorkingDay;
  String weekName;
  String fromTime;
  String toTime;
  int ordersCount;
  String locationName;
  String displayAddress;
  String cuisineTypes;
  String nextAvailability;
  int isFavourite;
  String restaurantOffer;
  String restaurantOfferTitle;
  String applicableRestaurants;
  int trackStatus;
  String seoUrl;

  Result({
    required this.id,
    required this.isExclusive,
    required this.isTrending,
    required this.foodType,
    required this.isProvidingOrderLater,
    required this.restaurantName,
    required this.secondaryMobile,
    required this.minFoodPreparationTime,
    required this.maxFoodPreparationTime,
    required this.minDeliveryTime,
    required this.maxDeliveryTime,
    required this.minimumOrderAmount,
    required this.displayImage,
    required this.latitude,
    required this.longitude,
    required this.rating,
    required this.isRecommended,
    required this.isMostPopular,
    required this.pushNotificationToken,
    required this.mobileVerified,
    required this.gstNumber,
    required this.fssaiLicenseNumber,
    required this.marketingExecutivesId,
    required this.deliveryRadius,
    required this.copiedToS3,
    required this.registerThrough,
    required this.isPetpoojaLinkedStore,
    required this.petpoojaStoreId,
    required this.otp,
    required this.deliveryType,
    required this.storeType,
    required this.cateringProvide,
    required this.mealpassProvide,
    required this.taxApply,
    required this.deleteAccount,
    required this.mainHomePageDisplay,
    required this.isOpened,
    required this.distance,
    required this.isWorkingDay,
    required this.weekName,
    required this.fromTime,
    required this.toTime,
    required this.ordersCount,
    required this.locationName,
    required this.displayAddress,
    required this.cuisineTypes,
    required this.nextAvailability,
    required this.isFavourite,
    required this.restaurantOffer,
    required this.restaurantOfferTitle,
    required this.applicableRestaurants,
    required this.trackStatus,
    required this.seoUrl,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        id: json["id"],
        isExclusive: json["is_exclusive"],
        isTrending: json["is_trending"],
        foodType: json["food_type"],
        isProvidingOrderLater: json["is_providing_order_later"],
        restaurantName: json["restaurant_name"],
        secondaryMobile: json["secondary_mobile"],
        minFoodPreparationTime: json["min_food_preparation_time"],
        maxFoodPreparationTime: json["max_food_preparation_time"],
        minDeliveryTime: json["min_delivery_time"],
        maxDeliveryTime: json["max_delivery_time"],
        minimumOrderAmount: json["minimum_order_amount"],
        displayImage: json["display_image"],
        latitude: json["latitude"],
        longitude: json["longitude"],
        rating: json["rating"],
        isRecommended: json["is_recommended"],
        isMostPopular: json["is_most_popular"],
        pushNotificationToken: json["push_notification_token"],
        mobileVerified: json["mobile_verified"],
        gstNumber: json["gst_number"],
        fssaiLicenseNumber: json["fssai_license_number"],
        marketingExecutivesId: json["marketing_executives_id"],
        deliveryRadius: json["delivery_radius"],
        copiedToS3: json["copied_to_s3"],
        registerThrough: json["register_through"],
        isPetpoojaLinkedStore: json["is_petpooja_linked_store"],
        petpoojaStoreId: json["petpooja_store_id"] ?? "",
        otp: json["otp"] ?? "",
        deliveryType: json["delivery_type"],
        storeType: json["store_type"],
        cateringProvide: json["catering_provide"],
        mealpassProvide: json["mealpass_provide"],
        taxApply: json["tax_apply"],
        deleteAccount: json["delete_account"],
        mainHomePageDisplay: json["main_home_page_display"],
        isOpened: json["is_opened"],
        distance: json["distance"],
        isWorkingDay: json["is_working_day"],
        weekName: json["week_name"],
        fromTime: json["from_time"],
        toTime: json["to_time"],
        ordersCount: json["orders_count"],
        locationName: json["location_name"],
        displayAddress: json["display_address"],
        cuisineTypes: json["cuisine_types"],
        nextAvailability: json["next_availability"],
        isFavourite: json["is_favourite"],
        restaurantOffer: json["restaurant_offer"],
        restaurantOfferTitle: json["restaurant_offer_title"],
        applicableRestaurants: json["applicable_restaurants"],
        trackStatus: json["track_status"],
        seoUrl: json["seo_url"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "is_exclusive": isExclusive,
        "is_trending": isTrending,
        "food_type": foodType,
        "is_providing_order_later": isProvidingOrderLater,
        "restaurant_name": restaurantName,
        "secondary_mobile": secondaryMobile,
        "min_food_preparation_time": minFoodPreparationTime,
        "max_food_preparation_time": maxFoodPreparationTime,
        "min_delivery_time": minDeliveryTime,
        "max_delivery_time": maxDeliveryTime,
        "minimum_order_amount": minimumOrderAmount,
        "display_image": displayImage,
        "latitude": latitude,
        "longitude": longitude,
        "rating": rating,
        "is_recommended": isRecommended,
        "is_most_popular": isMostPopular,
        "push_notification_token": pushNotificationToken,
        "mobile_verified": mobileVerified,
        "gst_number": gstNumber,
        "fssai_license_number": fssaiLicenseNumber,
        "marketing_executives_id": marketingExecutivesId,
        "delivery_radius": deliveryRadius,
        "copied_to_s3": copiedToS3,
        "register_through": registerThrough,
        "is_petpooja_linked_store": isPetpoojaLinkedStore,
        "petpooja_store_id": petpoojaStoreId,
        "otp": otp,
        "delivery_type": deliveryType,
        "store_type": storeType,
        "catering_provide": cateringProvide,
        "mealpass_provide": mealpassProvide,
        "tax_apply": taxApply,
        "delete_account": deleteAccount,
        "main_home_page_display": mainHomePageDisplay,
        "is_opened": isOpened,
        "distance": distance,
        "is_working_day": isWorkingDay,
        "week_name": weekName,
        "from_time": fromTime,
        "to_time": toTime,
        "orders_count": ordersCount,
        "location_name": locationName,
        "display_address": displayAddress,
        "cuisine_types": cuisineTypes,
        "next_availability": nextAvailability,
        "is_favourite": isFavourite,
        "restaurant_offer": restaurantOffer,
        "restaurant_offer_title": restaurantOfferTitle,
        "applicable_restaurants": applicableRestaurants,
        "track_status": trackStatus,
        "seo_url": seoUrl,
      };
}
