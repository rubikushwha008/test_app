import 'dart:convert';

import 'package:willcartfood/main_home/accounts/models/page_data_model.dart';

class TermsAndCondiResponseModel {
  final String message;
  final PageDataModel page;

  TermsAndCondiResponseModel({
    required this.message,
    required this.page,
  });

  factory TermsAndCondiResponseModel.fromJson(String source) =>
      TermsAndCondiResponseModel.fromMap(json.decode(source));

  factory TermsAndCondiResponseModel.fromMap(Map<String, dynamic> map) {
    return TermsAndCondiResponseModel(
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
