part of 'load_more_restaurents_cubit.dart';

class LoadMoreRestaurentsState extends Equatable {
  final String? errorRestaurents;
  final bool dataLoading;

  final MoreRestaurentResponseModel? moreRestaurentResponseModel;
  const LoadMoreRestaurentsState({
    this.errorRestaurents,
    this.dataLoading = false,
    this.moreRestaurentResponseModel,
  });

  bool get moreRestaurentListNotAvailable =>
      moreRestaurentResponseModel == null ||
      moreRestaurentResponseModel!.results.isEmpty;

  @override
  List<Object?> get props => [
        errorRestaurents,
        dataLoading,
        moreRestaurentResponseModel,
      ];

  LoadMoreRestaurentsState copyWith({
    String? errorRestaurents,
    bool? dataLoading,
    MoreRestaurentResponseModel? moreRestaurentResponseModel,
  }) {
    return LoadMoreRestaurentsState(
      errorRestaurents: errorRestaurents,
      dataLoading: dataLoading ?? false,
      moreRestaurentResponseModel:
          moreRestaurentResponseModel ?? this.moreRestaurentResponseModel,
    );
  }
}
