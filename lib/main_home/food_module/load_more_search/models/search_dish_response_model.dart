import 'package:willcartfood/main_home/food_module/load_more_search/models/search_dish_list_data_model.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/models/search_dish_page_nation.dart';

class DishSearchResponseModel {
  final List<DishesListDataModel> results;
  PaginationSearchDishModel paginationSearchDishModel;

  DishSearchResponseModel({
    required this.results,
    required this.paginationSearchDishModel,
  });

  factory DishSearchResponseModel.emptyModel() => DishSearchResponseModel(
      results: [],
      paginationSearchDishModel: PaginationSearchDishModel.initial());
  factory DishSearchResponseModel.fromJson(Map<String, dynamic> json) =>
      DishSearchResponseModel(
        results: List<DishesListDataModel>.from(
            json["results"].map((x) => DishesListDataModel.fromJson(x))),
        paginationSearchDishModel: PaginationSearchDishModel.fromMap(json),
      );

  //Use for pagination
  DishSearchResponseModel paginationCopyWith(
      {required DishSearchResponseModel newData}) {
    results.addAll(newData.results);
    paginationSearchDishModel = newData.paginationSearchDishModel;
    return DishSearchResponseModel(
        results: results, paginationSearchDishModel: paginationSearchDishModel);
  }
}
