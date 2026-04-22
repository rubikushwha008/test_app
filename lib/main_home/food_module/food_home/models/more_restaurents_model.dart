import 'package:willcartfood/main_home/food_module/food_home/models/page_nation_model.dart';
import 'package:willcartfood/main_home/food_module/food_home/models/restuarent_data_model.dart';

class MoreRestaurentResponseModel {
  final List<RestaurentHomeMainDataModel> results;
  PaginationTestModel paginationTestModel;

  MoreRestaurentResponseModel({
    required this.results,
    required this.paginationTestModel,
  });

  factory MoreRestaurentResponseModel.emptyModel() =>
      MoreRestaurentResponseModel(
          results: [], paginationTestModel: PaginationTestModel.initial());
  factory MoreRestaurentResponseModel.fromJson(Map<String, dynamic> json) =>
      MoreRestaurentResponseModel(
        results:json["results"]==null?[]: List<RestaurentHomeMainDataModel>.from(json["results"]
            .map((x) => RestaurentHomeMainDataModel.fromJson(x))),
        paginationTestModel: PaginationTestModel.fromMap(json),
      );

  //Use for pagination
  MoreRestaurentResponseModel paginationCopyWith(
      {required MoreRestaurentResponseModel newData}) {
    results.addAll(newData.results);
    paginationTestModel = newData.paginationTestModel;
    return MoreRestaurentResponseModel(
        results: results, paginationTestModel: paginationTestModel);
  }
}
