import 'dart:convert';

GetCartData dataFromJson(String str) => GetCartData.fromJson(json.decode(str));

String dataToJson(GetCartData data) => json.encode(data.toJson());

class GetCartData {
  String id;
  String sessCartId;
  String restaurantsId;
  String foodIntervalId;
  String couponCode;
  String couponPromotionBy;
  dynamic subTotal;
  dynamic appliedTaxAmount;
  dynamic appliedDiscountAmount;
  DeliveryAddress deliveryAddress;
  String grandTotal;
  String customersAddressesId;
  String creationSource;
  String customersId;
  String createdAt;
  String updatedAt;
  String status;
  DateTime deliveryDate;
  String orderType;
  String preRequestId;
  String distance;
  String deliveryDistance;
  dynamic tipAmount;
  dynamic smileAmount;
  dynamic appliedPlusbenefitAmount;
  dynamic appliedGstTaxAmount;
  dynamic appliedSgstTaxAmount;
  dynamic appliedOtherTaxAmount;
  RestaurantInfo restaurantInfo;
  String city;
  dynamic numOfRatings;
  String rating;
  List<CartItem> cartItems;
  dynamic mainAmountForCommission;
  bool hasCouponDiscount;
  String couponDiscountMessage;
  dynamic appliedPlusbenefitPercenatge;
  dynamic appliedPlusbenefitDeliveryFeeAbovePrice;
  bool hasPlusbenefitDiscount;
  dynamic appliedDeliveryCharge;
  dynamic appliedDeliveryChargeTax;
  dynamic promotionWalletAmount;
  PlusoneSettings plusoneSettings;
  dynamic plusoneStatus;
  String paymentMode;
  SmileSettings smileSettings;
  String tipStatus;
  List<FreqDatum> freqData;
  bool orderLater;
  bool selfpick;
  bool tipToDriver;
  bool applyCoupon;
  String packingFee;
  String packingFeeCutoff;
  CancelDisclaimer cancelDisclaimer;
  String donationAmount;
  String isMembership;
  String membershipPlanAmount;
  String membershipPlanId;
  List<SpecialChargesModel> specialCharges;

  GetCartData(
      {required this.id,
      required this.sessCartId,
      required this.restaurantsId,
      required this.foodIntervalId,
      required this.couponCode,
      required this.couponPromotionBy,
      required this.subTotal,
      required this.appliedTaxAmount,
      required this.appliedDiscountAmount,
      required this.grandTotal,
      required this.customersAddressesId,
      required this.creationSource,
      required this.deliveryAddress,
      required this.customersId,
      required this.createdAt,
      required this.updatedAt,
      required this.status,
      required this.deliveryDate,
      required this.orderType,
      required this.preRequestId,
      required this.distance,
      required this.deliveryDistance,
      required this.tipAmount,
      required this.smileAmount,
      required this.appliedPlusbenefitAmount,
      required this.appliedGstTaxAmount,
      required this.appliedSgstTaxAmount,
      required this.appliedOtherTaxAmount,
      required this.restaurantInfo,
      required this.city,
      required this.numOfRatings,
      required this.rating,
      required this.cartItems,
      required this.mainAmountForCommission,
      required this.hasCouponDiscount,
      required this.couponDiscountMessage,
      required this.appliedPlusbenefitPercenatge,
      required this.appliedPlusbenefitDeliveryFeeAbovePrice,
      required this.hasPlusbenefitDiscount,
      required this.appliedDeliveryCharge,
      required this.appliedDeliveryChargeTax,
      required this.promotionWalletAmount,
      required this.plusoneSettings,
      required this.plusoneStatus,
      required this.paymentMode,
      required this.smileSettings,
      required this.tipStatus,
      required this.freqData,
      required this.orderLater,
      required this.selfpick,
      required this.tipToDriver,
      required this.applyCoupon,
      required this.cancelDisclaimer,
      required this.packingFee,
      required this.packingFeeCutoff,
      required this.donationAmount,
      required this.isMembership,
      required this.membershipPlanId,
      required this.membershipPlanAmount,
      required this.specialCharges});

  factory GetCartData.fromJson(Map<String, dynamic> json) => GetCartData(
      id: json["id"] ?? "",
      sessCartId: json["sess_cart_id"] ?? "",
      restaurantsId: json["restaurants_id"] ?? "",
      foodIntervalId: json["food_interval_id"] ?? "",
      couponCode: json["coupon_code"] ?? "",
      couponPromotionBy: json["coupon_promotion_by"] ?? "",
      subTotal: json["sub_total"] ?? "",
      appliedTaxAmount:
          double.parse(json["applied_tax_amount"].toString()) ?? 0.0,
      appliedDiscountAmount: json["applied_discount_amount"] ?? "",
      grandTotal: json["grand_total"].toString() ?? "",
      customersAddressesId: json["customers_addresses_id"] ?? "",
      creationSource: json["creation_source"] ?? "",
      customersId: json["customers_id"] ?? "",
      createdAt: json["created_at"] ?? "",
      updatedAt: json["updated_at"] ?? "",
      status: json["status"],
      deliveryDate: DateTime.parse(json["delivery_date"]),
      orderType: json["order_type"] ?? "",
      preRequestId: json["pre_request_id"] ?? "",
      distance: json["distance"] ?? "",
      deliveryDistance: json["delivery_distance"].toString(),
      tipAmount: json["tip_amount"] ?? '0.00',
      smileAmount: json["smile_amount"] ?? '0.00',
      appliedPlusbenefitAmount: json["applied_plusbenefit_amount"] ?? '0.00',
      appliedGstTaxAmount: json["applied_gst_tax_amount"] ?? '0.00',
      appliedSgstTaxAmount: json["applied_sgst_tax_amount"] ?? '0.00',
      appliedOtherTaxAmount: json["applied_other_tax_amount"] ?? '0.00',
      restaurantInfo: RestaurantInfo.fromJson(json["restaurant_info"]),
      city: json["city"] ?? "",
      numOfRatings: json["num_of_ratings"] ?? "",
      rating: json["rating"] ?? "",
      cartItems: List<CartItem>.from(
          json["cart_items"].map((x) => CartItem.fromJson(x))),
      mainAmountForCommission: json["main_amount_for_commission"],
      deliveryAddress: json["delivery_address"] == null
          ? DeliveryAddress(
              id: "",
              customerName: "",
              customersId: "",
              addressType: "",
              addressTypeText: "",
              addressDescription: "",
              address: "",
              doorNo: "",
              landmark: "",
              latitude: "",
              longitude: "",
              contactNumber: "",
              createdAt: "",
              updatedAt: "",
              status: "")
          : DeliveryAddress.fromJson(json["delivery_address"]),
      hasCouponDiscount: json["has_coupon_discount"] ?? "",
      couponDiscountMessage: json["coupon_discount_message"] ?? "",
      appliedPlusbenefitPercenatge:
          json["applied_plusbenefit_percenatge"] ?? "",
      appliedPlusbenefitDeliveryFeeAbovePrice:
          json["applied_plusbenefit_delivery_fee_above_price"] ?? "",
      hasPlusbenefitDiscount: json["has_plusbenefit_discount"] ?? "",
      appliedDeliveryCharge: json["applied_delivery_charge"] ?? "",
      appliedDeliveryChargeTax: json["applied_delivery_charge_tax"] ?? "",
      promotionWalletAmount: json["promotion_wallet_amount"] ?? "",
      plusoneSettings: PlusoneSettings.fromJson(json["plusone_settings"]),
      plusoneStatus: json["plusone_status"] ?? "",
      paymentMode: json["payment_mode"] ?? "",
      smileSettings: SmileSettings.fromJson(json["smile_settings"]),
      tipStatus: json["tip_status"] ?? "",
      freqData: List<FreqDatum>.from(
          json["freq_data"].map((x) => FreqDatum.fromJson(x))),
      specialCharges: json["special_charges"] == null
          ? []
          : List<SpecialChargesModel>.from(json["special_charges"]
              .map((x) => SpecialChargesModel.fromJson(x))),
      orderLater: json["order_later"] ?? "",
      selfpick: json["selfpick"] ?? "",
      tipToDriver: json["tip_to_driver"] ?? '0',
      applyCoupon: json["apply_coupon"] ?? '0',
      cancelDisclaimer: CancelDisclaimer.fromJson(json["cancel_disclaimer"]),
      packingFee: json['packing_fee'] ?? '0',
      packingFeeCutoff: json['packing_fee_cutoff'] ?? '0',
      donationAmount: json['donation_amount'] ?? '0.00',
      isMembership: json['is_membership'] ?? "",
      membershipPlanId: json['membership_plan_id'] ?? "0",
      membershipPlanAmount: json['membership_plan_amount'] == null ||
              json['membership_plan_amount'] == ''
          ? '0.00'
          : json['membership_plan_amount'].toString());

  Map<String, dynamic> toJson() => {
        "id": id,
        "sess_cart_id": sessCartId,
        "restaurants_id": restaurantsId,
        "food_interval_id": foodIntervalId,
        "coupon_code": couponCode,
        "coupon_promotion_by": couponPromotionBy,
        "sub_total": subTotal,
        "applied_tax_amount": appliedTaxAmount,
        "applied_discount_amount": appliedDiscountAmount,
        "grand_total": grandTotal,
        "customers_addresses_id": customersAddressesId,
        "creation_source": creationSource,
        "customers_id": customersId,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "status": status,
        "delivery_date":
            "${deliveryDate.year.toString().padLeft(4, '0')}-${deliveryDate.month.toString().padLeft(2, '0')}-${deliveryDate.day.toString().padLeft(2, '0')}",
        "order_type": orderType,
        "pre_request_id": preRequestId,
        "distance": distance,
        "delivery_distance": deliveryDistance,
        "tip_amount": tipAmount,
        "smile_amount": smileAmount,
        "applied_plusbenefit_amount": appliedPlusbenefitAmount,
        "applied_gst_tax_amount": appliedGstTaxAmount,
        "applied_sgst_tax_amount": appliedSgstTaxAmount,
        "applied_other_tax_amount": appliedOtherTaxAmount,
        "restaurant_info": restaurantInfo.toJson(),
        "city": city,
        "num_of_ratings": numOfRatings,
        "rating": rating,
        "cart_items": List<dynamic>.from(cartItems.map((x) => x.toJson())),
        "main_amount_for_commission": mainAmountForCommission,
        "delivery_address": deliveryAddress.toJson(),
        "has_coupon_discount": hasCouponDiscount,
        "coupon_discount_message": couponDiscountMessage,
        "applied_plusbenefit_percenatge": appliedPlusbenefitPercenatge,
        "applied_plusbenefit_delivery_fee_above_price":
            appliedPlusbenefitDeliveryFeeAbovePrice,
        "has_plusbenefit_discount": hasPlusbenefitDiscount,
        "applied_delivery_charge": appliedDeliveryCharge,
        "applied_delivery_charge_tax": appliedDeliveryChargeTax,
        "promotion_wallet_amount": promotionWalletAmount,
        "plusone_settings": plusoneSettings.toJson(),
        "plusone_status": plusoneStatus,
        "payment_mode": paymentMode,
        "smile_settings": smileSettings.toJson(),
        "tip_status": tipStatus,
        "freq_data": List<dynamic>.from(freqData.map((x) => x.toJson())),
        'special_charges':
            List<dynamic>.from(specialCharges.map((x) => x.toJson())),
        "order_later": orderLater,
        "selfpick": selfpick,
        "tip_to_driver": tipToDriver,
        "apply_coupon": applyCoupon,
        "cancel_disclaimer": cancelDisclaimer.toJson(),
        "packing_fee_cutoff": packingFeeCutoff,
        "packing_fee": packingFee,
        'donation_amount': donationAmount,
        'is_membership': isMembership,
        'membership_plan_id': membershipPlanId,
        'membership_plan_amount': membershipPlanAmount
      };
}

class SpecialChargesModel {
  final String id;
  final String citiesId;
  final String chargeName;
  final String chargeType;
  final String chargeAmount;
  final String chargeApplyAbove;
  final String status;
  final String createdAt;
  final String updatedAt;
  final String displayChargeType;
  final String appliedSpecialChargeAmount;

  SpecialChargesModel({
    required this.id,
    required this.citiesId,
    required this.chargeName,
    required this.chargeType,
    required this.chargeAmount,
    required this.chargeApplyAbove,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.displayChargeType,
    required this.appliedSpecialChargeAmount,
  });

  factory SpecialChargesModel.fromJson(Map<String, dynamic> json) =>
      SpecialChargesModel(
        id: json["id"] ?? "",
        citiesId: json["cities_id"] ?? "",
        chargeName: json["charge_name"] ?? "",
        chargeType: json["charge_type"] ?? "",
        chargeAmount: json["charge_amount"] ?? "",
        chargeApplyAbove: json["charge_apply_above"] ?? "",
        status: json["status"] ?? "",
        createdAt: json["created_at"] ?? "",
        updatedAt: json["updated_at"] ?? "",
        displayChargeType: json["display_charge_type"] ?? "",
        appliedSpecialChargeAmount:
            json["applied_special_charge_amount"].toString() ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "cities_id": citiesId,
        "charge_name": chargeName,
        "charge_type": chargeType,
        "charge_amount": chargeAmount,
        "charge_apply_above": chargeApplyAbove,
        "status": status,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "display_charge_type": displayChargeType,
        "applied_special_charge_amount": appliedSpecialChargeAmount,
      };
}

class CancelDisclaimer {
  String id;
  String name;
  String description;

  CancelDisclaimer({
    required this.id,
    required this.name,
    required this.description,
  });

  factory CancelDisclaimer.fromJson(Map<String, dynamic> json) =>
      CancelDisclaimer(
        id: json["id"] ?? '',
        name: json["name"] ?? '',
        description: json["description"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
      };
}

class CartItem {
  String id;
  String tempCartId;
  String restaurantFoodItemsId;
  String restaurantFoodItemOptionsId;
  String restaurantFoodItemAddonsId;
  String qty;
  String createdAt;
  String updatedAt;
  String status;
  String image;
  String productMasterId;
  String restaurantFoodOptionsName;
  String restaurantFoodItemAddonsNames;
  dynamic applicablePrice;
  dynamic displayActualPrice;
  dynamic actualPrice;
  String weight;
  String adminCommissionPercentage;
  dynamic adminCommissionAmount;
  String itemName;
  dynamic addOnsAmount;
  dynamic addOnsAmountWithoutTax;
  List<dynamic> addOns;
  String foodType;
  String followingIndividualItemTax;
  String itemTaxPercentage;
  dynamic itemTaxAmount;
  dynamic totalAmount;
  dynamic subTotalWithoutTax;

  CartItem({
    required this.id,
    required this.tempCartId,
    required this.restaurantFoodItemsId,
    required this.restaurantFoodItemOptionsId,
    required this.restaurantFoodItemAddonsId,
    required this.qty,
    required this.createdAt,
    required this.updatedAt,
    required this.status,
    required this.image,
    required this.productMasterId,
    required this.restaurantFoodOptionsName,
    required this.restaurantFoodItemAddonsNames,
    required this.applicablePrice,
    required this.displayActualPrice,
    required this.actualPrice,
    required this.weight,
    required this.adminCommissionPercentage,
    required this.adminCommissionAmount,
    required this.itemName,
    required this.addOnsAmount,
    required this.addOnsAmountWithoutTax,
    required this.addOns,
    required this.foodType,
    required this.followingIndividualItemTax,
    required this.itemTaxPercentage,
    required this.itemTaxAmount,
    required this.totalAmount,
    required this.subTotalWithoutTax,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        id: json["id"] ?? "",
        tempCartId: json["temp_cart_id"] ?? "",
        restaurantFoodItemsId: json["restaurant_food_items_id"] ?? "",
        restaurantFoodItemOptionsId:
            json["restaurant_food_item_options_id"] ?? "",
        restaurantFoodItemAddonsId:
            json["restaurant_food_item_addons_id"] ?? "",
        qty: json["qty"] ?? "",
        createdAt: json["created_at"] ?? "",
        updatedAt: json["updated_at"] ?? "",
        status: json["status"] ?? "",
        image: json["image"] ?? "",
        productMasterId: json["product_master_id"] ?? "",
        restaurantFoodOptionsName: json["restaurant_food_options_name"] ?? "",
        restaurantFoodItemAddonsNames:
            json["restaurant_food_item_addons_names"] ?? "",
        applicablePrice: json["applicable_price"] ?? "",
        actualPrice: json['actual_price'] ?? "",
        displayActualPrice: json['display_actual_price'] ?? "",
        weight: json["weight"] ?? "",
        adminCommissionPercentage: json["admin_commission_percentage"] ?? "",
        adminCommissionAmount: json["admin_commission_amount"] ?? "",
        itemName: json["item_name"] ?? "",
        addOnsAmount: json["add_ons_amount"] ?? "",
        addOnsAmountWithoutTax: json["add_ons_amount_without_tax"] ?? "",
        addOns: List<dynamic>.from(json["add_ons"].map((x) => x)),
        foodType: json["food_type"],
        followingIndividualItemTax: json["following_individual_item_tax"] ?? "",
        itemTaxPercentage: json["item_tax_percentage"] ?? "",
        itemTaxAmount: json["item_tax_amount"] ?? "",
        totalAmount: json["total_amount"] ?? "",
        subTotalWithoutTax: json["sub_total_without_tax"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "temp_cart_id": tempCartId,
        "restaurant_food_items_id": restaurantFoodItemsId,
        "restaurant_food_item_options_id": restaurantFoodItemOptionsId,
        "restaurant_food_item_addons_id": restaurantFoodItemAddonsId,
        "qty": qty,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "status": status,
        "image": image,
        "product_master_id": productMasterId,
        "restaurant_food_options_name": restaurantFoodOptionsName,
        "restaurant_food_item_addons_names": restaurantFoodItemAddonsNames,
        "applicable_price": applicablePrice,
        "display_actual_price": displayActualPrice,
        "actual_price": actualPrice,
        "weight": weight,
        "admin_commission_percentage": adminCommissionPercentage,
        "admin_commission_amount": adminCommissionAmount,
        "item_name": itemName,
        "add_ons_amount": addOnsAmount,
        "add_ons_amount_without_tax": addOnsAmountWithoutTax,
        "add_ons": List<dynamic>.from(addOns.map((x) => x)),
        "food_type": foodType,
        "following_individual_item_tax": followingIndividualItemTax,
        "item_tax_percentage": itemTaxPercentage,
        "item_tax_amount": itemTaxAmount,
        "total_amount": totalAmount,
        "sub_total_without_tax": subTotalWithoutTax,
      };
}

class DeliveryAddress {
  String id;
  String customerName;
  String customersId;
  String addressType;
  String addressTypeText;
  String addressDescription;
  String address;
  String doorNo;
  String landmark;
  String latitude;
  String longitude;
  String contactNumber;
  String createdAt;
  String updatedAt;
  String status;

  DeliveryAddress({
    required this.id,
    required this.customerName,
    required this.customersId,
    required this.addressType,
    required this.addressTypeText,
    required this.addressDescription,
    required this.address,
    required this.doorNo,
    required this.landmark,
    required this.latitude,
    required this.longitude,
    required this.contactNumber,
    required this.createdAt,
    required this.updatedAt,
    required this.status,
  });

  factory DeliveryAddress.fromJson(Map<String, dynamic> json) =>
      DeliveryAddress(
        customerName: json['customer_name'] ?? 'N/A',
        id: json["id"] ?? "",
        customersId: json["customers_id"] ?? "",
        addressType: json["address_type"] ?? "",
        addressTypeText: json["address_type_text"] ?? "",
        addressDescription: json["address_description"] ?? "",
        address: json["address"] ?? "",
        doorNo: json["door_no"] ?? "",
        landmark: json["landmark"] ?? "",
        latitude: json["latitude"] ?? "",
        longitude: json["longitude"] ?? "",
        contactNumber: json["contact_number"] ?? "",
        createdAt: json["created_at"] ?? "",
        updatedAt: json["updated_at"] ?? "",
        status: json["status"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "customer_name": customerName,
        "customers_id": customersId,
        "address_type": addressType,
        "address_type_text": addressTypeText,
        "address_description": addressDescription,
        "address": address,
        "door_no": doorNo,
        "landmark": landmark,
        "latitude": latitude,
        "longitude": longitude,
        "contact_number": contactNumber,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "status": status,
      };
}

class FreqDatum {
  String id;
  String restaurantsId;
  String productMasterId;
  String restaurantCategoriesId;
  String restaurantSubcategoriesId;
  String stock;
  String itemName;
  dynamic actualPrice;
  dynamic offerPercentage;
  String description;
  String availableFromTime;
  String availableToTime;
  String image;
  String isRecommened;
  String foodType;
  bool available;
  String taxPercentage;
  String adminCommissionPercentage;
  String weight;
  String createdAt;
  String updatedAt;
  String status;
  String copiedToS3;
  String petpoojaItemId;
  String aliasName;
  String weightMart;
  String gst;
  String sgst;
  String otherCharges;
  String inflatedPrice;
  String serves;
  bool wishStatus;
  List<MultipleImage> multipleImages;
  String subcategoryName;
  String isRestaurantOpened;
  String itemAvailability;
  String nextAvailability;
  double applicablePrice;
  List<dynamic> addOns;
  List<dynamic> options;
  String displayItemName;
  dynamic displayActualPrice;
  String isPetpoojaLinkedStore;
  String categoryName;
  List<dynamic> tempCartObj;

  FreqDatum({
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
    required this.isRecommened,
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
    required this.wishStatus,
    required this.multipleImages,
    required this.subcategoryName,
    required this.isRestaurantOpened,
    required this.itemAvailability,
    required this.nextAvailability,
    required this.applicablePrice,
    required this.addOns,
    required this.options,
    required this.displayItemName,
    required this.displayActualPrice,
    required this.isPetpoojaLinkedStore,
    required this.categoryName,
    required this.tempCartObj,
  });

  factory FreqDatum.fromJson(Map<String, dynamic> json) => FreqDatum(
        id: json["id"] ?? "",
        restaurantsId: json["restaurants_id"] ?? "",
        productMasterId: json["product_master_id"] ?? "",
        restaurantCategoriesId: json["restaurant_categories_id"] ?? "",
        restaurantSubcategoriesId: json["restaurant_subcategories_id"] ?? "",
        stock: json["stock"] ?? "",
        itemName: json["item_name"] ?? "",
        actualPrice: json["actual_price"] ?? "",
        offerPercentage: json["offer_percentage"] ?? "",
        description: json["description"] ?? "",
        availableFromTime: json["available_from_time"] ?? "",
        availableToTime: json["available_to_time"] ?? "",
        image: json["image"] ?? "",
        isRecommened: json["is_recommened"] ?? "",
        foodType: json["food_type"] ?? "",
        available: json["available"] ?? "",
        taxPercentage: json["tax_percentage"] ?? "",
        adminCommissionPercentage: json["admin_commission_percentage"] ?? "",
        weight: json["weight"] ?? "",
        createdAt: json["created_at"] ?? "",
        updatedAt: json["updated_at"] ?? "",
        status: json["status"] ?? "",
        copiedToS3: json["copied_to_s3"] ?? "",
        petpoojaItemId: json["petpooja_item_id"] ?? "",
        aliasName: json["alias_name"] ?? "",
        weightMart: json["weight_mart"] ?? "",
        gst: json["gst"] ?? "",
        sgst: json["sgst"] ?? "",
        otherCharges: json["other_charges"] ?? "",
        inflatedPrice: json["inflated_price"] ?? "",
        serves: json["serves"] ?? "",
        wishStatus: json["wish_status"] ?? "",
        multipleImages: List<MultipleImage>.from(
            json["multiple_images"].map((x) => MultipleImage.fromJson(x))),
        subcategoryName: json["subcategory_name"] ?? "",
        isRestaurantOpened: json["is_restaurant_opened"] ?? "",
        itemAvailability: json["item_availability"] ?? "",
        nextAvailability: json["next_availability"] ?? "",
        applicablePrice:
            double.parse(json["applicable_price"].toString()) ?? 0.0,
        addOns: List<dynamic>.from(json["add_ons"].map((x) => x)),
        options: List<dynamic>.from(json["options"].map((x) => x)),
        displayItemName: json["display_item_name"] ?? "",
        displayActualPrice: json["display_actual_price"] ?? "",
        isPetpoojaLinkedStore: json["is_petpooja_linked_store"] ?? "",
        categoryName: json["category_name"] ?? "",
        tempCartObj: List<dynamic>.from(json["temp_cart_obj"].map((x) => x)),
      );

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
        "wish_status": wishStatus,
        "multiple_images":
            List<dynamic>.from(multipleImages.map((x) => x.toJson())),
        "subcategory_name": subcategoryName,
        "is_restaurant_opened": isRestaurantOpened,
        "item_availability": itemAvailability,
        "next_availability": nextAvailability,
        "applicable_price": applicablePrice,
        "add_ons": List<dynamic>.from(addOns.map((x) => x)),
        "options": List<dynamic>.from(options.map((x) => x)),
        "display_item_name": displayItemName,
        "display_actual_price": displayActualPrice,
        "is_petpooja_linked_store": isPetpoojaLinkedStore,
        "category_name": categoryName,
        "temp_cart_obj": List<dynamic>.from(tempCartObj.map((x) => x)),
      };
}

class MultipleImage {
  String restaurantsId;
  String restaurantFoodItemId;
  String image;

  MultipleImage({
    required this.restaurantsId,
    required this.restaurantFoodItemId,
    required this.image,
  });

  factory MultipleImage.fromJson(Map<String, dynamic> json) => MultipleImage(
        restaurantsId: json["restaurants_id"] ?? "",
        restaurantFoodItemId: json["restaurant_food_item_id"] ?? "",
        image: json["image"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "restaurants_id": restaurantsId,
        "restaurant_food_item_id": restaurantFoodItemId,
        "image": image,
      };
}

class PlusoneSettings {
  String id;
  String amount;
  String cutoffAmount;
  String durationMonths;
  String deliveryFee;
  String deliveryFeeAbovePrice;
  String discountPercentage;
  String updatedAt;
  String status;

  PlusoneSettings({
    required this.id,
    required this.amount,
    required this.cutoffAmount,
    required this.durationMonths,
    required this.deliveryFee,
    required this.deliveryFeeAbovePrice,
    required this.discountPercentage,
    required this.updatedAt,
    required this.status,
  });

  factory PlusoneSettings.fromJson(Map<String, dynamic> json) =>
      PlusoneSettings(
        id: json["id"] ?? "",
        amount: json["amount"] ?? "",
        cutoffAmount: json["cutoff_amount"] ?? "",
        durationMonths: json["duration_months"] ?? "",
        deliveryFee: json["delivery_fee"] ?? "",
        deliveryFeeAbovePrice: json["delivery_fee_above_price"] ?? "",
        discountPercentage: json["discount_percentage"] ?? "",
        updatedAt: json["updated_at"] ?? "",
        status: json["status"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "amount": amount,
        "cutoff_amount": cutoffAmount,
        "duration_months": durationMonths,
        "delivery_fee": deliveryFee,
        "delivery_fee_above_price": deliveryFeeAbovePrice,
        "discount_percentage": discountPercentage,
        "updated_at": updatedAt,
        "status": status,
      };
}

class RestaurantInfo {
  String name;
  String weekName;
  String deliveryType;
  String fromTime;
  String toTime;
  String minFoodPreparationTime;
  String maxFoodPreparationTime;
  String fssaiLicenseNumber;
  String isProvidingOrderLater;
  String displayAddress;
  String latitude;
  String longitude;
  String seoUrl;
  String minimumOrderAmount;
  String displayImage;
  String cuisineTypes;

  RestaurantInfo({
    required this.name,
    required this.weekName,
    required this.deliveryType,
    required this.fromTime,
    required this.toTime,
    required this.minFoodPreparationTime,
    required this.maxFoodPreparationTime,
    required this.fssaiLicenseNumber,
    required this.isProvidingOrderLater,
    required this.displayAddress,
    required this.latitude,
    required this.longitude,
    required this.seoUrl,
    required this.minimumOrderAmount,
    required this.displayImage,
    required this.cuisineTypes,
  });

  factory RestaurantInfo.fromJson(Map<String, dynamic> json) => RestaurantInfo(
        name: json["name"] ?? "",
        weekName: json["week_name"] ?? "",
        deliveryType: json["delivery_type"] ?? "",
        fromTime: json["from_time"] ?? "",
        toTime: json["to_time"] ?? "",
        minFoodPreparationTime: json["min_food_preparation_time"] ?? "",
        maxFoodPreparationTime: json["max_food_preparation_time"] ?? "",
        fssaiLicenseNumber: json["fssai_license_number"] ?? "",
        isProvidingOrderLater: json["is_providing_order_later"] ?? "",
        displayAddress: json["display_address"] ?? "",
        latitude: json["latitude"] ?? "",
        longitude: json["longitude"] ?? "",
        seoUrl: json["seo_url"] ?? "",
        minimumOrderAmount: json["minimum_order_amount"] ?? "",
        displayImage: json["display_image"] ?? "",
        cuisineTypes: json["cuisine_types"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "week_name": weekName,
        "delivery_type": deliveryType,
        "from_time": fromTime,
        "to_time": toTime,
        "min_food_preparation_time": minFoodPreparationTime,
        "max_food_preparation_time": maxFoodPreparationTime,
        "fssai_license_number": fssaiLicenseNumber,
        "is_providing_order_later": isProvidingOrderLater,
        "display_address": displayAddress,
        "latitude": latitude,
        "longitude": longitude,
        "seo_url": seoUrl,
        "minimum_order_amount": minimumOrderAmount,
        "display_image": displayImage,
        "cuisine_types": cuisineTypes,
      };
}

class SmileSettings {
  String id;
  String amount;
  String updatedAt;
  String status;

  SmileSettings({
    required this.id,
    required this.amount,
    required this.updatedAt,
    required this.status,
  });

  factory SmileSettings.fromJson(Map<String, dynamic> json) => SmileSettings(
        id: json["id"] ?? "",
        amount: json["amount"] ?? "",
        updatedAt: json["updated_at"] ?? "",
        status: json["status"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "amount": amount,
        "updated_at": updatedAt,
        "status": status,
      };
}
