part of 'load_more_dish_search_cubit.dart';

class LoadMoreDishSearchState extends Equatable {
  final bool dataLoading;
  final String? error;
  final DishSearchResponseModel? dishSearchResponseModel;
  const LoadMoreDishSearchState({
    this.dataLoading = false,
    this.error,
    this.dishSearchResponseModel,
  });

  bool get searchDishListNotAvailable =>
      dishSearchResponseModel == null ||
      dishSearchResponseModel!.results.isEmpty;

  @override
  List<Object?> get props => [dishSearchResponseModel, error, dataLoading];

  LoadMoreDishSearchState copyWith({
    bool? dataLoading,
    String? error,
    DishSearchResponseModel? dishSearchResponseModel,
  }) {
    return LoadMoreDishSearchState(
      dataLoading: dataLoading ?? false,
      error: error,
      dishSearchResponseModel:
          dishSearchResponseModel ?? this.dishSearchResponseModel,
    );
  }
}
