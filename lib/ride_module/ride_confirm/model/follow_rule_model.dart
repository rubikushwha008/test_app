// To parse this JSON data, do
//
//     final followRulesModel = followRulesModelFromJson(jsonString);

import 'dart:convert';

FollowRulesModel followRulesModelFromJson(String str) =>
    FollowRulesModel.fromJson(json.decode(str));

String followRulesModelToJson(FollowRulesModel data) =>
    json.encode(data.toJson());

class FollowRulesModel {
  String errCode;
  List<RuleData> data;

  FollowRulesModel({
    required this.errCode,
    required this.data,
  });

  factory FollowRulesModel.fromJson(Map<String, dynamic> json) =>
      FollowRulesModel(
        errCode: json["err_code"],
        data:
            List<RuleData>.from(json["data"].map((x) => RuleData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class RuleData {
  String id;
  String title;

  RuleData({
    required this.id,
    required this.title,
  });

  factory RuleData.fromJson(Map<String, dynamic> json) => RuleData(
        id: json["id"],
        title: json["title"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
      };
}
