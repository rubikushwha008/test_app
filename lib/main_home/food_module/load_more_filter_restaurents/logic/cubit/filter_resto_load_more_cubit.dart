import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:willcartfood/main_home/food_module/load_more_filter_restaurents/models/filter_resto_response_data_model.dart';
import 'package:willcartfood/main_home/food_module/load_more_filter_restaurents/repository/filter_resto_load_more_repository.dart';

part 'filter_resto_load_more_state.dart';

class FilterRestoLoadMoreCubit extends Cubit<FilterRestoLoadMoreState> {
  final FilterRestoLoadMoreRespository filterRestoLoadMoreRespository;
  FilterRestoLoadMoreCubit(this.filterRestoLoadMoreRespository)
      : super(FilterRestoLoadMoreState());

  Future<void> fetchFilterResto(
      {bool loadMoreData = false,
      String? searchKey,
      String? deliveryType,
      String? cuisines,
      String? sort,
      String? foodType}) async {
    try {
      // Loading indicator when data is being fetched
      emit(state.copyWith(dataLoading: !loadMoreData));
      if (loadMoreData && state.filterRestoResponseDataModel != null) {
        // Run the fetch connection API if it's not the last page.
        if (!state.filterRestoResponseDataModel!.filerRestoPaginationModel
            .isLastPage) {
          // Increase the current page counter
          state.filterRestoResponseDataModel!.filerRestoPaginationModel
              .currentPage += 1;
          final moreData = await filterRestoLoadMoreRespository
              .filterLoadMoreNearRestaurants(
                  searchKey ?? '',
                  deliveryType ?? '',
                  cuisines ?? '',
                  foodType ?? '',
                  sort ?? '',
                  page: state.filterRestoResponseDataModel!
                      .filerRestoPaginationModel.currentPage);
          // Update the state with the new data.
          emit(
            state.copyWith(
              // Check if the items are already in the list to avoid duplicates.
              filterRestoResponseDataModel: state.filterRestoResponseDataModel!
                  .paginationCopyWith(newData: moreData),
            ),
          );
          return;
        }
      } else {
        // Refreshing or loading initial data
        final restoList =
            await filterRestoLoadMoreRespository.filterLoadMoreNearRestaurants(
                searchKey ?? '',
                deliveryType ?? '',
                cuisines ?? '',
                foodType ?? '',
                sort ?? '');
        // Update the state with the new data.
        emit(state.copyWith(filterRestoResponseDataModel: restoList));
      }
      return;
    } catch (e) {
      // Error handling
      if (isClosed) {
        return;
      }
      if (state.filterRestoListNotAvailable) {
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
