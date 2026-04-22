// To parse this JSON data, do
//
//     final supportDataModel = supportDataModelFromJson(jsonString);

import 'dart:convert';

SupportDataModel supportDataModelFromJson(String str) => SupportDataModel.fromJson(json.decode(str));

String supportDataModelToJson(SupportDataModel data) => json.encode(data.toJson());

class SupportDataModel {
    String id;
    String siteTitle;
    String adminLogoImage;
    String logo;
    String favicon;
    String noReplyEmailId;
    String contactNumber;
    String customerCareNumber;
    String customerCareWorkingHours;
    String contactEmail;
    String supportEmail;
    String address;
    String aboutSite;
    String googleAnalyticsId;
    String googleMapsApiKey;
    String facebookAppId;
    String facebookSecretKey;
    String googleClientId;
    String googleSecretKey;
    String oneSignalWebPushNotifications;
    String taxCalculationWith;
    String deliveryCalculationSettings;
    String activePaymentGateway;
    String paymentGatewayMode;
    String seoTitle;
    String seoKeywords;
    String seoDescription;
    String liveTracking;
    String adminDeliveryPersons;
    String deliveryRadius;
    String firebasePushNotificationToken;
    String cmoonMode;
    String minFoodPreparationTime;
    String maxFoodPreparationTime;
    String pancardNumber;
    String gstNumber;
    String invoiceFrom;
    String status;
    String createdAt;
    String updatedAt;

    SupportDataModel({
        required this.id,
        required this.siteTitle,
        required this.adminLogoImage,
        required this.logo,
        required this.favicon,
        required this.noReplyEmailId,
        required this.contactNumber,
        required this.customerCareNumber,
        required this.customerCareWorkingHours,
        required this.contactEmail,
        required this.supportEmail,
        required this.address,
        required this.aboutSite,
        required this.googleAnalyticsId,
        required this.googleMapsApiKey,
        required this.facebookAppId,
        required this.facebookSecretKey,
        required this.googleClientId,
        required this.googleSecretKey,
        required this.oneSignalWebPushNotifications,
        required this.taxCalculationWith,
        required this.deliveryCalculationSettings,
        required this.activePaymentGateway,
        required this.paymentGatewayMode,
        required this.seoTitle,
        required this.seoKeywords,
        required this.seoDescription,
        required this.liveTracking,
        required this.adminDeliveryPersons,
        required this.deliveryRadius,
        required this.firebasePushNotificationToken,
        required this.cmoonMode,
        required this.minFoodPreparationTime,
        required this.maxFoodPreparationTime,
        required this.pancardNumber,
        required this.gstNumber,
        required this.invoiceFrom,
        required this.status,
        required this.createdAt,
        required this.updatedAt,
    });

    factory SupportDataModel.fromJson(Map<String, dynamic> json) => SupportDataModel(
        id: json["id"],
        siteTitle: json["site_title"],
        adminLogoImage: json["admin_logo_image"],
        logo: json["logo"],
        favicon: json["favicon"],
        noReplyEmailId: json["no_reply_email_id"],
        contactNumber: json["contact_number"],
        customerCareNumber: json["customer_care_number"],
        customerCareWorkingHours: json["customer_care_working_hours"],
        contactEmail: json["contact_email"],
        supportEmail: json["support_email"],
        address: json["address"],
        aboutSite: json["about_site"],
        googleAnalyticsId: json["google_analytics_id"],
        googleMapsApiKey: json["google_maps_api_key"],
        facebookAppId: json["facebook_app_id"],
        facebookSecretKey: json["facebook_secret_key"],
        googleClientId: json["google_client_id"],
        googleSecretKey: json["google_secret_key"],
        oneSignalWebPushNotifications: json["one_signal_web_push_notifications"],
        taxCalculationWith: json["tax_calculation_with"],
        deliveryCalculationSettings: json["delivery_calculation_settings"],
        activePaymentGateway: json["active_payment_gateway"],
        paymentGatewayMode: json["payment_gateway_mode"],
        seoTitle: json["seo_title"],
        seoKeywords: json["seo_keywords"],
        seoDescription: json["seo_description"],
        liveTracking: json["live_tracking"],
        adminDeliveryPersons: json["admin_delivery_persons"],
        deliveryRadius: json["delivery_radius"],
        firebasePushNotificationToken: json["firebase_push_notification_token"],
        cmoonMode: json["cmoon_mode"],
        minFoodPreparationTime: json["min_food_preparation_time"],
        maxFoodPreparationTime: json["max_food_preparation_time"],
        pancardNumber: json["pancard_number"],
        gstNumber: json["gst_number"],
        invoiceFrom: json["invoice_from"],
        status: json["status"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "site_title": siteTitle,
        "admin_logo_image": adminLogoImage,
        "logo": logo,
        "favicon": favicon,
        "no_reply_email_id": noReplyEmailId,
        "contact_number": contactNumber,
        "customer_care_number": customerCareNumber,
        "customer_care_working_hours": customerCareWorkingHours,
        "contact_email": contactEmail,
        "support_email": supportEmail,
        "address": address,
        "about_site": aboutSite,
        "google_analytics_id": googleAnalyticsId,
        "google_maps_api_key": googleMapsApiKey,
        "facebook_app_id": facebookAppId,
        "facebook_secret_key": facebookSecretKey,
        "google_client_id": googleClientId,
        "google_secret_key": googleSecretKey,
        "one_signal_web_push_notifications": oneSignalWebPushNotifications,
        "tax_calculation_with": taxCalculationWith,
        "delivery_calculation_settings": deliveryCalculationSettings,
        "active_payment_gateway": activePaymentGateway,
        "payment_gateway_mode": paymentGatewayMode,
        "seo_title": seoTitle,
        "seo_keywords": seoKeywords,
        "seo_description": seoDescription,
        "live_tracking": liveTracking,
        "admin_delivery_persons": adminDeliveryPersons,
        "delivery_radius": deliveryRadius,
        "firebase_push_notification_token": firebasePushNotificationToken,
        "cmoon_mode": cmoonMode,
        "min_food_preparation_time": minFoodPreparationTime,
        "max_food_preparation_time": maxFoodPreparationTime,
        "pancard_number": pancardNumber,
        "gst_number": gstNumber,
        "invoice_from": invoiceFrom,
        "status": status,
        "created_at": createdAt,
        "updated_at": updatedAt,
    };
}
