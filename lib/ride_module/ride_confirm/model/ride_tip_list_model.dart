// To parse this JSON data, do
//
//     final getTipListModel = getTipListModelFromJson(jsonString);

import 'dart:convert';

GetTipListModel getTipListModelFromJson(String str) =>
    GetTipListModel.fromJson(json.decode(str));

String getTipListModelToJson(GetTipListModel data) =>
    json.encode(data.toJson());

class GetTipListModel {
  String errCode;
  List<TipData> data;
  String tip;

  GetTipListModel({
    required this.errCode,
    required this.data,
    required this.tip,
  });

  factory GetTipListModel.fromJson(Map<String, dynamic> json) =>
      GetTipListModel(
        errCode: json["err_code"],
        data: List<TipData>.from(json["data"].map((x) => TipData.fromJson(x))),
        tip: json["tip"],
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "tip": tip,
      };
}

class TipData {
  String id;
  String tipAmount;
  bool isSelected;

  TipData({
    required this.id,
    required this.tipAmount,
    this.isSelected = false,
  });

  factory TipData.fromJson(Map<String, dynamic> json) => TipData(
        id: json["id"],
        tipAmount: json["tip_amount"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "tip_amount": tipAmount,
      };
}
