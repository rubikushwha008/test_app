import 'package:equatable/equatable.dart';
import 'package:willcartfood/main_home/food_module/Load_more_restaurants/models/resto_response_model.dart';

class TestRestoListState extends Equatable {
  final bool dataLoading;
  final String? error;
  final RestResponseModel? restResponseModel;
  const TestRestoListState({
    this.dataLoading = false,
    this.error,
    this.restResponseModel,
  });

  bool get businessListNotAvailable =>
      restResponseModel == null || restResponseModel!.results.isEmpty;

  @override
  List<Object?> get props => [dataLoading, error, restResponseModel];

  TestRestoListState copyWith({
    bool? dataLoading,
    String? error,
    RestResponseModel? restResponseModel,
  }) {
    return TestRestoListState(
      dataLoading: dataLoading ?? false,
      error: error,
      restResponseModel: restResponseModel ?? this.restResponseModel,
    );
  }
}
