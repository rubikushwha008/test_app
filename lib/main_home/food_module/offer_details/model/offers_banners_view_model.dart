// To parse this JSON data, do
//
//     final offeresBannersViewModel = offeresBannersViewModelFromJson(jsonString);

import 'dart:convert';

OfferesBannersViewModel offeresBannersViewModelFromJson(String str) =>
    OfferesBannersViewModel.fromJson(json.decode(str));

String offeresBannersViewModelToJson(OfferesBannersViewModel data) =>
    json.encode(data.toJson());

class OfferesBannersViewModel {
  String errCode;
  String title;
  String bannerImage;
  List<Datum> data;

  OfferesBannersViewModel({
    required this.errCode,
    required this.title,
    required this.bannerImage,
    required this.data,
  });

  factory OfferesBannersViewModel.fromJson(Map<String, dynamic> json) =>
      OfferesBannersViewModel(
        errCode: json["err_code"] ?? '',
        title: json["title"] ?? '',
        bannerImage: json["banner_image"] ?? '',
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "title": title,
        "banner_image": bannerImage,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  String id;
  String? refCode;
  String? isOnline;
  String? isExclusive;
  String? isTrending;
  String? foodType;
  String? isProvidingOrderLater;
  String? restaurantName;
  String? ownerName;
  String? contactEmail;
  String? mobile;
  String? distance;
  String? secondaryMobile;
  String? minFoodPreparationTime;
  String? maxFoodPreparationTime;
  String? minDeliveryTime;
  String? maxDeliveryTime;
  String? minimumOrderAmount;
  String? displayImage;
  String? countriesId;
  String? citiesId;
  String? locationsId;
  String? landMark;
  String? address;
  String? zipcode;
  String? cuisineTypesIds;
  String? latitude;
  String? longitude;
  String? seoUrl;
  String? rating;
  String? description;
  String? commissionValue;
  String? createdAt;
  String? updatedAt;
  String? status;
  String? isRecommended;
  String? isMostPopular;
  String? pushNotificationToken;
  String? mobileVerified;
  String? gstNumber;
  String? fssaiLicenseNumber;
  String? marketingExecutivesId;
  String? deliveryRadius;
  String? copiedToS3;
  String? registerThrough;
  String? isPetpoojaLinkedStore;
  String? petpoojaStoreId;
  String? otp;
  String? deliveryType;
  String? storeType;
  final String ordersCount;
  String? cateringProvide;
  String? mealpassProvide;
  String? isOpened;
  String? isWorkingDay;
  String? weekName;
  String? fromTime;
  String? toTime;
  String? countryName;
  String? cityName;
  String? locationName;
  String? displayAddress;
  String? cuisineTypes;
  String? seoUrlForMobile;
  String? startingPrice;
  String? isOpenedCssClass;
  List<BusinessHour> businessHours;
  String? nextAvailability;
  double? reviews;
  String? restaurantOffer;
  String? restaurantOfferTitle;
  String? applicableRestaurants;
  int trackStatus;

  Datum({
    required this.id,
    required this.refCode,
    required this.isOnline,
    required this.isExclusive,
    required this.isTrending,
    required this.foodType,
    required this.isProvidingOrderLater,
    required this.restaurantName,
    required this.ownerName,
    required this.ordersCount,
    required this.contactEmail,
    required this.mobile,
    required this.secondaryMobile,
    required this.minFoodPreparationTime,
    required this.maxFoodPreparationTime,
    required this.minDeliveryTime,
    required this.distance,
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
    required this.isOpened,
    required this.isWorkingDay,
    required this.weekName,
    required this.fromTime,
    required this.toTime,
    required this.countryName,
    required this.cityName,
    required this.locationName,
    required this.displayAddress,
    required this.cuisineTypes,
    required this.seoUrlForMobile,
    required this.startingPrice,
    required this.isOpenedCssClass,
    required this.businessHours,
    required this.nextAvailability,
    required this.reviews,
    required this.restaurantOffer,
    required this.restaurantOfferTitle,
    required this.applicableRestaurants,
    required this.trackStatus,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"] ?? "",
        refCode: json["ref_code"] ?? "",
        isOnline: json["is_online"] ?? "",
        isExclusive: json["is_exclusive"] ?? "",
        isTrending: json["is_trending"] ?? "",
        foodType: json["food_type"] ?? "",
        distance: json["distance"] ?? '',
        ordersCount: json["orders_count"].toString() ?? '',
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
        isOpened: json["is_opened"] ?? "",
        isWorkingDay: json["is_working_day"] ?? "",
        weekName: json["week_name"] ?? "",
        fromTime: json["from_time"] ?? "",
        toTime: json["to_time"] ?? "",
        countryName: json["country_name"] ?? "",
        cityName: json["city_name"] ?? "",
        locationName: json["location_name"] ?? "",
        displayAddress: json["display_address"] ?? "",
        cuisineTypes: json["cuisine_types"] ?? "",
        seoUrlForMobile: json["seo_url_for_mobile"] ?? "",
        startingPrice: json["starting_price"] ?? "",
        isOpenedCssClass: json["is_opened_css_class"] ?? "",
        businessHours: List<BusinessHour>.from(
            json["business_hours"].map((x) => BusinessHour.fromJson(x))),
        nextAvailability: json["next_availability"] ?? "",
        reviews: json["reviews"]?.toDouble(),
        restaurantOffer: json["restaurant_offer"] ?? "",
        restaurantOfferTitle: json["restaurant_offer_title"] ?? "",
        applicableRestaurants: json["applicable_restaurants"] ?? "",
        trackStatus: json["track_status"] ?? 0,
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
        "is_opened": isOpened,
        "is_working_day": isWorkingDay,
        "week_name": weekName,
        "from_time": fromTime,
        "to_time": toTime,
        "country_name": countryName,
        "city_name": cityName,
        "location_name": locationName,
        "display_address": displayAddress,
        "cuisine_types": cuisineTypes,
        "seo_url_for_mobile": seoUrlForMobile,
        "starting_price": startingPrice,
        "is_opened_css_class": isOpenedCssClass,
        "business_hours":
            List<dynamic>.from(businessHours.map((x) => x.toJson())),
        "next_availability": nextAvailability,
        "reviews": reviews,
        "restaurant_offer": restaurantOffer,
        "restaurant_offer_title": restaurantOfferTitle,
        "applicable_restaurants": applicableRestaurants,
        "track_status": trackStatus,
        "distance": distance,
        "orders_count": ordersCount
      };
}

class BusinessHour {
  String id;
  String? restaurantsId;
  String? isWorkingDay;
  String? weekName;
  String? fromTime;
  String? toTime;
  String? schedule1Fromtime;
  String? schedule1Totime;
  String? schedule2Fromtime;
  String? schedule2Totime;
  String? schedule3Fromtime;
  String? schedule3Totime;
  List<Timing> timings;
  String? style;
  String? displayWeekName;
  String? displayTimings;

  BusinessHour({
    required this.id,
    required this.restaurantsId,
    required this.isWorkingDay,
    required this.weekName,
    required this.fromTime,
    required this.toTime,
    required this.schedule1Fromtime,
    required this.schedule1Totime,
    required this.schedule2Fromtime,
    required this.schedule2Totime,
    required this.schedule3Fromtime,
    required this.schedule3Totime,
    required this.timings,
    required this.style,
    required this.displayWeekName,
    required this.displayTimings,
  });

  factory BusinessHour.fromJson(Map<String, dynamic> json) => BusinessHour(
        id: json["id"],
        restaurantsId: json["restaurants_id"],
        isWorkingDay: json["is_working_day"],
        weekName: json["week_name"],
        fromTime: json["from_time"],
        toTime: json["to_time"],
        schedule1Fromtime: json["schedule1_fromtime"],
        schedule1Totime: json["schedule1_totime"],
        schedule2Fromtime: json["schedule2_fromtime"],
        schedule2Totime: json["schedule2_totime"],
        schedule3Fromtime: json["schedule3_fromtime"],
        schedule3Totime: json["schedule3_totime"],
        timings:
            List<Timing>.from(json["timings"].map((x) => Timing.fromJson(x))),
        style: json["style"],
        displayWeekName: json["display_week_name"],
        displayTimings: json["display_timings"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "restaurants_id": restaurantsId,
        "is_working_day": isWorkingDay,
        "week_name": weekName,
        "from_time": fromTime,
        "to_time": toTime,
        "schedule1_fromtime": schedule1Fromtime,
        "schedule1_totime": schedule1Totime,
        "schedule2_fromtime": schedule2Fromtime,
        "schedule2_totime": schedule2Totime,
        "schedule3_fromtime": schedule3Fromtime,
        "schedule3_totime": schedule3Totime,
        "timings": List<dynamic>.from(timings.map((x) => x.toJson())),
        "style": style,
        "display_week_name": displayWeekName,
        "display_timings": displayTimings,
      };
}

class Timing {
  String? schedule;
  String? fromTime;
  String? toTime;

  Timing({
    required this.schedule,
    required this.fromTime,
    required this.toTime,
  });

  factory Timing.fromJson(Map<String, dynamic> json) => Timing(
        schedule: json["schedule"],
        fromTime: json["from_time"],
        toTime: json["to_time"],
      );

  Map<String, dynamic> toJson() => {
        "schedule": schedule,
        "from_time": fromTime,
        "to_time": toTime,
      };
}
