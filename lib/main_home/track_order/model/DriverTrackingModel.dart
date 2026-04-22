// To parse this JSON data, do
//
//     final driverTrackingModel = driverTrackingModelFromJson(jsonString);

import 'dart:convert';

DriverTrackingModel driverTrackingModelFromJson(String str) =>
    DriverTrackingModel.fromJson(json.decode(str));

String driverTrackingModelToJson(DriverTrackingModel data) =>
    json.encode(data.toJson());

class DriverTrackingModel {
  String errCode;
  String title;
  DeliveryboyLocation deliveryboyLocation;
  CustomerLocation customerLocation;

  DriverTrackingModel({
    required this.errCode,
    required this.title,
    required this.deliveryboyLocation,
    required this.customerLocation,
  });

  factory DriverTrackingModel.fromJson(Map<String, dynamic> json) =>
      DriverTrackingModel(
        errCode: json["err_code"] ?? "",
        title: json["title"] ?? "",
        deliveryboyLocation:
            DeliveryboyLocation.fromJson(json["deliveryboy_location"]),
        customerLocation: CustomerLocation.fromJson(json["customer_location"]),
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "title": title,
        "deliveryboy_location": deliveryboyLocation.toJson(),
        "customer_location": customerLocation.toJson(),
      };
}

class CustomerLocation {
  String deliveryLat;
  String deliveryLng;

  CustomerLocation({
    required this.deliveryLat,
    required this.deliveryLng,
  });

  factory CustomerLocation.fromJson(Map<String, dynamic> json) =>
      CustomerLocation(
        deliveryLat: json["delivery_lat"] ?? "",
        deliveryLng: json["delivery_lng"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "delivery_lat": deliveryLat,
        "delivery_lng": deliveryLng,
      };
}

class DeliveryboyLocation {
  String latitude;
  String longitude;

  DeliveryboyLocation({
    required this.latitude,
    required this.longitude,
  });

  factory DeliveryboyLocation.fromJson(Map<String, dynamic> json) =>
      DeliveryboyLocation(
        latitude: json["latitude"] ?? "",
        longitude: json["longitude"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
      };
}
