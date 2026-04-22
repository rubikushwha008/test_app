class FoodCategoriesResponseModel {
  final List<CategoryData> categoryData;

  FoodCategoriesResponseModel({
    required this.categoryData,
  });

  factory FoodCategoriesResponseModel.fromJson(Map<String, dynamic> json) {
    return FoodCategoriesResponseModel(
      categoryData: List<CategoryData>.from(
          json['data'].map((x) => CategoryData.fromJson(x))),
    );
  }
}

class CategoryData {
  final String id;
  final String name;
  final String image;

  CategoryData({
    required this.id,
    required this.name,
    required this.image,
  });

  factory CategoryData.fromJson(Map<String, dynamic> json) {
    return CategoryData(
      id: json['id'],
      name: json['name'],
      image: json['image'],
    );
  }
}
