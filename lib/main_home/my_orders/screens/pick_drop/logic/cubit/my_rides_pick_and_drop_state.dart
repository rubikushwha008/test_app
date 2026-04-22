part of 'my_rides_pick_and_drop_cubit.dart';

class MyRidesPickAndDropState extends Equatable {
  final bool dataLoading;
  final String? error;
  final bool detailsLoading;

  final String? errorDetails;

  final LoadMoreRidesResponseModel? loadMoreRidesResponseModel;

  final RideDetailsResponseModel? rideDetailsResponseModel;

  const MyRidesPickAndDropState({
    this.dataLoading = false,
    this.detailsLoading = false,
    this.error,
    this.errorDetails,
    this.loadMoreRidesResponseModel,
    this.rideDetailsResponseModel,
  });

  bool get loadMoreRidesListNotAvailable =>
      loadMoreRidesResponseModel == null ||
      loadMoreRidesResponseModel!.results.isEmpty;

  @override
  List<Object?> get props => [
        dataLoading,
        detailsLoading,
        error,
        errorDetails,
        loadMoreRidesResponseModel,
        rideDetailsResponseModel
      ];

  MyRidesPickAndDropState copyWith({
    bool? dataLoading,
    bool? detailsLoading,
    String? error,
    String? errorDetails,
    PickAndDropMyResponseModel? pickAndDropMyResponseModel,
    LoadMoreRidesResponseModel? loadMoreRidesResponseModel,
    RideDetailsResponseModel? rideDetailsResponseModel,
  }) {
    return MyRidesPickAndDropState(
      dataLoading: dataLoading ?? false,
      detailsLoading: detailsLoading ?? false,
      error: error,
      errorDetails: errorDetails,
      loadMoreRidesResponseModel:
          loadMoreRidesResponseModel ?? this.loadMoreRidesResponseModel,
      rideDetailsResponseModel:
          rideDetailsResponseModel ?? this.rideDetailsResponseModel,
    );
  }
}
