class PaymentOptionsConfigModel {
  PaymentOptionsConfigModel(
      {required this.errCode,
      required this.title,
      required this.message,
      required this.data,
      required this.walletAmount});
  late final String errCode;
  late final String title;
  late final String message;
  late final List<PaymentData> data;
  late final String walletAmount;

  PaymentOptionsConfigModel.fromJson(Map<String, dynamic> json) {
    errCode = json['err_code'] ?? "";
    title = json['title'] ?? "";
    message = json['message'];
    walletAmount = json['wallet_amount'].toString() ?? '';
    data =
        List.from(json['data']).map((e) => PaymentData.fromJson(e)).toList() ??
            [];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['err_code'] = errCode;
    _data['title'] = title;
    _data['message'] = message;
    _data['wallet_amount'] = walletAmount.toString();
    _data['data'] = data.map((e) => e.toJson()).toList();
    return _data;
  }
}

class PaymentData {
  PaymentData({
    required this.name,
    required this.note,
    required this.description,
    required this.value,
    required this.image,
    required this.enabled,
  });
  late final String name;
  late final String note;
  late final String description;
  late final String value;
  late final String image;
  late final bool enabled;

  PaymentData.fromJson(Map<String, dynamic> json) {
    name = json['name'] ?? "";
    note = json['note'] ?? '';
    description = json['description'] ?? '';
    value = json['value'] ?? "";
    image = json['image'] ?? "";
    enabled = json['enabled'] ?? false;
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['name'] = name;
    _data['note'] = note;
    _data['description'] = description;
    _data['value'] = value;
    _data['image'] = image;
    _data['enabled'] = enabled;
    return _data;
  }
}
