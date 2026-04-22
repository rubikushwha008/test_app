part of 'offers_for_you_cubit.dart';

 class OffersForYouState extends Equatable {
   final bool dataLoading;
  final String? error;
  final OfferBannersDataNewResponseModel? offerBannersDataNewResponseModel;
  const OffersForYouState({
    this.dataLoading = false,
    this.error,
     this.offerBannersDataNewResponseModel,
  });

  bool get moreOffersListNotAvailable =>
      offerBannersDataNewResponseModel == null ||
      offerBannersDataNewResponseModel!.results.isEmpty;

   @override
  List<Object?> get props => [dataLoading, error, offerBannersDataNewResponseModel];

  OffersForYouState copyWith({
    bool? dataLoading,
    String? error,
    OfferBannersDataNewResponseModel? offerBannersDataNewResponseModel,
  }) {
    return OffersForYouState(
      dataLoading: dataLoading ?? false,
      error: error,
      offerBannersDataNewResponseModel:
          offerBannersDataNewResponseModel ?? this.offerBannersDataNewResponseModel,
    );
  }
}


