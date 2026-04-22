class QuntyUpdateModel {
  QuntyUpdateModel({
    required this.errCode,
    required this.title,
    required this.message,
  });
  late final String errCode;
  late final String title;
  late final String message;

  QuntyUpdateModel.fromJson(Map<String, dynamic> json){
    errCode = json['err_code'];
    title = json['title'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['err_code'] = errCode;
    _data['title'] = title;
    _data['message'] = message;
    return _data;
  }
}