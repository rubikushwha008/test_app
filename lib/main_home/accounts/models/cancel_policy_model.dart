import 'dart:convert';

import 'package:willcartfood/main_home/accounts/models/page_data_model.dart';

class CancelPolicyResponseModel {
  final String message;
  final PageDataModel page;

  CancelPolicyResponseModel({
    required this.message,
    required this.page,
  });

  factory CancelPolicyResponseModel.fromJson(String source) =>
      CancelPolicyResponseModel.fromMap(json.decode(source));

  factory CancelPolicyResponseModel.fromMap(Map<String, dynamic> map) {
    return CancelPolicyResponseModel(
      message: map['message'],
      page: PageDataModel.fromMap(map['page']),
    );
  }

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() {
    return {
      'message': message,
      'page': page.toMap(),
    };
  }
}
