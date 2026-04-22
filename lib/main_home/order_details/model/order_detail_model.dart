// To parse this JSON data, do
//
//     final orderDetailsModel = orderDetailsModelFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

import '../../food_module/get_cart/model/cart_data_model.dart';

OrderDetailsModel orderDetailsModelFromJson(String str) =>
    OrderDetailsModel.fromJson(json.decode(str));

String orderDetailsModelToJson(OrderDetailsModel data) =>
    json.encode(data.toJson());

class OrderDetailsModel {
  String refId;
  String couponId;
  String couponCode;
  String serviceDate;
  String paymentMode;
  String paymentRefNumber;
  String mainAmountForCommission;
  String subTotal;
  String appliedTaxAmount;
  String appliedDiscountAmount;
  String appliedDeliveryCharge;
  String deliveryPersonCharges;
  String grandTotal;
  String convenienceCharge;
  String throughWalletAmount;
  String paymentStatus;
  String serviceStatus;
  String restaurantLat;
  String restaurantLng;
  String deliveryLat;
  String deliveryLng;
  String landmark;
  String doorNo;
  String address;
  String addressType;
  String createdAt;
  String pushnotificationCreatedAt;
  String restaurantOrderAcceptedAt;
  String restaurantOrderRejectedAt;
  String rejectedReason;
  String deliveryPersonAcceptedAt;
  String pickedupAcceptedAt;
  String deliveryPersonsId;
  String deliveryPersonName;
  String deliveryPersonContactNumber;
  String outForDeliveryAt;
  String deliveredAt;
  String restaurantCommissionType;
  String restaurantCommissionValue;
  String restaurantCommissionAmount;
  String gstOnCommission;
  String promotionAmount;
  String payableAmountToRestaurant;
  String adminCommissionFromStore;
  String restaurantFeedBack;
  String restaurantRating;
  String deliveryPersonFeedback;
  String deliveryPersonRating;
  String otherFeedbackText;
  String feedbackGivenDate;
  String paymentRefundedNumber;
  String remark;
  String isProvidedFeedback;
  String instamojoPaymentRequestId;
  String paymentCollectedBy;
  String deliveryPersonEarningAmount;
  String deliveryDistance;
  String distanceToCustomerFromStore;
  String deliveryOtp;
  String city;
  String paymentGateway;
  String paytmSignature;
  String showReview;
  String deliveryDate;
  String serviceDateTime;
  String orderType;
  String fullDeliveryCharges;
  String deliveryChargeFromVendor;
  String deliveryChargeFromCustomer;
  String payableAmountAddedToVendorWallet;
  String earningsAmountAddedToDeliveryPersonWallet;
  String selfPickAccepted;
  String selfPickAcceptedAt;
  String razorPayOrderId;
  String refundDateTime;
  String preRequestId;
  String isAdminCollectedAmount;
  String adminAmountCollectionsId;
  String specialInstructions;
  String isOrderReady;
  String isOrderPickedup;
  String dunzoTaskId;
  String deliveryPartner;
  String dunzoTaskCreateResponse;
  String tipAmount;
  String smileAmount;
  String appliedPlusbenefitAmount;
  String appliedGstTaxAmount;
  String appliedSgstTaxAmount;
  String appliedOtherTaxAmount;
  String audioInstructions;
  String deliveryPersonPickedupRulesYes;
  String deliveryPersonPickedupRulesNo;
  String deliveryPersonCompletedRulesYes;
  String deliveryPersonCompletedRulesNo;
  String cookingInstructions;
  String isWalletPartPaymentUsed;
  String customerAddress;
  RestaurantDetails? restaurantDetails;
  String restaurantId;
  bool mart;
  CustomerDetails customerDetails;
  List<CartItem> cartItems;
  List<dynamic> taxes;
  String paymentStatusBootstrapClass;
  String settlementStatusBootstrapClass;
  int cancelButtonDisplay;
  int hasLiveTrackingPermission;
  String distance;
  String distanceToStore;
  String deliveryPersonLat;
  String deliveryPersonLng;
  String liveDistanceToCustomer;
  List<OrderStatusLog> orderStatusLog;
  String otp;
  String deliveryPersonPic;
  String dpPushNotificationToken;
  String refundText;
  RemaingTimeObj remaingTimeObj;
  String pickedupTocompleteDuration;
  String tableName;
  String refundAmountText;
  String completedAt;
  String packingFeeCutoff;
  String packingFee;
  List<dynamic> exchangeItems;
  OrderDisclaimer orderDisclaimer;
  String applicablePrice;
  String balanceAmount;
  String membershipPlanAmount;
  String membershipPlanId;
  List<SpecialChargesModel> specialCharges;

  OrderDetailsModel(
      {required this.refId,
      required this.couponId,
      required this.couponCode,
      required this.serviceDate,
      required this.paymentMode,
      required this.paymentRefNumber,
      required this.mainAmountForCommission,
      required this.subTotal,
      required this.appliedTaxAmount,
      required this.appliedDiscountAmount,
      required this.appliedDeliveryCharge,
      required this.deliveryPersonCharges,
      required this.grandTotal,
      required this.convenienceCharge,
      required this.throughWalletAmount,
      required this.paymentStatus,
      required this.serviceStatus,
      required this.restaurantLat,
      required this.restaurantLng,
      required this.deliveryLat,
      required this.deliveryLng,
      required this.landmark,
      required this.doorNo,
      required this.address,
      required this.addressType,
      required this.createdAt,
      required this.pushnotificationCreatedAt,
      required this.restaurantOrderAcceptedAt,
      required this.restaurantOrderRejectedAt,
      required this.rejectedReason,
      required this.deliveryPersonAcceptedAt,
      required this.pickedupAcceptedAt,
      required this.deliveryPersonsId,
      required this.deliveryPersonName,
      required this.deliveryPersonContactNumber,
      required this.outForDeliveryAt,
      required this.deliveredAt,
      required this.restaurantCommissionType,
      required this.restaurantCommissionValue,
      required this.restaurantCommissionAmount,
      required this.gstOnCommission,
      required this.promotionAmount,
      required this.payableAmountToRestaurant,
      required this.adminCommissionFromStore,
      required this.restaurantFeedBack,
      required this.restaurantRating,
      required this.deliveryPersonFeedback,
      required this.deliveryPersonRating,
      required this.otherFeedbackText,
      required this.feedbackGivenDate,
      required this.paymentRefundedNumber,
      required this.remark,
      required this.isProvidedFeedback,
      required this.instamojoPaymentRequestId,
      required this.paymentCollectedBy,
      required this.deliveryPersonEarningAmount,
      required this.deliveryDistance,
      required this.distanceToCustomerFromStore,
      required this.deliveryOtp,
      required this.city,
      required this.paymentGateway,
      required this.paytmSignature,
      required this.showReview,
      required this.deliveryDate,
      required this.serviceDateTime,
      required this.orderType,
      required this.fullDeliveryCharges,
      required this.deliveryChargeFromVendor,
      required this.deliveryChargeFromCustomer,
      required this.payableAmountAddedToVendorWallet,
      required this.earningsAmountAddedToDeliveryPersonWallet,
      required this.selfPickAccepted,
      required this.selfPickAcceptedAt,
      required this.razorPayOrderId,
      required this.refundDateTime,
      required this.preRequestId,
      required this.isAdminCollectedAmount,
      required this.adminAmountCollectionsId,
      required this.specialInstructions,
      required this.specialCharges,
      required this.isOrderReady,
      required this.isOrderPickedup,
      required this.dunzoTaskId,
      required this.deliveryPartner,
      required this.dunzoTaskCreateResponse,
      required this.tipAmount,
      required this.smileAmount,
      required this.appliedPlusbenefitAmount,
      required this.appliedGstTaxAmount,
      required this.appliedSgstTaxAmount,
      required this.appliedOtherTaxAmount,
      required this.audioInstructions,
      required this.deliveryPersonPickedupRulesYes,
      required this.deliveryPersonPickedupRulesNo,
      required this.deliveryPersonCompletedRulesYes,
      required this.deliveryPersonCompletedRulesNo,
      required this.cookingInstructions,
      required this.isWalletPartPaymentUsed,
      required this.customerAddress,
      required this.restaurantDetails,
      required this.restaurantId,
      required this.mart,
      required this.customerDetails,
      required this.cartItems,
      required this.taxes,
      required this.paymentStatusBootstrapClass,
      required this.settlementStatusBootstrapClass,
      required this.cancelButtonDisplay,
      required this.hasLiveTrackingPermission,
      required this.distance,
      required this.distanceToStore,
      required this.deliveryPersonLat,
      required this.deliveryPersonLng,
      required this.liveDistanceToCustomer,
      required this.orderStatusLog,
      required this.otp,
      required this.deliveryPersonPic,
      required this.dpPushNotificationToken,
      required this.refundText,
      required this.remaingTimeObj,
      required this.pickedupTocompleteDuration,
      required this.tableName,
      required this.refundAmountText,
      required this.completedAt,
      required this.packingFeeCutoff,
      required this.packingFee,
      required this.exchangeItems,
      required this.orderDisclaimer,
      required this.applicablePrice,
      required this.balanceAmount,
      required this.membershipPlanAmount,
      required this.membershipPlanId});

  factory OrderDetailsModel.fromJson(Map<String, dynamic> json) => OrderDetailsModel(
      refId: json["ref_id"] ?? '',
      couponId: json["coupon_id"] ?? '',
      couponCode: json["coupon_code"] ?? '',
      serviceDate: json["service_date"] ?? '',
      paymentMode: json["payment_mode"] ?? '',
      paymentRefNumber: json["payment_ref_number"] ?? '',
      mainAmountForCommission: json["main_amount_for_commission"] ?? '',
      subTotal: json["sub_total"] ?? '',
      appliedTaxAmount: json["applied_tax_amount"] ?? "",
      appliedDiscountAmount: json["applied_discount_amount"] ?? "",
      appliedDeliveryCharge: json["applied_delivery_charge"] ?? "",
      deliveryPersonCharges: json["delivery_person_charges"] ?? "",
      grandTotal: json["grand_total"] ?? "",
      convenienceCharge: json["convenience_charge"] ?? "",
      throughWalletAmount: json["through_wallet_amount"] ?? "",
      paymentStatus: json["payment_status"] ?? "",
      serviceStatus: json["service_status"] ?? "",
      restaurantLat: json["restaurant_lat"] ?? "",
      restaurantLng: json["restaurant_lng"] ?? "",
      deliveryLat: json["delivery_lat"] ?? "",
      deliveryLng: json["delivery_lng"] ?? "",
      landmark: json["landmark"] ?? "",
      doorNo: json["door_no"] ?? "",
      address: json["address"] ?? "",
      addressType: json["address_type"] ?? "",
      createdAt: json["created_at"] ?? "",
      pushnotificationCreatedAt: json["pushnotification_created_at"] ?? "",
      restaurantOrderAcceptedAt: json["restaurant_order_accepted_at"] ?? "",
      restaurantOrderRejectedAt: json["restaurant_order_rejected_at"] ?? "",
      rejectedReason: json["rejected_reason"] ?? "",
      deliveryPersonAcceptedAt: json["delivery_person_accepted_at"] ?? "",
      pickedupAcceptedAt: json["pickedup_accepted_at"] ?? "",
      deliveryPersonsId: json["delivery_persons_id"] ?? "",
      deliveryPersonName: json["delivery_person_name"] ?? "",
      deliveryPersonContactNumber: json["delivery_person_contact_number"] ?? "",
      outForDeliveryAt: json["out_for_delivery_at"] ?? "",
      deliveredAt: json["delivered_at"] ?? "",
      restaurantCommissionType: json["restaurant_commission_type"] ?? "",
      restaurantCommissionValue: json["restaurant_commission_value"] ?? "",
      restaurantCommissionAmount: json["restaurant_commission_amount"] ?? "",
      gstOnCommission: json["gst_on_commission"] ?? "",
      promotionAmount: json["promotion_amount"] ?? "",
      payableAmountToRestaurant: json["payable_amount_to_restaurant"] ?? "",
      adminCommissionFromStore: json["admin_commission_from_store"] ?? "",
      restaurantFeedBack: json["restaurant_feed_back"] ?? "",
      restaurantRating: json["restaurant_rating"] ?? "",
      deliveryPersonFeedback: json["delivery_person_feedback"] ?? "",
      deliveryPersonRating: json["delivery_person_rating"] ?? "",
      otherFeedbackText: json["other_feedback_text"] ?? "",
      feedbackGivenDate: json["feedback_given_date"] ?? "",
      paymentRefundedNumber: json["payment_refunded_number"] ?? "",
      remark: json["remark"] ?? "",
      isProvidedFeedback: json["is_provided_feedback"] ?? "",
      instamojoPaymentRequestId: json["instamojo_payment_request_id"] ?? "",
      paymentCollectedBy: json["payment_collected_by"] ?? "",
      deliveryPersonEarningAmount: json["delivery_person_earning_amount"] ?? "",
      deliveryDistance: json["delivery_distance"] ?? "",
      distanceToCustomerFromStore:
          json["distance_to_customer_from_store"] ?? "",
      deliveryOtp: json["delivery_otp"] ?? "",
      city: json["city"] ?? "",
      paymentGateway: json["payment_gateway"] ?? "",
      paytmSignature: json["paytm_signature"] ?? "",
      showReview: json["show_review"] ?? "",
      deliveryDate: json["delivery_date"] ?? "",
      serviceDateTime: json["service_date_time"] ?? "",
      orderType: json["order_type"] ?? "",
      fullDeliveryCharges: json["full_delivery_charges"] ?? "",
      deliveryChargeFromVendor: json["delivery_charge_from_vendor"] ?? "",
      deliveryChargeFromCustomer: json["delivery_charge_from_customer"] ?? "",
      payableAmountAddedToVendorWallet:
          json["payable_amount_added_to_vendor_wallet"] ?? "",
      earningsAmountAddedToDeliveryPersonWallet:
          json["earnings_amount_added_to_delivery_person_wallet"] ?? "",
      selfPickAccepted: json["self_pick_accepted"] ?? "",
      selfPickAcceptedAt: json["self_pick_accepted_at"] ?? "",
      razorPayOrderId: json["razor_pay_order_id"] ?? "",
      refundDateTime: json["refund_date_time"] ?? "",
      preRequestId: json["pre_request_id"] ?? "",
      isAdminCollectedAmount: json["is_admin_collected_amount"] ?? "",
      adminAmountCollectionsId: json["admin_amount_collections_id"] ?? "",
      specialInstructions: json["special_instructions"] ?? "",
      specialCharges: json["special_charges"] == null
          ? []
          : List<SpecialChargesModel>.from(json["special_charges"]
              .map((x) => SpecialChargesModel.fromJson(x))),
      isOrderReady: json["is_order_ready"] ?? "",
      isOrderPickedup: json["is_order_pickedup"] ?? "",
      dunzoTaskId: json["dunzo_task_id"] ?? "",
      deliveryPartner: json["delivery_partner"] ?? "",
      dunzoTaskCreateResponse: json["dunzo_task_create_response"] ?? "",
      tipAmount: json["tip_amount"] ?? "",
      smileAmount: json["smile_amount"] ?? "",
      appliedPlusbenefitAmount: json["applied_plusbenefit_amount"] ?? "",
      appliedGstTaxAmount: json["applied_gst_tax_amount"] ?? "",
      appliedSgstTaxAmount: json["applied_sgst_tax_amount"] ?? "",
      appliedOtherTaxAmount: json["applied_other_tax_amount"] ?? "",
      audioInstructions: json["audio_instructions"] ?? "",
      deliveryPersonPickedupRulesYes:
          json["delivery_person_pickedup_rules_yes"] ?? "",
      deliveryPersonPickedupRulesNo:
          json["delivery_person_pickedup_rules_no"] ?? "",
      deliveryPersonCompletedRulesYes:
          json["delivery_person_completed_rules_yes"] ?? "",
      deliveryPersonCompletedRulesNo:
          json["delivery_person_completed_rules_no"] ?? "",
      cookingInstructions: json["cooking_instructions"] ?? "",
      isWalletPartPaymentUsed: json["is_wallet_part_payment_used"] ?? "",
      customerAddress: json["customer_address"] ?? "",
      restaurantDetails: json["restaurant_details"] != false
          ? RestaurantDetails.fromJson(json["restaurant_details"])
          : null,
      restaurantId: json["restaurant_id"] ?? "",
      mart: json["mart"] ?? "",
      customerDetails: CustomerDetails.fromJson(json["customer_details"]),
      cartItems: List<CartItem>.from(
          json["cart_items"].map((x) => CartItem.fromJson(x))),
      taxes: List<dynamic>.from(json["taxes"].map((x) => x)),
      paymentStatusBootstrapClass: json["payment_status_bootstrap_class"] ?? "",
      settlementStatusBootstrapClass:
          json["settlement_status_bootstrap_class"] ?? "",
      cancelButtonDisplay: json["cancel_button_display"] ?? "",
      hasLiveTrackingPermission: json["has_live_tracking_permission"] ?? "",
      distance: json["distance"] ?? "",
      distanceToStore: json["distance_to_store"] ?? "",
      deliveryPersonLat: json["delivery_person_lat"] ?? "",
      deliveryPersonLng: json["delivery_person_lng"] ?? "",
      liveDistanceToCustomer: json["live_distance_to_customer"] ?? "",
      orderStatusLog: List<OrderStatusLog>.from(json["order_status_log"].map((x) => OrderStatusLog.fromJson(x))),
      otp: json["otp"] ?? "",
      deliveryPersonPic: json["delivery_person_pic"] ?? "",
      dpPushNotificationToken: json["dp_push_notification_token"] ?? "",
      refundText: json["refund_text"] ?? "",
      remaingTimeObj: RemaingTimeObj.fromJson(json["remaing_time_obj"]),
      pickedupTocompleteDuration: json["pickedup_tocomplete_duration"] ?? "",
      tableName: json["table_name"] ?? "",
      refundAmountText: json["refund_amount_text"] ?? "",
      completedAt: json["completed_at"] ?? "",
      packingFeeCutoff: json["packing_fee_cutoff"] ?? "",
      packingFee: json["packing_fee"] ?? "",
      exchangeItems: List<dynamic>.from(json["exchange_items"].map((x) => x)),
      orderDisclaimer: OrderDisclaimer.fromJson(json["order_disclaimer"]),
      applicablePrice: json["applicable_price"] ?? "",
      balanceAmount: json['balance_amount'] ?? '0',
      membershipPlanAmount: json['membership_plan_amount'] ?? "",
      membershipPlanId: json['membership_plan_id'] ?? "");

  Map<String, dynamic> toJson() => {
        "ref_id": refId,
        "coupon_id": couponId,
        "coupon_code": couponCode,
        "service_date": serviceDate,
        "payment_mode": paymentMode,
        "payment_ref_number": paymentRefNumber,
        "main_amount_for_commission": mainAmountForCommission,
        "sub_total": subTotal,
        "applied_tax_amount": appliedTaxAmount,
        "applied_discount_amount": appliedDiscountAmount,
        "applied_delivery_charge": appliedDeliveryCharge,
        "delivery_person_charges": deliveryPersonCharges,
        "grand_total": grandTotal,
        "convenience_charge": convenienceCharge,
        "through_wallet_amount": throughWalletAmount,
        "payment_status": paymentStatus,
        "service_status": serviceStatus,
        "restaurant_lat": restaurantLat,
        "restaurant_lng": restaurantLng,
        "delivery_lat": deliveryLat,
        "delivery_lng": deliveryLng,
        "landmark": landmark,
        "door_no": doorNo,
        "address": address,
        "address_type": addressType,
        "created_at": createdAt,
        "pushnotification_created_at": pushnotificationCreatedAt,
        "restaurant_order_accepted_at": restaurantOrderAcceptedAt,
        "restaurant_order_rejected_at": restaurantOrderRejectedAt,
        "rejected_reason": rejectedReason,
        "delivery_person_accepted_at": deliveryPersonAcceptedAt,
        "pickedup_accepted_at": pickedupAcceptedAt,
        "delivery_persons_id": deliveryPersonsId,
        "delivery_person_name": deliveryPersonName,
        "delivery_person_contact_number": deliveryPersonContactNumber,
        "out_for_delivery_at": outForDeliveryAt,
        "delivered_at": deliveredAt,
        "restaurant_commission_type": restaurantCommissionType,
        "restaurant_commission_value": restaurantCommissionValue,
        "restaurant_commission_amount": restaurantCommissionAmount,
        "gst_on_commission": gstOnCommission,
        "promotion_amount": promotionAmount,
        "payable_amount_to_restaurant": payableAmountToRestaurant,
        "admin_commission_from_store": adminCommissionFromStore,
        "restaurant_feed_back": restaurantFeedBack,
        "restaurant_rating": restaurantRating,
        "delivery_person_feedback": deliveryPersonFeedback,
        "delivery_person_rating": deliveryPersonRating,
        "other_feedback_text": otherFeedbackText,
        "feedback_given_date": feedbackGivenDate,
        "payment_refunded_number": paymentRefundedNumber,
        "remark": remark,
        "is_provided_feedback": isProvidedFeedback,
        "instamojo_payment_request_id": instamojoPaymentRequestId,
        "payment_collected_by": paymentCollectedBy,
        "delivery_person_earning_amount": deliveryPersonEarningAmount,
        "delivery_distance": deliveryDistance,
        "distance_to_customer_from_store": distanceToCustomerFromStore,
        "delivery_otp": deliveryOtp,
        "city": city,
        "payment_gateway": paymentGateway,
        "paytm_signature": paytmSignature,
        "show_review": showReview,
        "delivery_date": deliveryDate,
        "service_date_time": serviceDateTime,
        "order_type": orderType,
        "full_delivery_charges": fullDeliveryCharges,
        "delivery_charge_from_vendor": deliveryChargeFromVendor,
        "delivery_charge_from_customer": deliveryChargeFromCustomer,
        "payable_amount_added_to_vendor_wallet":
            payableAmountAddedToVendorWallet,
        "earnings_amount_added_to_delivery_person_wallet":
            earningsAmountAddedToDeliveryPersonWallet,
        "self_pick_accepted": selfPickAccepted,
        "self_pick_accepted_at": selfPickAcceptedAt,
        "razor_pay_order_id": razorPayOrderId,
        "refund_date_time": refundDateTime,
        "pre_request_id": preRequestId,
        "is_admin_collected_amount": isAdminCollectedAmount,
        "admin_amount_collections_id": adminAmountCollectionsId,
        "special_instructions": specialInstructions,
        'special_charges':
            List<dynamic>.from(specialCharges.map((x) => x.toJson())),
        "is_order_ready": isOrderReady,
        "is_order_pickedup": isOrderPickedup,
        "dunzo_task_id": dunzoTaskId,
        "delivery_partner": deliveryPartner,
        "dunzo_task_create_response": dunzoTaskCreateResponse,
        "tip_amount": tipAmount,
        "smile_amount": smileAmount,
        "applied_plusbenefit_amount": appliedPlusbenefitAmount,
        "applied_gst_tax_amount": appliedGstTaxAmount,
        "applied_sgst_tax_amount": appliedSgstTaxAmount,
        "applied_other_tax_amount": appliedOtherTaxAmount,
        "audio_instructions": audioInstructions,
        "delivery_person_pickedup_rules_yes": deliveryPersonPickedupRulesYes,
        "delivery_person_pickedup_rules_no": deliveryPersonPickedupRulesNo,
        "delivery_person_completed_rules_yes": deliveryPersonCompletedRulesYes,
        "delivery_person_completed_rules_no": deliveryPersonCompletedRulesNo,
        "cooking_instructions": cookingInstructions,
        "is_wallet_part_payment_used": isWalletPartPaymentUsed,
        "customer_address": customerAddress,
        "restaurant_details":
            restaurantDetails != null ? restaurantDetails!.toJson() : null,
        "restaurant_id": restaurantId,
        "mart": mart,
        "customer_details": customerDetails.toJson(),
        "cart_items": List<dynamic>.from(cartItems.map((x) => x.toJson())),
        "taxes": List<dynamic>.from(taxes.map((x) => x)),
        "payment_status_bootstrap_class": paymentStatusBootstrapClass,
        "settlement_status_bootstrap_class": settlementStatusBootstrapClass,
        "cancel_button_display": cancelButtonDisplay,
        "has_live_tracking_permission": hasLiveTrackingPermission,
        "distance": distance,
        "distance_to_store": distanceToStore,
        "delivery_person_lat": deliveryPersonLat,
        "delivery_person_lng": deliveryPersonLng,
        "live_distance_to_customer": liveDistanceToCustomer,
        "order_status_log":
            List<dynamic>.from(orderStatusLog.map((x) => x.toJson())),
        "otp": otp,
        "delivery_person_pic": deliveryPersonPic,
        "dp_push_notification_token": dpPushNotificationToken,
        "refund_text": refundText,
        "remaing_time_obj": remaingTimeObj.toJson(),
        "pickedup_tocomplete_duration": pickedupTocompleteDuration,
        "table_name": tableName,
        "refund_amount_text": refundAmountText,
        "completed_at": completedAt,
        "packing_fee_cutoff": packingFeeCutoff,
        "packing_fee": packingFee,
        "exchange_items": List<dynamic>.from(exchangeItems.map((x) => x)),
        "order_disclaimer": orderDisclaimer.toJson(),
        "applicable_price": applicablePrice,
        'balance_amount': balanceAmount,
        'membership_plan_amount': membershipPlanAmount,
        'membership_plan_id': membershipPlanId
      };
}

class CartItem {
  String restaurantFoodItemsId;
  String restaurantFoodItemOptionsId;
  String restaurantFoodItemAddonsId;
  String applicablePrice;
  String qty;
  String restaurantFoodItemsName;
  String restaurantFoodItemAddonsNames;
  String appliedTaxAmount;
  String taxPercentage;
  List<AddonModel> addonsJson;
  String addOnsAmount;
  String totalAmount;
  String adminCommissionAmount;
  String adminCommissionPercentage;
  String serviceOrderItemId;
  String foodType;
  String offerPercentage;
  String image;
  String followingIndividualItemTax;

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

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        restaurantFoodItemsId: json["restaurant_food_items_id"] ?? "",
        restaurantFoodItemOptionsId:
            json["restaurant_food_item_options_id"] ?? "",
        restaurantFoodItemAddonsId:
            json["restaurant_food_item_addons_id"] ?? "",
        applicablePrice: json["applicable_price"] ?? "",
        qty: json["qty"] ?? "",
        restaurantFoodItemsName: json["restaurant_food_items_name"] ?? "",
        restaurantFoodItemAddonsNames:
            json["restaurant_food_item_addons_names"] ?? "",
        appliedTaxAmount: json["applied_tax_amount"] ?? "",
        taxPercentage: json["tax_percentage"] ?? "",
        addonsJson: List<AddonModel>.from(
            json["addons_json"].map((x) => AddonModel.fromJson(x))),
        addOnsAmount: json["add_ons_amount"] ?? "",
        totalAmount: json["total_amount"] ?? "",
        adminCommissionAmount: json["admin_commission_amount"] ?? "",
        adminCommissionPercentage: json["admin_commission_percentage"] ?? "",
        serviceOrderItemId: json["service_order_item_id"] ?? "",
        foodType: json["food_type"] ?? "",
        offerPercentage: json["offer_percentage"] ?? "",
        image: json["image"] ?? "",
        followingIndividualItemTax: json["following_individual_item_tax"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "restaurant_food_items_id": restaurantFoodItemsId,
        "restaurant_food_item_options_id": restaurantFoodItemOptionsId,
        "restaurant_food_item_addons_id": restaurantFoodItemAddonsId,
        "applicable_price": applicablePrice,
        "qty": qty,
        "restaurant_food_items_name": restaurantFoodItemsName,
        "restaurant_food_item_addons_names": restaurantFoodItemAddonsNames,
        "applied_tax_amount": appliedTaxAmount,
        "tax_percentage": taxPercentage,
        "addons_json": List<AddonModel>.from(addonsJson.map((x) => x)),
        "add_ons_amount": addOnsAmount,
        "total_amount": totalAmount,
        "admin_commission_amount": adminCommissionAmount,
        "admin_commission_percentage": adminCommissionPercentage,
        "service_order_item_id": serviceOrderItemId,
        "food_type": foodType,
        "offer_percentage": offerPercentage,
        "image": image,
        "following_individual_item_tax": followingIndividualItemTax,
      };
}

class CustomerDetails {
  String customerName;
  String email;
  String countriesId;
  String mobile;
  String alternateMobile;
  String image;
  String dob;
  String citiesId;
  String pushNotificationKey;
  String googleAccountId;
  String facebookAccountId;
  String appleId;
  String createdAt;
  String deviceType;
  String userDeliveryType;
  String plusBenefits;
  String subscribeStartDate;
  String subscribeEndDate;
  String rewardPoints;
  String deleteAccount;
  String currentWalletAmount;
  int totalReferalls;
  int totalEarnings;

  CustomerDetails({
    required this.customerName,
    required this.email,
    required this.countriesId,
    required this.mobile,
    required this.alternateMobile,
    required this.image,
    required this.dob,
    required this.citiesId,
    required this.pushNotificationKey,
    required this.googleAccountId,
    required this.facebookAccountId,
    required this.appleId,
    required this.createdAt,
    required this.deviceType,
    required this.userDeliveryType,
    required this.plusBenefits,
    required this.subscribeStartDate,
    required this.subscribeEndDate,
    required this.rewardPoints,
    required this.deleteAccount,
    required this.currentWalletAmount,
    required this.totalReferalls,
    required this.totalEarnings,
  });

  factory CustomerDetails.fromJson(Map<String, dynamic> json) =>
      CustomerDetails(
        customerName: json["customer_name"] ?? "",
        email: json["email"] ?? "",
        countriesId: json["countries_id"] ?? "",
        mobile: json["mobile"] ?? "",
        alternateMobile: json["alternate_mobile"] ?? "",
        image: json["image"] ?? "",
        dob: json["dob"] ?? "",
        citiesId: json["cities_id"] ?? "",
        pushNotificationKey: json["push_notification_key"] ?? "",
        googleAccountId: json["google_account_id"] ?? "",
        facebookAccountId: json["facebook_account_id"] ?? "",
        appleId: json["apple_id"] ?? "",
        createdAt: json["created_at"] ?? "",
        deviceType: json["device_type"] ?? "",
        userDeliveryType: json["user_delivery_type"] ?? "",
        plusBenefits: json["plus_benefits"] ?? "",
        subscribeStartDate: json["subscribe_start_date"] ?? "",
        subscribeEndDate: json["subscribe_end_date"] ?? "",
        rewardPoints: json["reward_points"] ?? "",
        deleteAccount: json["delete_account"] ?? "",
        currentWalletAmount: json["current_wallet_amount"] ?? "",
        totalReferalls: json["total_referalls"] ?? "",
        totalEarnings: json["total_earnings"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "customer_name": customerName,
        "email": email,
        "countries_id": countriesId,
        "mobile": mobile,
        "alternate_mobile": alternateMobile,
        "image": image,
        "dob": dob,
        "cities_id": citiesId,
        "push_notification_key": pushNotificationKey,
        "google_account_id": googleAccountId,
        "facebook_account_id": facebookAccountId,
        "apple_id": appleId,
        "created_at": createdAt,
        "device_type": deviceType,
        "user_delivery_type": userDeliveryType,
        "plus_benefits": plusBenefits,
        "subscribe_start_date": subscribeStartDate,
        "subscribe_end_date": subscribeEndDate,
        "reward_points": rewardPoints,
        "delete_account": deleteAccount,
        "current_wallet_amount": currentWalletAmount,
        "total_referalls": totalReferalls,
        "total_earnings": totalEarnings,
      };
}

class OrderDisclaimer {
  String id;
  String name;
  String description;

  OrderDisclaimer({
    required this.id,
    required this.name,
    required this.description,
  });

  factory OrderDisclaimer.fromJson(Map<String, dynamic> json) =>
      OrderDisclaimer(
        id: json["id"] ?? "",
        name: json["name"] ?? "",
        description: json["description"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
      };
}

class OrderStatusLog {
  String displayLable;
  String dateTime;
  String date;
  String time;
  String actionActivated;
  String currentStatus;
  String description;
  String image;

  OrderStatusLog({
    required this.displayLable,
    required this.dateTime,
    required this.date,
    required this.time,
    required this.actionActivated,
    required this.currentStatus,
    required this.description,
    required this.image,
  });

  factory OrderStatusLog.fromJson(Map<String, dynamic> json) => OrderStatusLog(
        displayLable: json["display_lable"] ?? "",
        dateTime: json["date_time"] ?? "",
        date: json["date"] ?? "",
        time: json["time"] ?? "",
        actionActivated: json["action_activated"] ?? "",
        currentStatus: json["current_status"] ?? "",
        description: json["description"] ?? "",
        image: json["image"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "display_lable": displayLable,
        "date_time": dateTime,
        "date": date,
        "time": time,
        "action_activated": actionActivated,
        "current_status": currentStatus,
        "description": description,
        "image": image,
      };
}

class RemaingTimeObj {
  String orderCanAbleCancelTill;
  String remainDays;
  String remainHours;
  String remainMinutes;
  String remainSeconds;
  String totalRemainSeconds;

  RemaingTimeObj({
    required this.orderCanAbleCancelTill,
    required this.remainDays,
    required this.remainHours,
    required this.remainMinutes,
    required this.remainSeconds,
    required this.totalRemainSeconds,
  });

  factory RemaingTimeObj.fromJson(Map<String, dynamic> json) => RemaingTimeObj(
        orderCanAbleCancelTill: json["order_can_able_cancel_till"] ?? "",
        remainDays: json["remain_days"].toString() ?? "",
        remainHours: json["remain_hours"].toString() ?? "",
        remainMinutes: json["remain_minutes"].toString() ?? "",
        remainSeconds: json["remain_seconds"].toString() ?? "",
        totalRemainSeconds: json["total_remain_seconds"].toString() ?? "",
      );

  Map<String, dynamic> toJson() => {
        "order_can_able_cancel_till": orderCanAbleCancelTill,
        "remain_days": remainDays,
        "remain_hours": remainHours,
        "remain_minutes": remainMinutes,
        "remain_seconds": remainSeconds,
        "total_remain_seconds": totalRemainSeconds,
      };
}

class RestaurantDetails {
  String id;
  String restaurantName;
  String mobile;
  String secondaryMobile;
  String accessToken;
  String foodType;
  String isProvidingOrderLater;
  String contactEmail;
  String minFoodPreparationTime;
  String maxFoodPreparationTime;
  String minDeliveryTime;
  String maxDeliveryTime;
  int minimumOrderAmount;
  String displayImage;
  String landMark;
  String address;
  String zipcode;
  String latitude;
  String longitude;
  String seoUrl;
  String rating;
  String description;
  String commissionType;
  String commissionValue;
  String pushNotificationToken;
  String mobileVerified;
  String gstNumber;
  String fssaiLicenseNumber;
  String marketingExecutivesId;
  String deliveryRadius;
  String copiedToS3;
  String registerThrough;
  String isPetpoojaLinkedStore;
  String petpoojaStoreId;
  String otp;
  String deliveryType;
  String storeType;
  String cateringProvide;
  String mealpassProvide;
  String isTrending;
  String taxApply;
  String deleteAccount;
  String mainHomePageDisplay;
  String mainHomePageTopOffer;
  String mainHomePageQuickPick;
  String mainHomePageSpecial;
  String mainHomePageDiscountOffer;
  String discountOffer;
  String discountAmountUpto;
  String autoAcceptance;
  String locationName;
  CityContactInfo cityContactInfo;
  CountryContactInfo countryContactInfo;
  String displayAddress;

  RestaurantDetails({
    required this.id,
    required this.restaurantName,
    required this.mobile,
    required this.secondaryMobile,
    required this.accessToken,
    required this.foodType,
    required this.isProvidingOrderLater,
    required this.contactEmail,
    required this.minFoodPreparationTime,
    required this.maxFoodPreparationTime,
    required this.minDeliveryTime,
    required this.maxDeliveryTime,
    required this.minimumOrderAmount,
    required this.displayImage,
    required this.landMark,
    required this.address,
    required this.zipcode,
    required this.latitude,
    required this.longitude,
    required this.seoUrl,
    required this.rating,
    required this.description,
    required this.commissionType,
    required this.commissionValue,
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
    required this.isTrending,
    required this.taxApply,
    required this.deleteAccount,
    required this.mainHomePageDisplay,
    required this.mainHomePageTopOffer,
    required this.mainHomePageQuickPick,
    required this.mainHomePageSpecial,
    required this.mainHomePageDiscountOffer,
    required this.discountOffer,
    required this.discountAmountUpto,
    required this.autoAcceptance,
    required this.locationName,
    required this.cityContactInfo,
    required this.countryContactInfo,
    required this.displayAddress,
  });

  factory RestaurantDetails.fromJson(Map<String, dynamic> json) =>
      RestaurantDetails(
        id: json["id"] ?? "",
        restaurantName: json["restaurant_name"] ?? "",
        mobile: json["mobile"] ?? "",
        secondaryMobile: json["secondary_mobile"] ?? "",
        accessToken: json["access_token"] ?? "",
        foodType: json["food_type"] ?? "",
        isProvidingOrderLater: json["is_providing_order_later"] ?? "",
        contactEmail: json["contact_email"] ?? "",
        minFoodPreparationTime: json["min_food_preparation_time"] ?? "",
        maxFoodPreparationTime: json["max_food_preparation_time"] ?? "",
        minDeliveryTime: json["min_delivery_time"] ?? "",
        maxDeliveryTime: json["max_delivery_time"] ?? "",
        minimumOrderAmount: json["minimum_order_amount"] ?? "",
        displayImage: json["display_image"] ?? "",
        landMark: json["land_mark"] ?? "",
        address: json["address"] ?? "",
        zipcode: json["zipcode"] ?? "",
        latitude: json["latitude"] ?? "",
        longitude: json["longitude"] ?? "",
        seoUrl: json["seo_url"] ?? "",
        rating: json["rating"] ?? "",
        description: json["description"] ?? "",
        commissionType: json["commission_type"] ?? "",
        commissionValue: json["commission_value"] ?? "",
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
        isTrending: json["is_trending"] ?? "",
        taxApply: json["tax_apply"] ?? "",
        deleteAccount: json["delete_account"] ?? "",
        mainHomePageDisplay: json["main_home_page_display"] ?? "",
        mainHomePageTopOffer: json["main_home_page_top_offer"] ?? "",
        mainHomePageQuickPick: json["main_home_page_quick_pick"] ?? "",
        mainHomePageSpecial: json["main_home_page_special"] ?? "",
        mainHomePageDiscountOffer: json["main_home_page_discount_offer"] ?? "",
        discountOffer: json["discount_offer"] ?? "",
        discountAmountUpto: json["discount_amount_upto"] ?? "",
        autoAcceptance: json["auto_acceptance"] ?? "",
        locationName: json["location_name"] ?? "",
        cityContactInfo: CityContactInfo.fromJson(json["city_contact_info"]),
        countryContactInfo:
            CountryContactInfo.fromJson(json["country_contact_info"]),
        displayAddress: json["display_address"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "restaurant_name": restaurantName,
        "mobile": mobile,
        "secondary_mobile": secondaryMobile,
        "access_token": accessToken,
        "food_type": foodType,
        "is_providing_order_later": isProvidingOrderLater,
        "contact_email": contactEmail,
        "min_food_preparation_time": minFoodPreparationTime,
        "max_food_preparation_time": maxFoodPreparationTime,
        "min_delivery_time": minDeliveryTime,
        "max_delivery_time": maxDeliveryTime,
        "minimum_order_amount": minimumOrderAmount,
        "display_image": displayImage,
        "land_mark": landMark,
        "address": address,
        "zipcode": zipcode,
        "latitude": latitude,
        "longitude": longitude,
        "seo_url": seoUrl,
        "rating": rating,
        "description": description,
        "commission_type": commissionType,
        "commission_value": commissionValue,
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
        "is_trending": isTrending,
        "tax_apply": taxApply,
        "delete_account": deleteAccount,
        "main_home_page_display": mainHomePageDisplay,
        "main_home_page_top_offer": mainHomePageTopOffer,
        "main_home_page_quick_pick": mainHomePageQuickPick,
        "main_home_page_special": mainHomePageSpecial,
        "main_home_page_discount_offer": mainHomePageDiscountOffer,
        "discount_offer": discountOffer,
        "discount_amount_upto": discountAmountUpto,
        "auto_acceptance": autoAcceptance,
        "location_name": locationName,
        "city_contact_info": cityContactInfo.toJson(),
        "country_contact_info": countryContactInfo.toJson(),
        "display_address": displayAddress,
      };
}

class CountryContactInfo {
  String countryName;

  CountryContactInfo({
    required this.countryName,
  });

  factory CountryContactInfo.fromJson(Map<String, dynamic> json) =>
      CountryContactInfo(
        countryName: json["country_name"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "country_name": countryName,
      };
}

class CityContactInfo {
  String cityName;
  String restaurantSupportNumber;
  String riderSupportNumber;
  String userSupportNumber;

  CityContactInfo(
      {required this.cityName,
      required this.restaurantSupportNumber,
      required this.riderSupportNumber,
      required this.userSupportNumber});

  factory CityContactInfo.fromJson(Map<String, dynamic> json) =>
      CityContactInfo(
        cityName: json["city_name"] ?? "",
        restaurantSupportNumber: json['restaurant_support_number'] ?? "",
        riderSupportNumber: json['rider_support_number'] ?? "",
        userSupportNumber: json['user_support_number'] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "city_name": cityName,
        'restaurant_support_number': restaurantSupportNumber.codeUnits,
        'rider_support_number': riderSupportNumber,
        'user_support_number': userSupportNumber
      };
}

class AddonModel {
  String itemName;
  String price;
  String qty;
  String taxPercentage;
  int taxAmount;
  int totalAmount;

  AddonModel({
    required this.itemName,
    required this.price,
    required this.qty,
    required this.taxPercentage,
    required this.taxAmount,
    required this.totalAmount,
  });

  factory AddonModel.fromJson(Map<String, dynamic> json) => AddonModel(
        itemName: json["item_name"] ?? '',
        price: json["price"] ?? '',
        qty: json["qty"] ?? '',
        taxPercentage: json["tax_percentage"] ?? '',
        taxAmount: json["tax_amount"] ?? '',
        totalAmount: json["total_amount"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "item_name": itemName,
        "price": price,
        "qty": qty,
        "tax_percentage": taxPercentage,
        "tax_amount": taxAmount,
        "total_amount": totalAmount,
      };
}
