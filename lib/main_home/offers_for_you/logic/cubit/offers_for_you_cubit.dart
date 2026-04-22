import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/offers_for_you/models/load_more_offers_model.dart';
import 'package:willcartfood/main_home/offers_for_you/repository/offers_for_you_repository.dart';

part 'offers_for_you_state.dart';

class OffersForYouCubit extends Cubit<OffersForYouState> {
  final OffersForYouRepository offersForYouRepository;
  OffersForYouCubit(this.offersForYouRepository)
      : super(const OffersForYouState());

  Future<void> featchOffersBanner({
    bool loadMoreData = false,
  }) async {
    try {
      // Loading indicator when data is being fetched
      emit(state.copyWith(dataLoading: !loadMoreData));
      if (loadMoreData && state.offerBannersDataNewResponseModel != null) {
        // Run the fetch connection API if it's not the last page.
        if (!state
            .offerBannersDataNewResponseModel!.paginationTestModel.isLastPage) {
          // Increase the current page counter
          state.offerBannersDataNewResponseModel!.paginationTestModel
              .currentPage += 1;
          final moreData = await offersForYouRepository.featchOffersForYou(
            page: state.offerBannersDataNewResponseModel!.paginationTestModel
                .currentPage,
          );
          // Update the state with the new data.
          emit(
            state.copyWith(
              // Check if the items are already in the list to avoid duplicates.
              offerBannersDataNewResponseModel: state
                  .offerBannersDataNewResponseModel!
                  .paginationCopyWith(newData: moreData),
            ),
          );
          return;
        }
      } else {
        // Refreshing or loading initial data
        final restoList = await offersForYouRepository.featchOffersForYou();
        // Update the state with the new data.
        emit(state.copyWith(offerBannersDataNewResponseModel: restoList));
      }

      return;
    } catch (e) {
      // Error handling
      if (isClosed) {
        return;
      }
      if (state.moreOffersListNotAvailable) {
        emit(state.copyWith(error: e.toString(), dataLoading: false));
        return;
      } else {
        emit(state.copyWith(dataLoading: false));
        return;
      }
    }
  }
}
