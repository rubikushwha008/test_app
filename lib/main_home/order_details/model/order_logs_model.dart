import 'dart:convert';

OrdersLogModel ordersLogModelFromJson(String str) =>
    OrdersLogModel.fromJson(json.decode(str));

String ordersLogModelToJson(OrdersLogModel data) => json.encode(data.toJson());

class OrdersLogModel {
  String displayLable;
  String currentStatus;
  String description;
  String dateTime;
  String actionActivated;
  String image;

  OrdersLogModel({
    required this.displayLable,
    required this.currentStatus,
    required this.description,
    required this.dateTime,
    required this.actionActivated,
    required this.image,
  });

  factory OrdersLogModel.fromJson(Map<String, dynamic> json) => OrdersLogModel(
        displayLable: json["display_lable"].toString(),
        currentStatus: json["current_status"].toString(),
        description: json["description"].toString(),
        dateTime: json["date_time"].toString(),
        actionActivated: json["action_activated"].toString(),
        image: json["image"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "display_lable": displayLable,
        "current_status": currentStatus,
        "description": description,
        "date_time": dateTime,
        "action_activated": actionActivated,
        "image": image,
      };
}
