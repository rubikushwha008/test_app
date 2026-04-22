import 'package:willcartfood/main_home/food_module/food_home/models/page_nation_model.dart';
import 'package:willcartfood/main_home/offers_for_you/models/offers_banners_model.dart';

class OfferBannersDataNewResponseModel {
  final List<OfferBannersDataNewDataModel> results;
  PaginationTestModel paginationTestModel;

  OfferBannersDataNewResponseModel({
    required this.results,
    required this.paginationTestModel,
  });

  factory OfferBannersDataNewResponseModel.emptyModel() =>
      OfferBannersDataNewResponseModel(
          results: [], paginationTestModel: PaginationTestModel.initial());
  factory OfferBannersDataNewResponseModel.fromJson(
          Map<String, dynamic> json) =>
      OfferBannersDataNewResponseModel(
        results: List<OfferBannersDataNewDataModel>.from(json["results"]
            .map((x) => OfferBannersDataNewDataModel.fromJson(x))),
        paginationTestModel: PaginationTestModel.fromMap(json),
      );

  //Use for pagination
  OfferBannersDataNewResponseModel paginationCopyWith(
      {required OfferBannersDataNewResponseModel newData}) {
    results.addAll(newData.results);
    paginationTestModel = newData.paginationTestModel;
    return OfferBannersDataNewResponseModel(
        results: results, paginationTestModel: paginationTestModel);
  }
}
