import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/models/search_resto_response_model.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/repository/load_more_search_repository.dart';

part 'load_more_search_state.dart';

class LoadMoreSearchCubit extends Cubit<LoadMoreSearchState> {
  final LoadMoreSearchRespository loadMoreSearchRespository;
  LoadMoreSearchCubit(this.loadMoreSearchRespository)
      : super(LoadMoreSearchState());

  Future<void> fetchSearchResto({
    bool loadMoreData = false,
    required String searchKey,
  }) async {
    try {
      // Loading indicator when data is being fetched
      emit(state.copyWith(dataLoading: !loadMoreData));
      if (loadMoreData && state.restoSearchResponseModel != null) {
        // Run the fetch connection API if it's not the last page.
        if (!state
            .restoSearchResponseModel!.paginationSearchRestoModel.isLastPage) {
          // Increase the current page counter
          state.restoSearchResponseModel!.paginationSearchRestoModel
              .currentPage += 1;
          final moreData =
              await loadMoreSearchRespository.loadMoreSearchByRestaurants(
            page: state.restoSearchResponseModel!.paginationSearchRestoModel
                .currentPage,
            searchKey,
          );
          // Update the state with the new data.
          emit(
            state.copyWith(
              // Check if the items are already in the list to avoid duplicates.
              restoSearchResponseModel: state.restoSearchResponseModel!
                  .paginationCopyWith(newData: moreData),
            ),
          );
          return;
        }
      } else {
        // Refreshing or loading initial data
        final restoList = await loadMoreSearchRespository
            .loadMoreSearchByRestaurants(searchKey);
        // Update the state with the new data.
        emit(state.copyWith(restoSearchResponseModel: restoList));
      }

      return;
    } catch (e) {
      // Error handling
      if (isClosed) {
        return;
      }
      if (state.searchRestoListNotAvailable) {
        emit(state.copyWith(error: e.toString(), dataLoading: false));
        return;
      } else {
        print('Error: $e');
        emit(state.copyWith(dataLoading: false));
        return;
      }
    }
  }
}
