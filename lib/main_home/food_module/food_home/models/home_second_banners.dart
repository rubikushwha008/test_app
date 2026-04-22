import 'package:willcartfood/main_home/food_module/food_home/models/restuarunt_details_in_banner_model.dart';

class FoodHomeBannersSecondListModel {
  List<HomeBannerSecondListModel> topBannersSecondList;
  FoodHomeBannersSecondListModel({
    required this.topBannersSecondList,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': topBannersSecondList.map((x) => x.toMap()).toList(),
    };
  }

  factory FoodHomeBannersSecondListModel.fromMap(Map<String, dynamic> map) {
    return FoodHomeBannersSecondListModel(
      topBannersSecondList: List<HomeBannerSecondListModel>.from(
        (map['data']).map<HomeBannerSecondListModel>((x) =>
            HomeBannerSecondListModel.fromMap(x as Map<String, dynamic>)),
      ),
    );
  }
}

class HomeBannerSecondListModel {
  final String id;
  final String image;
  final String? title;
  final String citiesId;
  final String restaurantsId;
  final RestaurentDetailsModel? restaurentDetailsModel;

  HomeBannerSecondListModel({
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

  factory HomeBannerSecondListModel.fromMap(Map<String, dynamic> map) {
    return HomeBannerSecondListModel(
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
