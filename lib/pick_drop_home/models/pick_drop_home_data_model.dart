class PickAndDropHomeResponseModel {
  final PickDropDataModel data;

  PickAndDropHomeResponseModel({required this.data});

  factory PickAndDropHomeResponseModel.fromJson(Map<String, dynamic> json) {
    return PickAndDropHomeResponseModel(
      data: PickDropDataModel.fromJson(json['data'] ?? {}),
    );
  }
}

class PickDropDataModel {
  final List<PickBannerModel> banners;
  final List<PickCategoryModel> categories;

  PickDropDataModel({required this.banners, required this.categories});

  factory PickDropDataModel.fromJson(Map<String, dynamic> json) {
    return PickDropDataModel(
      banners: (json['banners'] as List<dynamic>? ?? [])
          .map((e) => PickBannerModel.fromJson(e))
          .toList(),
      categories: (json['categories'] as List<dynamic>? ?? [])
          .map((e) => PickCategoryModel.fromJson(e))
          .toList(),
    );
  }
}

class PickBannerModel {
  final String id;
  final String image;

  PickBannerModel({
    required this.id,
    required this.image,
  });

  factory PickBannerModel.fromJson(Map<String, dynamic> json) {
    return PickBannerModel(
      id: json['id'] ?? '',
      image: json['image'] ?? '',
    );
  }
}

class PickCategoryModel {
  final String id;
  final String title;
  final String description;
  final String image;
  final String note;

  PickCategoryModel({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.note,
  });

  factory PickCategoryModel.fromJson(Map<String, dynamic> json) {
    return PickCategoryModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      note: json['note'] ?? '',
    );
  }
}
