import 'package:willcartfood/main_home/my_orders/screens/pick_drop/models/load_more_rides_data_model.dart';

import '../../../../food_module/food_home/models/page_nation_model.dart';

class LoadMoreRidesResponseModel {
  final List<MoreRidesDataModel> results;
  PaginationTestModel paginationTestModel;

  LoadMoreRidesResponseModel({
    required this.results,
    required this.paginationTestModel,
  });

  factory LoadMoreRidesResponseModel.emptyModel() => LoadMoreRidesResponseModel(
      results: [], paginationTestModel: PaginationTestModel.initial());
  factory LoadMoreRidesResponseModel.fromJson(Map<String, dynamic> json) =>
      LoadMoreRidesResponseModel(
        results: List<MoreRidesDataModel>.from(
            json["results"].map((x) => MoreRidesDataModel.fromJson(x))),
        paginationTestModel: PaginationTestModel.fromMap(json),
      );

  //Use for pagination
  LoadMoreRidesResponseModel paginationCopyWith(
      {required LoadMoreRidesResponseModel newData}) {
    results.addAll(newData.results);
    paginationTestModel = newData.paginationTestModel;
    return LoadMoreRidesResponseModel(
        results: results, paginationTestModel: paginationTestModel);
  }
}
