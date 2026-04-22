import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/Load_more_restaurants/logic/test_resto_state.dart';
import 'package:willcartfood/main_home/food_module/Load_more_restaurants/repository/test_resto_repo.dart';

class BusinessListCubit extends Cubit<TestRestoListState> {
  final TestRestoRespository testRestoRespository;

  BusinessListCubit(this.testRestoRespository)
      : super(const TestRestoListState());

  Future<void> fetchResto({
    bool loadMoreData = false,
    required String businessDealCategoryId,
  }) async {
    try {
      emit(state.copyWith(dataLoading: !loadMoreData));

      if (loadMoreData && state.restResponseModel != null) {
        if (!state.restResponseModel!.paginationModel.isLastPage) {
          final nextPage =
              state.restResponseModel!.paginationModel.currentPage + 1;
          final moreData = await testRestoRespository.loadMoreNearByRestaurants(
            page: nextPage,
          );

          // This will now properly handle duplicates
          emit(
            state.copyWith(
              restResponseModel: state.restResponseModel!
                  .paginationCopyWith(newData: moreData),
              dataLoading: false,
            ),
          );
          return;
        }
      } else {
        final restoList =
            await testRestoRespository.loadMoreNearByRestaurants();
        emit(state.copyWith(
          restResponseModel: restoList,
          dataLoading: false,
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        error: e.toString(),
        dataLoading: false,
      ));
    }
  }
}
