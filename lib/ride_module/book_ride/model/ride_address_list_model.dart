// To parse this JSON data, do
//
//     final rideAddressListModel = rideAddressListModelFromJson(jsonString);

import 'dart:convert';

List<RideAddressListModel> rideAddressListModelFromJson(String str) =>
    List<RideAddressListModel>.from(
        json.decode(str).map((x) => RideAddressListModel.fromJson(x)));

String rideAddressListModelToJson(List<RideAddressListModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class RideAddressListModel {
  String id;
  String customerName;
  String customersId;
  String addressType;
  String addressDescription;
  String addressTypeText;
  String address;
  String doorNo;
  String landmark;
  String latitude;
  String longitude;
  String contactNumber;
  String apptype;
  dynamic distance;
  String mobile;
  int defaultMaxDistance;

  RideAddressListModel({
    required this.id,
    required this.customerName,
    required this.customersId,
    required this.addressType,
    required this.addressDescription,
    required this.addressTypeText,
    required this.address,
    required this.doorNo,
    required this.landmark,
    required this.latitude,
    required this.longitude,
    required this.contactNumber,
    required this.apptype,
    required this.distance,
    required this.mobile,
    required this.defaultMaxDistance,
  });

  factory RideAddressListModel.fromJson(Map<String, dynamic> json) =>
      RideAddressListModel(
        id: json["id"] ?? "",
        customerName: json["customer_name"] ?? "",
        customersId: json["customers_id"] ?? "",
        addressType: json["address_type"] ?? "",
        addressDescription: json["address_description"] ?? "",
        addressTypeText: json["address_type_text"] ?? "",
        address: json["address"] ?? "",
        doorNo: json["door_no"] ?? "",
        landmark: json["landmark"] ?? "",
        latitude: json["latitude"] ?? "",
        longitude: json["longitude"] ?? "",
        contactNumber: json["contact_number"] ?? "",
        apptype: json["apptype"] ?? "",
        distance: json["distance"] ?? "",
        mobile: json["mobile"] ?? "",
        defaultMaxDistance: json["default_max_distance"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "customer_name": customerName,
        "customers_id": customersId,
        "address_type": addressType,
        "address_description": addressDescription,
        "address_type_text": addressTypeText,
        "address": address,
        "door_no": doorNo,
        "landmark": landmark,
        "latitude": latitude,
        "longitude": longitude,
        "contact_number": contactNumber,
        "apptype": apptype,
        "distance": distance,
        "mobile": mobile,
        "default_max_distance": defaultMaxDistance,
      };
}
