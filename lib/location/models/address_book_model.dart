//
//     final addressBookModel = addressBookModelFromJson(jsonString);

import 'dart:convert';

AddressBookModel addressBookModelFromJson(String str) =>
    AddressBookModel.fromJson(json.decode(str));

String addressBookModelToJson(AddressBookModel data) =>
    json.encode(data.toJson());

class AddressBookModel {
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
  int defaultMaxDistance;
  double distance;
  AddressBookModel({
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
    required this.defaultMaxDistance,
    required this.distance,
  });

  factory AddressBookModel.fromJson(Map<String, dynamic> json) =>
      AddressBookModel(
        id: json["id"],
        customerName: json["customer_name"] ?? 'NA',

        customersId: json["customers_id"] ?? 'NA',
        addressType: json["address_type"] ?? 'NA',
        addressTypeText: json["address_type_text"] ?? 'NA',
        address: json["address"] ?? '',
        addressDescription: json["address_description"] ?? 'NA',
        doorNo: json["door_no"] ?? 'NA',
        landmark: json["landmark"] ?? 'NA',
        latitude: json["latitude"] ?? 'NA',
        longitude: json["longitude"] ?? 'NA',
        contactNumber: json["contact_number"]??'NA',
        defaultMaxDistance: json["default_max_distance"]??0,
        distance: json["distance"] != null?json["distance"]?.toDouble():0.0,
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
        "default_max_distance": defaultMaxDistance,
        "distance": distance,
      };
}



