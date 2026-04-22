class DishesListDataModel {
  final String id;
  final String restaurantsId;
  final String productMasterId;
  final String restaurantCategoriesId;
  final String restaurantSubcategoriesId;
  final String stock;
  final String itemName;
  final String actualPrice;
  final String offerPercentage;
  final String description;
  final String availableFromTime;
  final String availableToTime;
  final String image;
  final String isRecommended;
  final String foodType;
  final bool available;
  final String taxPercentage;
  final String adminCommissionPercentage;
  final String weight;
  final String createdAt;
  final String updatedAt;
  final String status;
  final String copiedToS3;
  final String petpoojaItemId;
  final String aliasName;
  final String weightMart;
  final String gst;
  final String sgst;
  final String otherCharges;
  final String inflatedPrice;
  final String serves;
  final String type;
  final String counts;
  final String avgRating;
  final String ratingsCount;
  final String adminOfferPercentage;
  final String seoUrl;
  final String address;
  final String restaurantName;
  final String distance;
  final String deliveryRadius;
  final String itemAvailability;
  final String seoUrlForMobile;
  final String ordersCount;
  final String applicablePrice;
  final String displayItemName;
  final String displayActualPrice;
  final String categoryName;
  // final List<dynamic> tempCartObj;

  DishesListDataModel({
    required this.id,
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
    required this.isRecommended,
    required this.foodType,
    required this.available,
    required this.taxPercentage,
    required this.adminCommissionPercentage,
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
    required this.ratingsCount,
    required this.adminOfferPercentage,
    required this.seoUrl,
    required this.address,
    required this.restaurantName,
    required this.distance,
    required this.deliveryRadius,
    required this.itemAvailability,
    required this.seoUrlForMobile,
    required this.ordersCount,
    required this.applicablePrice,
    required this.displayItemName,
    required this.displayActualPrice,
    required this.categoryName,
    // required this.tempCartObj,
  });

  factory DishesListDataModel.fromJson(Map<String, dynamic> json) {
    return DishesListDataModel(
      id: json["id"],
      restaurantsId: json["restaurants_id"] ?? 'NA',
      productMasterId: json["product_master_id"] ?? 'NA',
      restaurantCategoriesId: json["restaurant_categories_id"] ?? 'NA',
      restaurantSubcategoriesId: json["restaurant_subcategories_id"] ?? 'NA',
      stock: json["stock"] ?? '',
      itemName: json["item_name"] ?? '',
      actualPrice: json["actual_price"].toString(),
      offerPercentage: json["offer_percentage"].toString(),
      description: json["description"] ?? '',
      availableFromTime: json["available_from_time"] ?? 'NA',
      availableToTime: json["available_to_time"] ?? 'NA',
      image: json["image"] ?? 'NA',
      isRecommended: json["is_recommened"] ?? 'NA',
      foodType: json["food_type"] ?? 'NA',
      available: json["available"] ?? false,
      taxPercentage: json["tax_percentage"] ?? 'NA',
      adminCommissionPercentage: json["admin_commission_percentage"] ?? 'NA',
      weight: json["weight"] ?? 'NA',
      createdAt: json["created_at"] ?? 'NA',
      updatedAt: json["updated_at"] ?? 'NA',
      status: json["status"] ?? 'NA',
      copiedToS3: json["copied_to_s3"] ?? 'NA',
      petpoojaItemId: json["petpooja_item_id"] ?? 'NA',
      aliasName: json["alias_name"] ?? 'NA',
      weightMart: json["weight_mart"] ?? 'NA',
      gst: json["gst"] ?? 'NA',
      sgst: json["sgst"] ?? 'NA',
      otherCharges: json["other_charges"] ?? 'NA',
      inflatedPrice: json["inflated_price"] ?? 'NA',
      serves: json["serves"] ?? 'NA',
      type: json["type"] ?? 'NA',
      counts: json["counts"] ?? 'NA',
      avgRating: json["avg_rating"] ?? 'NA',
      ratingsCount: json["ratings_count"] ?? 'NA',
      adminOfferPercentage: json["admin_offer_percentage"] ?? 'NA',
      seoUrl: json["seo_url"] ?? 'NA',
      address: json["address"] ?? 'NA',
      restaurantName: json["restaurant_name"] ?? 'NA',
      distance: json["distance"] ?? 'NA',
      deliveryRadius: json["delivery_radius"] ?? 'NA',
      itemAvailability: json['item_availability'] ?? '',
      seoUrlForMobile: json["seo_url_for_mobile"] ?? 'NA',
      ordersCount: json["orders_count"].toString(),
      applicablePrice: json["applicable_price"].toString(),
      displayItemName: json["display_item_name"] ?? '',
      displayActualPrice: json["display_actual_price"].toString(),
      categoryName: json["category_name"] ?? 'NA',
      // tempCartObj: json["temp_cart_obj"] ?? [],
    );
  }
}
