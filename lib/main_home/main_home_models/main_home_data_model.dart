class MainHomeResponseModel {
  final DataModel data;

  MainHomeResponseModel({required this.data});

  factory MainHomeResponseModel.fromJson(Map<String, dynamic> json) {
    return MainHomeResponseModel(
      data: DataModel.fromJson(json['data'] ?? {}),
    );
  }
}

class DataModel {
  final List<BannerModel> banners;
  final List<CategoryModel> categories;

  DataModel({required this.banners, required this.categories});

  factory DataModel.fromJson(Map<String, dynamic> json) {
    return DataModel(
      banners: (json['banners'] as List<dynamic>? ?? [])
          .map((e) => BannerModel.fromJson(e))
          .toList(),
      categories: (json['categories'] as List<dynamic>? ?? [])
          .map((e) => CategoryModel.fromJson(e))
          .toList(),
    );
  }
}

class BannerModel {
  final String id;
  final String image;
  final String citiesId;
  final String restaurantsId;
  final RestaurantDetailsModel restaurantDetails;

  BannerModel({
    required this.id,
    required this.image,
    required this.citiesId,
    required this.restaurantsId,
    required this.restaurantDetails,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      id: json['id'] ?? '',
      image: json['image'] ?? '',
      citiesId: json['cities_id'] ?? '',
      restaurantsId: json['restaurants_id'] ?? '',
      restaurantDetails:
          RestaurantDetailsModel.fromJson(json['restaurant_details'] ?? {}),
    );
  }
}

class RestaurantDetailsModel {
  final String id;
  final String refCode;
  final String seoUrl;
  final String restaurantName;

  RestaurantDetailsModel({
    required this.id,
    required this.refCode,
    required this.seoUrl,
    required this.restaurantName,
  });

  factory RestaurantDetailsModel.fromJson(Map<String, dynamic> json) {
    return RestaurantDetailsModel(
      id: json['id'] ?? '',
      refCode: json['ref_code'] ?? '',
      seoUrl: json['seo_url'] ?? '',
      restaurantName: json['restaurant_name'] ?? '',
    );
  }
}

class CategoryModel {
  final String id;
  final String title;
  final String description;
  final String image;

  CategoryModel({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
    );
  }
}
