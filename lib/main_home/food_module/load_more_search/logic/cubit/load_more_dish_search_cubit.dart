import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/models/search_dish_response_model.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/repository/load_more_search_repository.dart';

part 'load_more_dish_search_state.dart';

class LoadMoreDishSearchCubit extends Cubit<LoadMoreDishSearchState> {
  final LoadMoreSearchRespository loadMoreSearchRespository;
  LoadMoreDishSearchCubit(this.loadMoreSearchRespository)
      : super(LoadMoreDishSearchState());

  Future<void> fetchSearchDishes({
    bool loadMoreData = false,
    required String searchKey,
  }) async {
    try {
      // Loading indicator when data is being fetched
      emit(state.copyWith(dataLoading: !loadMoreData));
      print(loadMoreData);
      print(state.dishSearchResponseModel);
      if (loadMoreData && state.dishSearchResponseModel != null) {
        // Run the fetch connection API if it's not the last page.
        print(searchKey);
        if (!state
            .dishSearchResponseModel!.paginationSearchDishModel.isLastPage) {
          // Increase the current page counter
          state.dishSearchResponseModel!.paginationSearchDishModel
              .currentPage += 1;
          final moreData =
              await loadMoreSearchRespository.loadMorefoodDishesSearchApi(
            page: state
                .dishSearchResponseModel!.paginationSearchDishModel.currentPage,
            searchKey,
          );
          // Update the state with the new data.
          emit(
            state.copyWith(
              // Check if the items are already in the list to avoid duplicates.
              dishSearchResponseModel: state.dishSearchResponseModel!
                  .paginationCopyWith(newData: moreData),
            ),
          );
          return;
        }
      } else {
        // Refreshing or loading initial data
        print(searchKey);
        final dishesList = await loadMoreSearchRespository
            .loadMorefoodDishesSearchApi(searchKey);
        // Update the state with the new data.
        emit(state.copyWith(dishSearchResponseModel: dishesList));
      }

      return;
    } catch (e) {
      // Error handling
      if (isClosed) {
        return;
      }
      if (state.searchDishListNotAvailable) {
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
