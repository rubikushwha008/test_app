class SearchRestoListDataModel {
  final String id;
  final String isOnline;
  final String isExclusive;
  final String isTrending;
  final String foodType;
  final String isProvidingOrderLater;
  final String restaurantName;
  final String secondaryMobile;
  final String minFoodPreparationTime;
  final String maxFoodPreparationTime;
  final String minDeliveryTime;
  final String maxDeliveryTime;
  final String minimumOrderAmount;
  final String displayImage;
  final String latitude;
  final String longitude;
  final double rating;
  final String isRecommended;
  final String isMostPopular;
  final String pushNotificationToken;
  final String mobileVerified;
  final String gstNumber;
  final String fssaiLicenseNumber;
  final String marketingExecutivesId;
  final String deliveryRadius;
  final String copiedToS3;
  final String registerThrough;
  final String isPetpoojaLinkedStore;
  final dynamic petpoojaStoreId;
  final dynamic otp;
  final String deliveryType;
  final String storeType;
  final String cateringProvide;
  final String mealpassProvide;
  final String taxApply;
  final String deleteAccount;
  final String mainHomePageDisplay;
  final String mainHomePageTopOffer;
  final String mainHomePageQuickPick;
  final String mainHomePageSpecial;
  final String mainHomePageDiscountOffer;
  final String discountOffer;
  final String discountAmoutUpto;
  final String autoAcceptance;
  final String isOpened;
  //final String distance;
  final String isWorkingDay;
  final String weekName;
  final String fromTime;
  final String toTime;
  final int ordersCount;
  final String locationName;
  final String displayAddress;
  final String cuisineTypes;
  final String nextAvailability;
  final int isFavourite;
  final String restaurantOffer;
  final String restaurantOfferTitle;
  final String applicableRestaurants;
  final int trackStatus;
  final String seoUrl;

  SearchRestoListDataModel({
    required this.id,
    required this.isOnline,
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
    required this.mainHomePageTopOffer,
    required this.mainHomePageQuickPick,
    required this.mainHomePageSpecial,
    required this.mainHomePageDiscountOffer,
    required this.discountOffer,
    required this.discountAmoutUpto,
    required this.autoAcceptance,
    required this.isOpened,
    // required this.distance,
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

  factory SearchRestoListDataModel.fromJson(Map<String, dynamic> json) {
    return SearchRestoListDataModel(
      id: json["id"] ?? '',
      isOnline: json['is_online'] ?? "",
      isExclusive: json["is_exclusive"] ?? '',
      isTrending: json["is_trending"] ?? '',
      foodType: json["food_type"] ?? '',
      isProvidingOrderLater: json["is_providing_order_later"] ?? '',
      restaurantName: json["restaurant_name"] ?? '',
      secondaryMobile: json["secondary_mobile"] ?? '',
      minFoodPreparationTime: json["min_food_preparation_time"] ?? '',
      maxFoodPreparationTime: json["max_food_preparation_time"] ?? '',
      minDeliveryTime: json["min_delivery_time"] ?? '',
      maxDeliveryTime: json["max_delivery_time"] ?? '',
      minimumOrderAmount: json["minimum_order_amount"] ?? '',
      displayImage: json["display_image"] ?? '',
      latitude: json["latitude"] ?? '',
      longitude: json["longitude"] ?? '',
      rating: double.parse(json["rating"].toString()) ?? 0.0,
      isRecommended: json["is_recommended"] ?? '',
      isMostPopular: json["is_most_popular"] ?? '',
      pushNotificationToken: json["push_notification_token"] ?? '',
      mobileVerified: json["mobile_verified"] ?? '',
      gstNumber: json["gst_number"] ?? '',
      fssaiLicenseNumber: json["fssai_license_number"] ?? '',
      marketingExecutivesId: json["marketing_executives_id"] ?? '',
      deliveryRadius: json["delivery_radius"] ?? '',
      copiedToS3: json["copied_to_s3"] ?? '',
      registerThrough: json["register_through"] ?? '',
      isPetpoojaLinkedStore: json["is_petpooja_linked_store"] ?? '',
      petpoojaStoreId: json["petpooja_store_id"] ?? '',
      otp: json["otp"] ?? '',
      deliveryType: json["delivery_type"] ?? '',
      storeType: json["store_type"] ?? '',
      cateringProvide: json["catering_provide"] ?? '',
      mealpassProvide: json["mealpass_provide"] ?? '',
      taxApply: json["tax_apply"] ?? '',
      deleteAccount: json["delete_account"] ?? '',
      mainHomePageDisplay: json["main_home_page_display"] ?? '',
      mainHomePageTopOffer: json["main_home_page_top_offer"] ?? '',
      mainHomePageQuickPick: json["main_home_page_quick_pick"] ?? '',
      mainHomePageSpecial: json["main_home_page_special"] ?? '',
      mainHomePageDiscountOffer: json["main_home_page_discount_offer"] ?? '',
      discountOffer: json["discount_offer"] ?? '',
      discountAmoutUpto: json['discount_amount_upto'] ?? '',
      autoAcceptance: json["auto_acceptance"] ?? '',
      isOpened: json["is_opened"] ?? '',
      // distance: json["distance"] ?? '',
      isWorkingDay: json["is_working_day"] ?? '',
      weekName: json["week_name"] ?? '',
      fromTime: json["from_time"] ?? '',
      toTime: json["to_time"] ?? '',
      ordersCount: json["orders_count"] ?? '',
      locationName: json["location_name"] ?? '',
      displayAddress: json["display_address"] ?? '',
      cuisineTypes: json["cuisine_types"] ?? '',
      nextAvailability: json["next_availability"] ?? '',
      isFavourite: json["is_favourite"] ?? '',
      restaurantOffer: json["restaurant_offer"] ?? '',
      restaurantOfferTitle: json["restaurant_offer_title"] ?? '',
      applicableRestaurants: json["applicable_restaurants"] ?? '',
      trackStatus: json["track_status"] ?? '',
      seoUrl: json["seo_url"] ?? '',
    );
  }
}
