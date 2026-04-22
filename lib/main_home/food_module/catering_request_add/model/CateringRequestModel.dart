class CateringRequestModel {
  CateringRequestModel({
    required this.errCode,
    required this.title,
    required this.message,
  });
  late final dynamic errCode;
  late final dynamic title;
  late final dynamic message;

  CateringRequestModel.fromJson(Map<dynamic, dynamic> json){
    errCode = json['err_code'];
    title = json['title'];
    message = json['message'];
  }

  Map<dynamic, dynamic> toJson() {
    final _data = <dynamic, dynamic>{};
    _data['err_code'] = errCode;
    _data['title'] = title;
    _data['message'] = message;
    return _data;
  }
}