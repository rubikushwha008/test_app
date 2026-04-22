import 'package:willcartfood/main_home/food_module/food_home/models/page_nation_model.dart';
import 'package:willcartfood/main_home/food_module/food_home/models/restuarent_data_model.dart';

class DealsRestaurentHomeResponseModel {
  String errCode;
  String title;
  String image;
  String message;
  final List<RestaurentHomeMainDataModel> results;
  PaginationTestModel paginationTestModel;

  DealsRestaurentHomeResponseModel({
    required this.errCode,
    required this.title,
    required this.message,
    required this.image,
    required this.results,
    required this.paginationTestModel,
  });

  factory DealsRestaurentHomeResponseModel.emptyModel() =>
      DealsRestaurentHomeResponseModel(
        errCode:'',
        title:'',
        message:'',
        image:'',
          results: [], paginationTestModel: PaginationTestModel.initial());
  factory DealsRestaurentHomeResponseModel.fromJson(
          Map<String, dynamic> json) =>
      DealsRestaurentHomeResponseModel(
        title:json['title']??"",
        errCode:json['err_code']??"",
        message:json['message']??"",
        image:json['image']??"",
        results:json["results"]==null?[]: List<RestaurentHomeMainDataModel>.from(json["results"]
            .map((x) => RestaurentHomeMainDataModel.fromJson(x))),
        paginationTestModel: PaginationTestModel.fromMap(json),
      );

  //Use for pagination
  DealsRestaurentHomeResponseModel paginationCopyWith(
      {required DealsRestaurentHomeResponseModel newData}) {
    results.addAll(newData.results);
    paginationTestModel = newData.paginationTestModel;
    return DealsRestaurentHomeResponseModel(
      image:image,
      errCode: errCode,
      title: title,
      message:message,
        results: results, paginationTestModel: paginationTestModel);
  }
}
