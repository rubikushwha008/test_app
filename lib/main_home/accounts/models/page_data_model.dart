import 'dart:convert';

class PageDataModel {
  final String id;
  final String name;
  final String description;
  final String metaTitle;
  final String metaDescription;
  final String metaKeywords;
  final String createdAt;
  final String updatedAt;
  final String status;
  final String duration;
  final String durationInSeconds;

  PageDataModel(
      {required this.id,
      required this.name,
      required this.description,
      required this.metaTitle,
      required this.metaDescription,
      required this.metaKeywords,
      required this.createdAt,
      required this.updatedAt,
      required this.status,
      required this.duration,
      required this.durationInSeconds});

  factory PageDataModel.fromMap(Map<String, dynamic> map) {
    return PageDataModel(
        id: map['id'],
        name: map['name'] ?? 'NA',
        description: map['description'] ?? 'NA',
        metaTitle: map['meta_title'] ?? 'NA',
        metaDescription: map['meta_description'] ?? 'NA',
        metaKeywords: map['meta_keywords'] ?? 'NA',
        createdAt: map['created_at'] ?? 'NA',
        updatedAt: map['updated_at'] ?? 'NA',
        status: map['status'] ?? 'NA',
        duration: map['duration'] ?? '1',
        durationInSeconds: map['duration_in_seconds'] ?? '60');
  }

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'meta_title': metaTitle,
      'meta_description': metaDescription,
      'meta_keywords': metaKeywords,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'status': status,
      'duration': duration,
      'duration_in_seconds': durationInSeconds
    };
  }
}
