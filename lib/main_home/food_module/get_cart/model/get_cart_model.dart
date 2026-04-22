import 'package:willcartfood/main_home/food_module/get_cart/model/cart_data_model.dart';

import 'dart:convert';

A aFromJson(String str) => A.fromJson(json.decode(str));
String aToJson(A data) => json.encode(data.toJson());

class A {
  A({
    String? errCode,
    String? title,
    String? message,
    String? sessCartId,
    GetCartData? data,
  }) {
    _errCode = errCode;
    _title = title;
    _message = message;
    _sessCartId = sessCartId;
    _data = data;
  }

  A.fromJson(dynamic json) {
    _errCode = json['err_code'];
    _title = json['title'];
    _message = json['message'];
    _sessCartId = json['sess_cart_id'];
    _data = json['data'] != null ? GetCartData.fromJson(json['data']) : null;
  }
  String? _errCode;
  String? _title;
  String? _message;
  String? _sessCartId;
  GetCartData? _data;
  A copyWith({
    String? errCode,
    String? title,
    String? message,
    String? sessCartId,
    GetCartData? data,
  }) =>
      A(
        errCode: errCode ?? _errCode,
        title: title ?? _title,
        message: message ?? _message,
        sessCartId: sessCartId ?? _sessCartId,
        data: data ?? _data,
      );
  String? get errCode => _errCode;
  String? get title => _title;
  String? get message => _message;
  String? get sessCartId => _sessCartId;
  GetCartData? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['err_code'] = _errCode;
    map['title'] = _title;
    map['message'] = _message;
    map['sess_cart_id'] = _sessCartId;
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    return map;
  }
}
