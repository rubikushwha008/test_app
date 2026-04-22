// To parse this JSON data, do
//
//     final deliveryInstructionModel = deliveryInstructionModelFromJson(jsonString);

import 'dart:convert';

DeliveryInstructionModel deliveryInstructionModelFromJson(String str) =>
    DeliveryInstructionModel.fromJson(json.decode(str));

String deliveryInstructionModelToJson(DeliveryInstructionModel data) =>
    json.encode(data.toJson());

class DeliveryInstructionModel {
  String instructionType;
  bool status;

  DeliveryInstructionModel({
    required this.instructionType,
    required this.status,
  });

  factory DeliveryInstructionModel.fromJson(Map<String, dynamic> json) =>
      DeliveryInstructionModel(
        instructionType: json["instruction_type"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "instruction_type": instructionType,
        "status": status,
      };
}
