// To parse this JSON data, do
//
//     final newFareModel = newFareModelFromJson(jsonString);

import 'dart:convert';

NewFareModel newFareModelFromJson(String str) =>
    NewFareModel.fromJson(json.decode(str));

String newFareModelToJson(NewFareModel data) => json.encode(data.toJson());

class NewFareModel {
  String errCode;
  String serviceStatus;
  String message;
  NewFare data;

  NewFareModel({
    required this.errCode,
    required this.serviceStatus,
    required this.message,
    required this.data,
  });

  factory NewFareModel.fromJson(Map<String, dynamic> json) => NewFareModel(
        errCode: json["err_code"],
        serviceStatus: json['service_status'] ?? '',
        message: json['message'] ?? '',
        data: json["data"] != null
            ? NewFare.fromJson(json["data"])
            : NewFare(
                oldBaseFare: '',
                newBasicFareAmount: '',
                otherTax: '',
                grandTotal: '',
                distance: '',
                fromLocation: ''),
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "service_status": serviceStatus,
        'message': message,
        "data": data.toJson(),
      };
}

class NewFare {
  String oldBaseFare;
  String newBasicFareAmount;
  String otherTax;
  String grandTotal;
  String distance;
  String fromLocation;

  NewFare(
      {required this.oldBaseFare,
      required this.newBasicFareAmount,
      required this.otherTax,
      required this.grandTotal,
      required this.distance,
      required this.fromLocation});

  factory NewFare.fromJson(Map<String, dynamic> json) => NewFare(
      oldBaseFare: json["old_base_fare"] ?? '',
      newBasicFareAmount: json["new_basic_fare_amount"] ?? '',
      otherTax: json["other_tax"] ?? '',
      grandTotal: json["grand_total"] ?? '',
      distance: json['distance'].toString() ?? "",
      fromLocation: json['from_location'] ?? "");

  Map<String, dynamic> toJson() => {
        "old_base_fare": oldBaseFare,
        "new_basic_fare_amount": newBasicFareAmount,
        "other_tax": otherTax,
        "grand_total": grandTotal,
        'distance': distance,
        "from_location": fromLocation
      };
}
