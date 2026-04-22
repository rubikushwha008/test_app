import 'dart:convert';

import 'package:willcartfood/main_home/accounts/models/page_data_model.dart';

class AboutUsResponse {
  final String message;
  final PageDataModel page;

  AboutUsResponse({
    required this.message,
    required this.page,
  });

  factory AboutUsResponse.fromJson(String source) =>
      AboutUsResponse.fromMap(json.decode(source));

  factory AboutUsResponse.fromMap(Map<String, dynamic> map) {
    return AboutUsResponse(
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
