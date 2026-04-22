// To parse this JSON data, do
//
//     final createMembershipResponse = createMembershipResponseFromJson(jsonString);

import 'dart:convert';

CreateMembershipResponse createMembershipResponseFromJson(String str) =>
    CreateMembershipResponse.fromJson(json.decode(str));

String createMembershipResponseToJson(CreateMembershipResponse data) =>
    json.encode(data.toJson());

class CreateMembershipResponse {
  String paymentGatewayAccessKey;
  String paymentGatewaySecret;
  String razorpayOrderId;
  String refId;
  String planAmount;
  String customerMobile;
  String customerEmail;

  CreateMembershipResponse(
      {required this.paymentGatewayAccessKey,
      required this.paymentGatewaySecret,
      required this.razorpayOrderId,
      required this.refId,
      required this.planAmount,
      required this.customerEmail,
      required this.customerMobile});

  factory CreateMembershipResponse.fromJson(Map<String, dynamic> json) =>
      CreateMembershipResponse(
        paymentGatewayAccessKey: json["payment_gateway_access_key"],
        paymentGatewaySecret: json["payment_gateway_secret"],
        razorpayOrderId: json["razorpay_order_id"],
        refId: json["ref_id"],
        planAmount: json["plan_amount"],
        customerMobile: json["customer_mobile"],
        customerEmail: json["customer_email"],
      );

  Map<String, dynamic> toJson() => {
        "payment_gateway_access_key": paymentGatewayAccessKey,
        "payment_gateway_secret": paymentGatewaySecret,
        "razorpay_order_id": razorpayOrderId,
        "ref_id": refId,
        "plan_amount": planAmount,
        "customer_mobile": customerMobile,
        "customer_email": customerEmail,
      };
}
