class RideBookHomeResponseModel {
  final RideDataModel data;

  RideBookHomeResponseModel({required this.data});

  factory RideBookHomeResponseModel.fromJson(Map<String, dynamic> json) {
    return RideBookHomeResponseModel(
      data: RideDataModel.fromJson(json['data'] ?? {}),
    );
  }
}

class RideDataModel {
  final List<RideBannerModel> banners;
  final List<RideCategoryModel> categories;

  RideDataModel({required this.banners, required this.categories});

  factory RideDataModel.fromJson(Map<String, dynamic> json) {
    return RideDataModel(
      banners: (json['banners'] as List<dynamic>? ?? [])
          .map((e) => RideBannerModel.fromJson(e))
          .toList(),
      categories: (json['categories'] as List<dynamic>? ?? [])
          .map((e) => RideCategoryModel.fromJson(e))
          .toList(),
    );
  }
}

class RideBannerModel {
  final String id;
  final String image;

  RideBannerModel({
    required this.id,
    required this.image,
  });

  factory RideBannerModel.fromJson(Map<String, dynamic> json) {
    return RideBannerModel(
      id: json['id'] ?? '',
      image: json['image'] ?? '',
    );
  }
}

class RideCategoryModel {
  final String id;
  final String title;
  final String description;
  final String image;
  final String note;
  final String status;

  RideCategoryModel(
      {required this.id,
      required this.title,
      required this.description,
      required this.image,
      required this.note,
      required this.status});

  factory RideCategoryModel.fromJson(Map<String, dynamic> json) {
    return RideCategoryModel(
        id: json['id'] ?? '',
        title: json['title'] ?? '',
        description: json['description'] ?? '',
        image: json['image'] ?? '',
        note: json['note'] ?? '',
        status: json['status'] ?? "inactive");
  }
}
