import 'package:willcartfood/main_home/food_module/Load_more_restaurants/models/resto_list_model.dart';
import 'package:willcartfood/main_home/food_module/load_more_filter_restaurents/models/filter_resto_page_nation.dart';

class FilterRestoResponseDataModel {
  final List<RestoDataModel> results;
  FilerRestoPaginationModel filerRestoPaginationModel;

  FilterRestoResponseDataModel({
    required this.results,
    required this.filerRestoPaginationModel,
  });

  factory FilterRestoResponseDataModel.emptyModel() =>
      FilterRestoResponseDataModel(
          results: [],
          filerRestoPaginationModel: FilerRestoPaginationModel.initial());
  factory FilterRestoResponseDataModel.fromJson(Map<String, dynamic> json) =>
      FilterRestoResponseDataModel(
        results: List<RestoDataModel>.from(
            json["results"].map((x) => RestoDataModel.fromJson(x))),
        filerRestoPaginationModel: FilerRestoPaginationModel.fromMap(json),
      );

  //Use for pagination
  FilterRestoResponseDataModel paginationCopyWith(
      {required FilterRestoResponseDataModel newData}) {
    results.addAll(newData.results);
    filerRestoPaginationModel = newData.filerRestoPaginationModel;
    return FilterRestoResponseDataModel(
        results: results, filerRestoPaginationModel: filerRestoPaginationModel);
  }
}
