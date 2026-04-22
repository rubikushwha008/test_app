import 'package:willcartfood/main_home/food_module/load_more_search/models/page_nation_search_resto_model.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/models/search_resto_list_model.dart';

class RestoSearchResponseModel {
  final List<SearchRestoListDataModel> results;
  PaginationSearchRestoModel paginationSearchRestoModel;

  RestoSearchResponseModel({
    required this.results,
    required this.paginationSearchRestoModel,
  });

  factory RestoSearchResponseModel.emptyModel() => RestoSearchResponseModel(
      results: [],
      paginationSearchRestoModel: PaginationSearchRestoModel.initial());
  factory RestoSearchResponseModel.fromJson(Map<String, dynamic> json) =>
      RestoSearchResponseModel(
        results: List<SearchRestoListDataModel>.from(
            json["results"].map((x) => SearchRestoListDataModel.fromJson(x))),
        paginationSearchRestoModel: PaginationSearchRestoModel.fromMap(json),
      );

  //Use for pagination
  RestoSearchResponseModel paginationCopyWith(
      {required RestoSearchResponseModel newData}) {
    results.addAll(newData.results);
    paginationSearchRestoModel = newData.paginationSearchRestoModel;
    return RestoSearchResponseModel(
        results: results,
        paginationSearchRestoModel: paginationSearchRestoModel);
  }
}
