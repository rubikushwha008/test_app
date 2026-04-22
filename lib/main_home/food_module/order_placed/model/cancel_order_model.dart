class CancelOrderModel {
  CancelOrderModel({
    required this.errCode,
    required this.title,
    required this.message,
    required this.data,
  });
  late final String errCode;
  late final String title;
  late final String message;
  late final String data;

  CancelOrderModel.fromJson(Map<String, dynamic> json) {
    errCode = json['err_code'] ?? '';
    title = json['title'] ?? "";
    message = json['message'] ?? "";
    data = json['data'] ?? '';
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['err_code'] = errCode;
    _data['title'] = title;
    _data['message'] = message;
    _data['data'] = data;
    return _data;
  }
}
