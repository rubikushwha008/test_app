class PaymentResponseModel {
  final String refId;
  final String saltKey;
  final int keyIndex;
  final String environment;
  final String iosEnvironment;
  final String merchantId;
  final String customerId;
  final String customerEmail;
  final String customerMobile;
  final double amount;
  final String callbackUrl;

  PaymentResponseModel({
    required this.refId,
    required this.saltKey,
    required this.keyIndex,
    required this.environment,
    required this.iosEnvironment,
    required this.merchantId,
    required this.customerId,
    required this.customerEmail,
    required this.customerMobile,
    required this.amount,
    required this.callbackUrl,
  });

  factory PaymentResponseModel.fromJson(Map<String, dynamic> json) {
    return PaymentResponseModel(
      refId: json['ref_id'],
      saltKey: json['salt_key'],
      keyIndex: json['key_index'],
      environment: json['enviroment'],
      iosEnvironment: json['ios_environment'],
      merchantId: json['merchantID'],
      customerId: json['customers_id'],
      customerEmail: json['customer_email'],
      customerMobile: json['customer_mobile'],
      amount: (json['amount'] as num).toDouble(),
      callbackUrl: json['call_back_url'],
    );
  }
}
