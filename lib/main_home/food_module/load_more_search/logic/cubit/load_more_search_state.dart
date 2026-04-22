part of 'load_more_search_cubit.dart';

class LoadMoreSearchState extends Equatable {
  final bool dataLoading;
  final String? error;
  final RestoSearchResponseModel? restoSearchResponseModel;

  const LoadMoreSearchState({
    this.dataLoading = false,
    this.error,
    this.restoSearchResponseModel,
  });

  bool get searchRestoListNotAvailable =>
      restoSearchResponseModel == null ||
      restoSearchResponseModel!.results.isEmpty;

  @override
  List<Object?> get props => [restoSearchResponseModel, error, dataLoading];

  LoadMoreSearchState copyWith({
    bool? dataLoading,
    String? error,
    RestoSearchResponseModel? restoSearchResponseModel,
  }) {
    return LoadMoreSearchState(
      dataLoading: dataLoading ?? false,
      error: error,
      restoSearchResponseModel:
          restoSearchResponseModel ?? this.restoSearchResponseModel,
    );
  }
}
