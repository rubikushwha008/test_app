// To parse this JSON data, do
//
//     final restaurantData = restaurantDataFromJson(jsonString);

import 'dart:convert';

RestaurantDataTestModel restaurantDataFromJson(String str) =>
    RestaurantDataTestModel.fromJson(json.decode(str));

String restaurantDataToJson(RestaurantDataTestModel data) =>
    json.encode(data.toJson());

class RestaurantDataTestModel {
  ResData resturantData;
  List<TestOfferBanner> offerBanners;

  RestaurantDataTestModel({
    required this.resturantData,
    required this.offerBanners,
  });

  factory RestaurantDataTestModel.fromJson(Map<String, dynamic> json) =>
      RestaurantDataTestModel(
        resturantData: ResData.fromJson(json["data"]),
        offerBanners: List<TestOfferBanner>.from(
            json["offer_banners"].map((x) => TestOfferBanner.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "data": resturantData.toJson(),
        "offer_banners":
            List<dynamic>.from(offerBanners.map((x) => x.toJson())),
      };
}

class ResData {
  String id;
  String refCode;
  String isOnline;
  String isExclusive;
  String isTrending;
  String foodType;
  String isProvidingOrderLater;
  String restaurantName;
  String ownerName;
  String contactEmail;
  String mobile;
  String secondaryMobile;
  String minFoodPreparationTime;
  String maxFoodPreparationTime;
  String minDeliveryTime;
  String maxDeliveryTime;
  String minimumOrderAmount;
  String displayImage;
  String countriesId;
  String citiesId;
  String locationsId;
  String landMark;
  String address;
  String zipcode;
  String cuisineTypesIds;
  String latitude;
  String longitude;
  String seoUrl;
  String rating;
  String description;
  String commissionValue;
  String createdAt;
  String? updatedAt;
  String status;
  String isRecommended;
  String isMostPopular;
  String pushNotificationToken;
  String mobileVerified;
  String gstNumber;
  String fssaiLicenseNumber;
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
  int job;
  int mealpass;
  String distance;
  String countryName;
  String cityName;
  String locationName;
  String mapLink;
  String displayAddress;
  List<dynamic> taxes;
  String cuisineTypes;
  String startingPrice;
  String isOpened;
  String isOpenedCssClass;
  String? nextAvailability;
  int numOfRatings;
  int isFavourite;
  String weekName;
  String fromTime;
  String toTime;
  List<TestOfferBanner> gallery;
  RestaurantDisclaimerTest restaurantDisclaimer;

  ResData({
    required this.id,
    required this.refCode,
    required this.isOnline,
    required this.isExclusive,
    required this.isTrending,
    required this.foodType,
    required this.isProvidingOrderLater,
    required this.restaurantName,
    required this.ownerName,
    required this.contactEmail,
    required this.mobile,
    required this.secondaryMobile,
    required this.minFoodPreparationTime,
    required this.maxFoodPreparationTime,
    required this.minDeliveryTime,
    required this.maxDeliveryTime,
    required this.minimumOrderAmount,
    required this.displayImage,
    required this.countriesId,
    required this.citiesId,
    required this.locationsId,
    required this.landMark,
    required this.address,
    required this.zipcode,
    required this.cuisineTypesIds,
    required this.latitude,
    required this.longitude,
    required this.seoUrl,
    required this.rating,
    required this.description,
    required this.commissionValue,
    required this.createdAt,
    required this.updatedAt,
    required this.status,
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
    required this.job,
    required this.mealpass,
    required this.distance,
    required this.countryName,
    required this.cityName,
    required this.locationName,
    required this.mapLink,
    required this.displayAddress,
    required this.taxes,
    required this.cuisineTypes,
    required this.startingPrice,
    required this.isOpened,
    required this.isOpenedCssClass,
    required this.nextAvailability,
    required this.numOfRatings,
    required this.isFavourite,
    required this.weekName,
    required this.fromTime,
    required this.toTime,
    required this.gallery,
    required this.restaurantDisclaimer,
  });

  factory ResData.fromJson(Map<String, dynamic> json) => ResData(
        id: json["id"],
        refCode: json["ref_code"] ?? "",
        isOnline: json["is_online"] ?? "",
        isExclusive: json["is_exclusive"] ?? "",
        isTrending: json["is_trending"] ?? "",
        foodType: json["food_type"] ?? "",
        isProvidingOrderLater: json["is_providing_order_later"] ?? "",
        restaurantName: json["restaurant_name"] ?? "",
        ownerName: json["owner_name"] ?? "",
        contactEmail: json["contact_email"] ?? "",
        mobile: json["mobile"] ?? "",
        secondaryMobile: json["secondary_mobile"] ?? "",
        minFoodPreparationTime: json["min_food_preparation_time"] ?? "",
        maxFoodPreparationTime: json["max_food_preparation_time"] ?? "",
        minDeliveryTime: json["min_delivery_time"] ?? "",
        maxDeliveryTime: json["max_delivery_time"] ?? "",
        minimumOrderAmount: json["minimum_order_amount"] ?? "",
        displayImage: json["display_image"] ?? "",
        countriesId: json["countries_id"] ?? "",
        citiesId: json["cities_id"] ?? "",
        locationsId: json["locations_id"] ?? "",
        landMark: json["land_mark"] ?? "",
        address: json["address"] ?? "",
        zipcode: json["zipcode"] ?? "",
        cuisineTypesIds: json["cuisine_types_ids"] ?? "",
        latitude: json["latitude"] ?? "",
        longitude: json["longitude"] ?? "",
        seoUrl: json["seo_url"] ?? "",
        rating: json["rating"] ?? "",
        description: json["description"] ?? "",
        commissionValue: json["commission_value"] ?? "",
        createdAt: json["created_at"] ?? "",
        updatedAt: json["updated_at"] ?? "",
        status: json["status"] ?? "",
        isRecommended: json["is_recommended"] ?? "",
        isMostPopular: json["is_most_popular"] ?? "",
        pushNotificationToken: json["push_notification_token"] ?? "",
        mobileVerified: json["mobile_verified"] ?? "",
        gstNumber: json["gst_number"] ?? "",
        fssaiLicenseNumber: json["fssai_license_number"] ?? "",
        marketingExecutivesId: json["marketing_executives_id"] ?? "",
        deliveryRadius: json["delivery_radius"] ?? "",
        copiedToS3: json["copied_to_s3"] ?? "",
        registerThrough: json["register_through"] ?? "",
        isPetpoojaLinkedStore: json["is_petpooja_linked_store"] ?? "",
        petpoojaStoreId: json["petpooja_store_id"] ?? "",
        otp: json["otp"] ?? "",
        deliveryType: json["delivery_type"] ?? "",
        storeType: json["store_type"] ?? "",
        cateringProvide: json["catering_provide"] ?? "",
        mealpassProvide: json["mealpass_provide"] ?? "",
        taxApply: json["tax_apply"] ?? "",
        job: json["job"] ?? 0,
        mealpass: json["mealpass"] ?? 0,
        distance: json["distance"] ?? "",
        countryName: json["country_name"] ?? "",
        cityName: json["city_name"] ?? "",
        locationName: json["location_name"] ?? "",
        mapLink: json["map_link"] ?? "",
        displayAddress: json["display_address"] ?? "",
        taxes: List<dynamic>.from(json["taxes"].map((x) => x)),
        cuisineTypes: json["cuisine_types"] ?? "",
        startingPrice: json["starting_price"] ?? "",
        isOpened: json["is_opened"] ?? "",
        isOpenedCssClass: json["is_opened_css_class"] ?? "",
        nextAvailability: json["next_availability"] ?? "",
        numOfRatings: json["num_of_ratings"] ?? 0,
        isFavourite: json["is_favourite"] ?? 0,
        weekName: json["week_name"] ?? "",
        fromTime: json["from_time"] ?? "",
        toTime: json["to_time"] ?? "",
        gallery: List<TestOfferBanner>.from(
            json["gallery"].map((x) => TestOfferBanner.fromJson(x))),
        restaurantDisclaimer:
            RestaurantDisclaimerTest.fromJson(json["restaurant_disclaimer"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "ref_code": refCode,
        "is_online": isOnline,
        "is_exclusive": isExclusive,
        "is_trending": isTrending,
        "food_type": foodType,
        "is_providing_order_later": isProvidingOrderLater,
        "restaurant_name": restaurantName,
        "owner_name": ownerName,
        "contact_email": contactEmail,
        "mobile": mobile,
        "secondary_mobile": secondaryMobile,
        "min_food_preparation_time": minFoodPreparationTime,
        "max_food_preparation_time": maxFoodPreparationTime,
        "min_delivery_time": minDeliveryTime,
        "max_delivery_time": maxDeliveryTime,
        "minimum_order_amount": minimumOrderAmount,
        "display_image": displayImage,
        "countries_id": countriesId,
        "cities_id": citiesId,
        "locations_id": locationsId,
        "land_mark": landMark,
        "address": address,
        "zipcode": zipcode,
        "cuisine_types_ids": cuisineTypesIds,
        "latitude": latitude,
        "longitude": longitude,
        "seo_url": seoUrl,
        "rating": rating,
        "description": description,
        "commission_value": commissionValue,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "status": status,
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
        "job": job,
        "mealpass": mealpass,
        "distance": distance,
        "country_name": countryName,
        "city_name": cityName,
        "location_name": locationName,
        "map_link": mapLink,
        "display_address": displayAddress,
        "taxes": List<dynamic>.from(taxes.map((x) => x)),
        "cuisine_types": cuisineTypes,
        "starting_price": startingPrice,
        "is_opened": isOpened,
        "is_opened_css_class": isOpenedCssClass,
        "next_availability": nextAvailability,
        "num_of_ratings": numOfRatings,
        "is_favourite": isFavourite,
        "week_name": weekName,
        "from_time": fromTime,
        "to_time": toTime,
        "gallery": List<dynamic>.from(gallery.map((x) => x.toJson())),
        "restaurant_disclaimer": restaurantDisclaimer.toJson(),
      };
}

class TestOfferBanner {
  String id;
  String restaurantsId;
  String image;
  String? title;
  String displayOrder;
  String createdAt;
  String updatedAt;
  String status;
  String? citiesId;

  TestOfferBanner({
    required this.id,
    required this.restaurantsId,
    required this.image,
    this.title,
    required this.displayOrder,
    required this.createdAt,
    required this.updatedAt,
    required this.status,
    this.citiesId,
  });

  factory TestOfferBanner.fromJson(Map<String, dynamic> json) =>
      TestOfferBanner(
        id: json["id"],
        restaurantsId: json["restaurants_id"],
        image: json["image"],
        title: json["title"],
        displayOrder: json["display_order"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        status: json["status"],
        citiesId: json["cities_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "restaurants_id": restaurantsId,
        "image": image,
        "title": title,
        "display_order": displayOrder,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "status": status,
        "cities_id": citiesId,
      };
}

class RestaurantDisclaimerTest {
  String id;
  String name;
  String description;

  RestaurantDisclaimerTest({
    required this.id,
    required this.name,
    required this.description,
  });

  factory RestaurantDisclaimerTest.fromJson(Map<String, dynamic> json) =>
      RestaurantDisclaimerTest(
        id: json["id"],
        name: json["name"],
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
      };
}
