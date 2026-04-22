import 'dart:convert';

import 'package:willcartfood/main_home/accounts/models/page_data_model.dart';

class PrivacyPolicyResponseModel {
  final String message;
  final PageDataModel page;

  PrivacyPolicyResponseModel({
    required this.message,
    required this.page,
  });

  factory PrivacyPolicyResponseModel.fromJson(String source) =>
      PrivacyPolicyResponseModel.fromMap(json.decode(source));

  factory PrivacyPolicyResponseModel.fromMap(Map<String, dynamic> map) {
    return PrivacyPolicyResponseModel(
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

// class Page {
//   final String id;
//   final String name;
//   final String description;
//   final String metaTitle;
//   final String metaDescription;
//   final String metaKeywords;
//   final String createdAt;
//   final String updatedAt;
//   final String status;
//   final String duration;

//   Page({
//     required this.id,
//     required this.name,
//     required this.description,
//     required this.metaTitle,
//     required this.metaDescription,
//     required this.metaKeywords,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.status,
//     required this.duration,
//   });

//   factory Page.fromMap(Map<String, dynamic> map) {
//     return Page(
//       id: map['id'],
//       name: map['name'] ?? 'NA',
//       description: map['description'] ?? 'NA',
//       metaTitle: map['meta_title'] ?? 'NA',
//       metaDescription: map['meta_description'] ?? 'NA',
//       metaKeywords: map['meta_keywords'] ?? 'NA',
//       createdAt: map['created_at'] ?? 'NA',
//       updatedAt: map['updated_at'] ?? 'NA',
//       status: map['status'] ?? 'NA',
//       duration: map['duration'] ?? 'NA',
//     );
//   }

//   String toJson() => json.encode(toMap());

//   Map<String, dynamic> toMap() {
//     return {
//       'id': id,
//       'name': name,
//       'description': description,
//       'meta_title': metaTitle,
//       'meta_description': metaDescription,
//       'meta_keywords': metaKeywords,
//       'created_at': createdAt,
//       'updated_at': updatedAt,
//       'status': status,
//       'duration': duration,
//     };
//   }
// }
