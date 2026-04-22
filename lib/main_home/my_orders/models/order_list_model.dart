class OrdersListDataModel {
  final String refId;
  final String rejectedReason;
  final String restaurantRating;
  final String restaurantFeedBack;
  final String deliveryPersonFeedback;
  final String deliveryPersonRating;
  final String serviceDateTime;
  final String orderType;
  final String selfPickAccepted;
  final String serviceDate;
  final String paymentMode;
  final String subTotal;
  final String appliedTaxAmount;
  final String appliedDeliveryCharge;
  final String grandTotal;
  final String paymentStatus;
  final String serviceStatus;
  final String deliveredAt;
  final String isProvidedFeedback;
  final String deliveryPersonName;
  final String deliveryPersonContactNumber;
  final String deliveryPersonsId;
  final bool mart;
  final String restaurantName;
  final OrdersDisclaimer ordersDisclaimer;
  final String deliveryAddress;
  final String displayImage;
  final String deliveryBoyImage;
  final List<CartItem> cartItems;
  final String cartItemsTxt;
  final int cancelButtonDisplay;
  final String paymentStatusBootstrapClass;
  final String refundAmountText;
  final String deliveryOtp;

  OrdersListDataModel(
      {required this.refId,
      required this.rejectedReason,
      required this.restaurantRating,
      required this.restaurantFeedBack,
      required this.deliveryPersonFeedback,
      required this.deliveryPersonRating,
      required this.serviceDateTime,
      required this.orderType,
      required this.selfPickAccepted,
      required this.serviceDate,
      required this.paymentMode,
      required this.subTotal,
      required this.appliedTaxAmount,
      required this.appliedDeliveryCharge,
      required this.grandTotal,
      required this.paymentStatus,
      required this.serviceStatus,
      required this.deliveredAt,
      required this.isProvidedFeedback,
      required this.deliveryPersonName,
      required this.deliveryPersonContactNumber,
      required this.deliveryPersonsId,
      required this.mart,
      required this.restaurantName,
      required this.ordersDisclaimer,
      required this.deliveryAddress,
      required this.displayImage,
      required this.deliveryBoyImage,
      required this.cartItems,
      required this.cartItemsTxt,
      required this.cancelButtonDisplay,
      required this.paymentStatusBootstrapClass,
      required this.refundAmountText,
      required this.deliveryOtp});

  factory OrdersListDataModel.fromJson(Map<String, dynamic> json) {
    return OrdersListDataModel(
        refId: json['ref_id'] ?? '',
        rejectedReason: json['rejected_reason'] ?? '',
        restaurantRating: json['restaurant_rating'] ?? '',
        restaurantFeedBack: json['restaurant_feed_back'] ?? '',
        deliveryPersonFeedback: json['delivery_person_feedback'] ?? '',
        deliveryPersonRating: json['delivery_person_rating'] ?? '',
        serviceDateTime: json['service_date_time'] ?? '',
        orderType: json['order_type'] ?? '',
        selfPickAccepted: json['self_pick_accepted'] ?? '',
        serviceDate: json['service_date'] ?? '',
        paymentMode: json['payment_mode'] ?? '',
        subTotal: json['sub_total'] ?? '',
        appliedTaxAmount: json['applied_tax_amount'] ?? '',
        appliedDeliveryCharge: json['applied_delivery_charge'] ?? '',
        grandTotal: json['grand_total'] ?? '',
        paymentStatus: json['payment_status'] ?? '',
        serviceStatus: json['service_status'] ?? '',
        deliveredAt: json['delivered_at'] ?? '',
        isProvidedFeedback: json['is_provided_feedback'] ?? '',
        deliveryPersonName: json['delivery_person_name'] ?? '',
        deliveryPersonContactNumber:
            json['delivery_person_contact_number'] ?? '',
        deliveryPersonsId: json['delivery_persons_id'] ?? '',
        mart: json['mart'] ?? false,
        restaurantName: json['restaurant_name'] ?? '',
        ordersDisclaimer: OrdersDisclaimer.fromJson(json['orders_disclaimer']),
        deliveryAddress: json['delivery_address'] ?? '',
        displayImage: json['display_image'] ?? '',
        deliveryBoyImage: json['delivery_boy_image'] ?? '',
        cartItems: List<CartItem>.from(
          json['cart_items'].map((item) => CartItem.fromJson(item)),
        ),
        cartItemsTxt: json['cart_items_txt'] ?? '',
        cancelButtonDisplay: json['cancel_button_display'] ?? 0,
        paymentStatusBootstrapClass:
            json['payment_status_bootstrap_class'] ?? '',
        refundAmountText: json['refund_amount_text'] ?? '',
        deliveryOtp: json['delivery_otp'] ?? "");
  }
}

class OrdersDisclaimer {
  final String id;
  final String name;
  final String description;

  OrdersDisclaimer({
    required this.id,
    required this.name,
    required this.description,
  });

  factory OrdersDisclaimer.fromJson(Map<String, dynamic> json) {
    return OrdersDisclaimer(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
    );
  }
}

class CartItem {
  final String restaurantFoodItemsId;
  final String restaurantFoodItemOptionsId;
  final String restaurantFoodItemAddonsId;
  final dynamic applicablePrice;
  final String qty;
  final String restaurantFoodItemsName;
  final String restaurantFoodItemAddonsNames;
  final String appliedTaxAmount;
  final String taxPercentage;
  final List<AddonItem> addonsJson;
  final String addOnsAmount;
  final String totalAmount;
  final String adminCommissionAmount;
  final String adminCommissionPercentage;
  final String serviceOrderItemId;
  final String foodType;
  final String offerPercentage;
  final String image;
  final String followingIndividualItemTax;

  CartItem({
    required this.restaurantFoodItemsId,
    required this.restaurantFoodItemOptionsId,
    required this.restaurantFoodItemAddonsId,
    required this.applicablePrice,
    required this.qty,
    required this.restaurantFoodItemsName,
    required this.restaurantFoodItemAddonsNames,
    required this.appliedTaxAmount,
    required this.taxPercentage,
    required this.addonsJson,
    required this.addOnsAmount,
    required this.totalAmount,
    required this.adminCommissionAmount,
    required this.adminCommissionPercentage,
    required this.serviceOrderItemId,
    required this.foodType,
    required this.offerPercentage,
    required this.image,
    required this.followingIndividualItemTax,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      restaurantFoodItemsId: json['restaurant_food_items_id'] ?? '',
      restaurantFoodItemOptionsId:
          json['restaurant_food_item_options_id'] ?? '',
      restaurantFoodItemAddonsId: json['restaurant_food_item_addons_id'] ?? '',
      applicablePrice: json['applicable_price'] ?? '0.00',
      qty: json['qty'] ?? '',
      restaurantFoodItemsName: json['restaurant_food_items_name'] ?? '',
      restaurantFoodItemAddonsNames:
          json['restaurant_food_item_addons_names'] ?? '',
      appliedTaxAmount: json['applied_tax_amount'] ?? '',
      taxPercentage: json['tax_percentage'] ?? '',
      addonsJson: List<AddonItem>.from(
        json['addons_json'].map((addon) => AddonItem.fromJson(addon)),
      ),
      addOnsAmount: json['add_ons_amount'] ?? '',
      totalAmount: json['total_amount'] ?? '',
      adminCommissionAmount: json['admin_commission_amount'] ?? '',
      adminCommissionPercentage: json['admin_commission_percentage'] ?? '',
      serviceOrderItemId: json['service_order_item_id'] ?? '',
      foodType: json['food_type'] ?? '',
      offerPercentage: json['offer_percentage'] ?? '',
      image: json['image'] ?? '',
      followingIndividualItemTax: json['following_individual_item_tax'] ?? '',
    );
  }
}

class AddonItem {
  final String itemName;
  final String price;
  final String qty;
  final String taxPercentage;
  final dynamic taxAmount;
  final dynamic totalAmount;

  AddonItem({
    required this.itemName,
    required this.price,
    required this.qty,
    required this.taxPercentage,
    required this.taxAmount,
    required this.totalAmount,
  });

  factory AddonItem.fromJson(Map<String, dynamic> json) {
    return AddonItem(
      itemName: json['item_name'] ?? '',
      price: json['price'] ?? '',
      qty: json['qty'] ?? '',
      taxPercentage: json['tax_percentage'] ?? '',
      taxAmount: json['tax_amount'] ?? '0.00',
      totalAmount: json['total_amount'] ?? '0.00',
    );
  }
}
