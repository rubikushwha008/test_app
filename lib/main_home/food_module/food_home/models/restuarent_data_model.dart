class RestaurentHomeMainDataModel {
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
  // final String distance;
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
  final String showRating;
  final String note;

  RestaurentHomeMainDataModel(
      {required this.id,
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
      required this.showRating,
      required this.note});

  factory RestaurentHomeMainDataModel.fromJson(Map<String, dynamic> json) {
    return RestaurentHomeMainDataModel(
        id: json["id"] ?? '',
        isOnline: json['is_online'] ?? "N/A",
        isExclusive: json["is_exclusive"] ?? 'N/A',
        isTrending: json["is_trending"] ?? 'N/A',
        foodType: json["food_type"] ?? 'N/A',
        isProvidingOrderLater: json["is_providing_order_later"] ?? 'N/A',
        restaurantName: json["restaurant_name"] ?? 'N/A',
        secondaryMobile: json["secondary_mobile"] ?? 'N/A',
        minFoodPreparationTime: json["min_food_preparation_time"] ?? 'N/A',
        maxFoodPreparationTime: json["max_food_preparation_time"] ?? 'N/A',
        minDeliveryTime: json["min_delivery_time"] ?? 'N/A',
        maxDeliveryTime: json["max_delivery_time"] ?? 'N/A',
        minimumOrderAmount: json["minimum_order_amount"] ?? 'N/A',
        displayImage: json["display_image"] ?? 'N/A',
        latitude: json["latitude"] ?? 'N/A',
        longitude: json["longitude"] ?? 'N/A',
        rating: double.parse(json["rating"].toString()) ?? 0.0,
        isRecommended: json["is_recommended"] ?? 'N/A',
        isMostPopular: json["is_most_popular"] ?? 'N/A',
        pushNotificationToken: json["push_notification_token"] ?? 'N/A',
        mobileVerified: json["mobile_verified"] ?? 'N/A',
        gstNumber: json["gst_number"] ?? 'N/A',
        fssaiLicenseNumber: json["fssai_license_number"] ?? 'N/A',
        marketingExecutivesId: json["marketing_executives_id"] ?? 'N/A',
        deliveryRadius: json["delivery_radius"] ?? 'N/A',
        copiedToS3: json["copied_to_s3"] ?? 'N/A',
        registerThrough: json["register_through"] ?? 'N/A',
        isPetpoojaLinkedStore: json["is_petpooja_linked_store"] ?? 'N/A',
        petpoojaStoreId: json["petpooja_store_id"] ?? 'N/A',
        otp: json["otp"] ?? 'N/A',
        deliveryType: json["delivery_type"] ?? 'N/A',
        storeType: json["store_type"] ?? 'N/A',
        cateringProvide: json["catering_provide"] ?? 'N/A',
        mealpassProvide: json["mealpass_provide"] ?? 'N/A',
        taxApply: json["tax_apply"] ?? 'N/A',
        deleteAccount: json["delete_account"] ?? 'N/A',
        mainHomePageDisplay: json["main_home_page_display"] ?? 'N/A',
        mainHomePageTopOffer: json["main_home_page_top_offer"] ?? 'N/A',
        mainHomePageQuickPick: json["main_home_page_quick_pick"] ?? 'N/A',
        mainHomePageSpecial: json["main_home_page_special"] ?? 'N/A',
        mainHomePageDiscountOffer:
            json["main_home_page_discount_offer"] ?? 'N/A',
        discountOffer: json["discount_offer"] ?? '0.0',
        discountAmoutUpto: json['discount_amount_upto'] ?? "0.0",
        autoAcceptance: json["auto_acceptance"] ?? 'N/A',
        isOpened: json["is_opened"] ?? 'N/A',
        // distance: json["distance"] ?? 'N/A',
        isWorkingDay: json["is_working_day"] ?? 'N/A',
        weekName: json["week_name"] ?? 'N/A',
        fromTime: json["from_time"] ?? '',
        toTime: json["to_time"] ?? 'N/A',
        ordersCount: json["orders_count"] ?? 0,
        locationName: json["location_name"] ?? 'N/A',
        displayAddress: json["display_address"] ?? 'N/A',
        cuisineTypes: json["cuisine_types"] ?? 'N/A',
        nextAvailability: json["next_availability"] ?? 'N/A',
        isFavourite: json["is_favourite"] ?? 0,
        restaurantOffer: json["restaurant_offer"] ?? 'N/A',
        restaurantOfferTitle: json["restaurant_offer_title"] ?? 'N/A',
        applicableRestaurants: json["applicable_restaurants"] ?? 'N/A',
        trackStatus: json["track_status"] ?? 0,
        seoUrl: json["seo_url"] ?? 'N/A',
        showRating: json['show_rating'] ?? "",
        note: json['note'] ?? '');
  }
}
