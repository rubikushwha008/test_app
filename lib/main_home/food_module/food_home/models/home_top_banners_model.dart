import 'package:willcartfood/main_home/food_module/food_home/models/restuarunt_details_in_banner_model.dart';

class FoodHomeBannersTopListModel {
  List<HomeBannerListModel> topBannersList;
  String userappHomeScreen;
  FoodHomeBannersTopListModel(
      {required this.topBannersList, required this.userappHomeScreen});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': topBannersList.map((x) => x.toMap()).toList(),
      'userapp_home_screen': userappHomeScreen
    };
  }

  factory FoodHomeBannersTopListModel.fromMap(Map<String, dynamic> map) {
    return FoodHomeBannersTopListModel(
        topBannersList: (map['data'] is List && map['data'].isNotEmpty)
            ? List<HomeBannerListModel>.from(
                map['data'].map<HomeBannerListModel>((x) =>
                    HomeBannerListModel.fromMap(x as Map<String, dynamic>)),
              )
            : [],
        userappHomeScreen: map['userapp_home_screen'] ?? "");
  }
}

class HomeBannerListModel {
  final String id;
  final String image;
  final String? title;
  final String citiesId;
  final String restaurantsId;
  final RestaurentDetailsModel? restaurentDetailsModel;

  HomeBannerListModel({
    required this.id,
    required this.title,
    required this.image,
    required this.citiesId,
    required this.restaurantsId,
    required this.restaurentDetailsModel,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'image': image,
      'title': title,
      'cities_id': citiesId,
      'restaurants_id': restaurantsId,
      'navigation_details': restaurentDetailsModel?.toMap(),
    };
  }

  factory HomeBannerListModel.fromMap(Map<String, dynamic> map) {
    return HomeBannerListModel(
      id: (map['id'] ?? '') as String,
      image: (map['image'] ?? '') as String,
      title: map['title'] != null ? map['title'] as String : null,
      citiesId: (map['cities_id'] ?? '') as String,
      restaurantsId: (map['restaurants_id'] ?? '') as String,
      restaurentDetailsModel: map['restaurant_details'] != null
          ? RestaurentDetailsModel.fromMap(map['restaurant_details'])
          : null,
    );
  }
}
