import 'package:willcartfood/main_home/food_module/Load_more_restaurants/models/resto_list_model.dart';
import 'package:willcartfood/utility/api_manager/pagination/models/pagination_model.dart';

class RestResponseModel {
  final List<RestoDataModel> results;
  PaginationModel paginationModel;

  RestResponseModel({
    required this.results,
    required this.paginationModel,
  });

  factory RestResponseModel.emptyModel() => RestResponseModel(
      results: [], paginationModel: PaginationModel.initial());
  factory RestResponseModel.fromJson(Map<String, dynamic> json) =>
      RestResponseModel(
        results: List<RestoDataModel>.from(
            json["results"].map((x) => RestoDataModel.fromJson(x))),
        paginationModel: PaginationModel.fromMap(json),
      );

  //Use for pagination
  RestResponseModel paginationCopyWith({required RestResponseModel newData}) {
    // Get existing IDs to check for duplicates
    final existingIds = results.map((resto) => resto.id).toSet();

    // Filter out duplicates from new data
    final uniqueNewResults = newData.results
        .where((newResto) => !existingIds.contains(newResto.id))
        .toList();

    // Create new combined list
    final updatedResults = [...results, ...uniqueNewResults];

    return RestResponseModel(
      results: updatedResults,
      paginationModel: newData.paginationModel,
    );
  }
}
