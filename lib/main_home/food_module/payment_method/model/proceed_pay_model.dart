import 'dart:convert';

ProceedPayModel proceedPayModelFromJson(String str) =>
    ProceedPayModel.fromJson(json.decode(str));

String proceedPayModelToJson(ProceedPayModel data) =>
    json.encode(data.toJson());

class ProceedPayModel {
  final String errCode;
  final String title;
  final String message;
  final String refId;
  final String discountTotal;
  final String arriveTime;
  final String minDeliveryTime;
  final String rewardPoints;
  final String? paymentGatewayWebUrl;
  final PhonepayInfo? phonepayInfo;

  ProceedPayModel({
    required this.errCode,
    required this.title,
    required this.message,
    required this.refId,
    required this.discountTotal,
    required this.arriveTime,
    required this.minDeliveryTime,
    required this.rewardPoints,
    this.paymentGatewayWebUrl,
    this.phonepayInfo,
  });

  factory ProceedPayModel.fromJson(Map<String, dynamic> json) =>
      ProceedPayModel(
        errCode: json["err_code"] ?? "",
        title: json["title"] ?? "",
        message: json["message"] ?? "",
        refId: json["ref_id"] ?? "",
        discountTotal: json["discount_total"].toString(),
        arriveTime: json["arriveTime"] ?? "",
        minDeliveryTime: json["min_delivery_time"] ?? "",
        rewardPoints: json["reward_points"].toString(),
        paymentGatewayWebUrl: json["payment_gateway_web_url"],
        phonepayInfo: json["phonepay_info"] != null
            ? PhonepayInfo.fromJson(json["phonepay_info"])
            : null,
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "title": title,
        "message": message,
        "ref_id": refId,
        "discount_total": discountTotal,
        "arriveTime": arriveTime,
        "min_delivery_time": minDeliveryTime,
        "reward_points": rewardPoints,
        "payment_gateway_web_url": paymentGatewayWebUrl,
        "phonepay_info": phonepayInfo?.toJson(),
      };
}

class PhonepayInfo {
  final String callbackUrl;
  final String enviroment;
  final String iosEnviroment;
  final String merchantId;
  final String refId;
  final String amount;
  final String customerMobile;
  final String customerEmail;
  final String customersId;
  final String clientId;
  final String clientSecret;
  final String flowid;
  final String accessToken;
  final String expireAt;
  final String state;

  PhonepayInfo({
    required this.callbackUrl,
    required this.enviroment,
    required this.iosEnviroment,
    required this.merchantId,
    required this.refId,
    required this.amount,
    required this.customerMobile,
    required this.customerEmail,
    required this.customersId,
    required this.clientId,
    required this.clientSecret,
    required this.flowid,
    required this.accessToken,
    required this.expireAt,
    required this.state,
  });

  factory PhonepayInfo.fromJson(Map<String, dynamic> json) => PhonepayInfo(
        callbackUrl: json["callbackUrl"] ?? "",
        enviroment: json["enviroment"] ?? "PRODUCTION",
        merchantId: json["merchantID"] ?? "",
        refId: json["ref_id"] ?? "",
        amount: json["amount"].toString() ?? '0',
        customerMobile: json["customer_mobile"] ?? "",
        customerEmail: json["customer_email"] ?? "",
        iosEnviroment: json['ios_environment'] ?? "live",
        customersId: json["customers_id"] ?? "",
        clientId: json["client_id"] ?? "",
        clientSecret: json["client_secret"] ?? "",
        flowid: json["flowid"] ?? "",
        accessToken: json["access_token"] ?? "",
        expireAt: json["expireAt"].toString() ?? '0',
        state: json["state"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "callbackUrl": callbackUrl,
        "enviroment": enviroment,
        "merchantID": merchantId,
        "ref_id": refId,
        "amount": amount,
        "customer_mobile": customerMobile,
        "customer_email": customerEmail,
        "customers_id": customersId,
        "client_id": clientId,
        "client_secret": clientSecret,
        "flowid": flowid,
        "access_token": accessToken,
        "expireAt": expireAt,
        "state": state,
        'ios_environment': iosEnviroment
      };
}
