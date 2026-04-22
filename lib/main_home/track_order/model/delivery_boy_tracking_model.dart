// To parse this JSON data, do
//
//     final driverTrackingModel = driverTrackingModelFromJson(jsonString);

import 'dart:convert';

DeliveryBoyTrackingModel driverTrackingModelFromJson(String str) =>
    DeliveryBoyTrackingModel.fromJson(json.decode(str));

String driverTrackingModelToJson(DeliveryBoyTrackingModel data) =>
    json.encode(data.toJson());

class DeliveryBoyTrackingModel {
  DeliveryboyLocationData deliveryboyLocation;
  CustomerLocationData customerLocation;

  DeliveryBoyTrackingModel({
    required this.deliveryboyLocation,
    required this.customerLocation,
  });

  factory DeliveryBoyTrackingModel.fromJson(Map<String, dynamic> json) =>
      DeliveryBoyTrackingModel(
        deliveryboyLocation:
            DeliveryboyLocationData.fromJson(json["deliveryboy_location"]),
        customerLocation: CustomerLocationData.fromJson(json["customer_location"]),
      );

  Map<String, dynamic> toJson() => {
        "deliveryboy_location": deliveryboyLocation.toJson(),
        "customer_location": customerLocation.toJson(),
      };
}

class CustomerLocationData {
  String deliveryLat;
  String deliveryLng;

  CustomerLocationData({
    required this.deliveryLat,
    required this.deliveryLng,
  });

  factory CustomerLocationData.fromJson(Map<String, dynamic> json) =>
      CustomerLocationData(
        deliveryLat: json["delivery_lat"] ?? "",
        deliveryLng: json["delivery_lng"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "delivery_lat": deliveryLat,
        "delivery_lng": deliveryLng,
      };
}

class DeliveryboyLocationData {
  String latitude;
  String longitude;

  DeliveryboyLocationData({
    required this.latitude,
    required this.longitude,
  });

  factory DeliveryboyLocationData.fromJson(Map<String, dynamic> json) =>
      DeliveryboyLocationData(
        latitude: json["latitude"] ?? "",
        longitude: json["longitude"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
      };
}
