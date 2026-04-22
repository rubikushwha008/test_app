part of 'filter_resto_load_more_cubit.dart';

class FilterRestoLoadMoreState extends Equatable {
  final bool dataLoading;
  final String? error;
  final FilterRestoResponseDataModel? filterRestoResponseDataModel;
  const FilterRestoLoadMoreState({
    this.dataLoading = false,
    this.error,
    this.filterRestoResponseDataModel,
  });

  bool get filterRestoListNotAvailable =>
      filterRestoResponseDataModel == null ||
      filterRestoResponseDataModel!.results.isEmpty;

  @override
  List<Object?> get props => [dataLoading, error, filterRestoResponseDataModel];

  FilterRestoLoadMoreState copyWith({
    bool? dataLoading,
    String? error,
    FilterRestoResponseDataModel? filterRestoResponseDataModel,
  }) {
    return FilterRestoLoadMoreState(
      dataLoading: dataLoading ?? false,
      error: error,
      filterRestoResponseDataModel:
          filterRestoResponseDataModel ?? this.filterRestoResponseDataModel,
    );
  }
}
