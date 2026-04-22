// To parse this JSON data, do
//
//     final walletRechargeRazorpayResponse = walletRechargeRazorpayResponseFromJson(jsonString);

import 'dart:convert';

WalletRechargeRazorpayResponse walletRechargeRazorpayResponseFromJson(
        String str) =>
    WalletRechargeRazorpayResponse.fromJson(json.decode(str));

String walletRechargeRazorpayResponseToJson(
        WalletRechargeRazorpayResponse data) =>
    json.encode(data.toJson());

class WalletRechargeRazorpayResponse {
  String paymentGatewayAccessKey;
  String amount;
  String customerMobile;
  String customerEmail;
  String razorpayOrderId;
  String refId;

  WalletRechargeRazorpayResponse({
    required this.paymentGatewayAccessKey,
    required this.amount,
    required this.customerMobile,
    required this.customerEmail,
    required this.razorpayOrderId,
    required this.refId,
  });

  factory WalletRechargeRazorpayResponse.fromJson(Map<String, dynamic> json) =>
      WalletRechargeRazorpayResponse(
        paymentGatewayAccessKey: json["payment_gateway_access_key"],
        amount: json["amount"],
        customerMobile: json["customer_mobile"],
        customerEmail: json["customer_email"],
        razorpayOrderId: json["razorpay_order_id"],
        refId: json["ref_id"],
      );

  Map<String, dynamic> toJson() => {
        "payment_gateway_access_key": paymentGatewayAccessKey,
        "amount": amount,
        "customer_mobile": customerMobile,
        "customer_email": customerEmail,
        "razorpay_order_id": razorpayOrderId,
        "ref_id": refId,
      };
}
