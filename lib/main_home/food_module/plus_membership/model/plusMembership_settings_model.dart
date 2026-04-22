import 'dart:convert';

PlusMembershipSettingsModel plusMembershipSettingsModelFromJson(String str) =>
    PlusMembershipSettingsModel.fromJson(json.decode(str));

String plusMembershipSettingsModelToJson(PlusMembershipSettingsModel data) =>
    json.encode(data.toJson());

class PlusMembershipSettingsModel {
  String id;
  String amount;
  String cutoffAmount;
  String durationMonths;
  String deliveryFee;
  String deliveryFeeAbovePrice;
  String discountPercentage;
  String updatedAt;
  String status;

  PlusMembershipSettingsModel({
    required this.id,
    required this.amount,
    required this.cutoffAmount,
    required this.durationMonths,
    required this.deliveryFee,
    required this.deliveryFeeAbovePrice,
    required this.discountPercentage,
    required this.updatedAt,
    required this.status,
  });

  factory PlusMembershipSettingsModel.fromJson(Map<String, dynamic> json) =>
      PlusMembershipSettingsModel(
        id: json["id"],
        amount: json["amount"],
        cutoffAmount: json["cutoff_amount"],
        durationMonths: json["duration_months"],
        deliveryFee: json["delivery_fee"],
        deliveryFeeAbovePrice: json["delivery_fee_above_price"],
        discountPercentage: json["discount_percentage"],
        updatedAt: json["updated_at"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "amount": amount,
        "cutoff_amount": cutoffAmount,
        "duration_months": durationMonths,
        "delivery_fee": deliveryFee,
        "delivery_fee_above_price": deliveryFeeAbovePrice,
        "discount_percentage": discountPercentage,
        "updated_at": updatedAt,
        "status": status,
      };
}
