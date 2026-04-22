part of 'my_all_orders_cubit.dart';

class MyAllOrdersState extends Equatable {
  final bool dataLoading;
  final String? error;
  final AllOrdersResponseModel? allOrdersResponseModel;
  const MyAllOrdersState({
    this.dataLoading = false,
    this.error,
    this.allOrdersResponseModel,
  });
  bool get allOrdersListNotAvailable =>
      allOrdersResponseModel == null || allOrdersResponseModel!.results.isEmpty;

  @override
  List<Object?> get props => [allOrdersResponseModel, error, dataLoading];

  MyAllOrdersState copyWith({
    bool? dataLoading,
    String? error,
    AllOrdersResponseModel? allOrdersResponseModel,
  }) {
    return MyAllOrdersState(
      dataLoading: dataLoading ?? false,
      error: error,
      allOrdersResponseModel:
          allOrdersResponseModel ?? this.allOrdersResponseModel,
    );
  }
}
