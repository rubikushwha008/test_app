import 'package:willcartfood/main_home/food_module/food_home/models/restuarent_data_model.dart';

class BestSellingRestaurentTestResponseModel {
  final List<RestaurentHomeMainDataModel> results;

  BestSellingRestaurentTestResponseModel({
    required this.results,
  });

  factory BestSellingRestaurentTestResponseModel.emptyModel() =>
      BestSellingRestaurentTestResponseModel(
        results: [],
      );
  factory BestSellingRestaurentTestResponseModel.fromJson(
          Map<String, dynamic> json) =>
      BestSellingRestaurentTestResponseModel(
        results:json["results"]==null?[]: List<RestaurentHomeMainDataModel>.from(json["results"]
            .map((x) => RestaurentHomeMainDataModel.fromJson(x))),
      );
}
