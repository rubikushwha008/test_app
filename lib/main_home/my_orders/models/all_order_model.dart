import 'package:willcartfood/main_home/my_orders/models/order_list_model.dart';
import 'package:willcartfood/main_home/my_orders/models/pagination_orders.dart';

class AllOrdersResponseModel {
  final List<OrdersListDataModel> results;
  PaginationModelOrders paginationModelOrders;

  AllOrdersResponseModel({
    required this.results,
    required this.paginationModelOrders,
  });

  factory AllOrdersResponseModel.emptyModel() => AllOrdersResponseModel(
      results: [], paginationModelOrders: PaginationModelOrders.initial());
  factory AllOrdersResponseModel.fromJson(Map<String, dynamic> json) =>
      AllOrdersResponseModel(
        results: List<OrdersListDataModel>.from(
            json["results"].map((x) => OrdersListDataModel.fromJson(x))),
        paginationModelOrders: PaginationModelOrders.fromMap(json),
      );

  //Use for pagination
  AllOrdersResponseModel paginationCopyWith(
      {required AllOrdersResponseModel newData}) {
    results.addAll(newData.results);
    paginationModelOrders = newData.paginationModelOrders;
    return AllOrdersResponseModel(
        results: results, paginationModelOrders: paginationModelOrders);
  }
}
