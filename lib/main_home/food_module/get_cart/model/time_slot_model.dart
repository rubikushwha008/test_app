// To parse this JSON data, do
//
//     final timeSlotModel = timeSlotModelFromJson(jsonString);

import 'dart:convert';

TimeSlotModel timeSlotModelFromJson(String str) =>
    TimeSlotModel.fromJson(json.decode(str));

String timeSlotModelToJson(TimeSlotModel data) => json.encode(data.toJson());

class TimeSlotModel {
  String errCode;
  List<TimeSlot> data;
  String message;

  TimeSlotModel({
    required this.errCode,
    required this.data,
    required this.message,
  });

  factory TimeSlotModel.emptyModel() =>
      TimeSlotModel(data: [], errCode: "", message: "");

  factory TimeSlotModel.fromJson(Map<String, dynamic> json) => TimeSlotModel(
        errCode: json["err_code"],
        data:
            List<TimeSlot>.from(json["data"].map((x) => TimeSlot.fromJson(x))),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "message": message,
      };

  TimeSlotModel copyWith({
    String? errCode,
    List<TimeSlot>? data,
    String? message,
  }) {
    return TimeSlotModel(
      errCode: errCode ?? this.errCode,
      data: data ?? this.data,
      message: message ?? this.message,
    );
  }
}

class TimeSlot {
  String slot;
  String value;
  bool selectValue;

  TimeSlot({
    required this.slot,
    required this.value,
    required this.selectValue,
  });

  factory TimeSlot.fromJson(Map<String, dynamic> json) => TimeSlot(
        slot: json["slot"],
        value: json["value"],
        selectValue: json["select_value"] ?? false,
      );

  Map<String, dynamic> toJson() =>
      {"slot": slot, "value": value, 'select_value': selectValue};

  TimeSlot copyWith({
    String? slot,
    String? value,
    bool? selectValue,
  }) {
    return TimeSlot(
      slot: slot ?? this.slot,
      value: value ?? this.value,
      selectValue: selectValue ?? this.selectValue,
    );
  }
}
