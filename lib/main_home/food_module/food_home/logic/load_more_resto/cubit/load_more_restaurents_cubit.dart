import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/food_home/models/more_restaurents_model.dart';
import 'package:willcartfood/main_home/food_module/food_home/repository/food_home_repository.dart';

part 'load_more_restaurents_state.dart';

class LoadMoreRestaurentsCubit extends Cubit<LoadMoreRestaurentsState> {
  final FoodHomeRepository foodHomeRepository;

  LoadMoreRestaurentsCubit(this.foodHomeRepository)
      : super(const LoadMoreRestaurentsState());

  Future<void> fetchMoreRestaurents({
    bool loadMoreData = false,
    int? pageToLoad,
  }) async {
    try {
      emit(state.copyWith(
          dataLoading:
              !loadMoreData || state.moreRestaurentResponseModel == null));

      int page = pageToLoad ?? 1;

      if (loadMoreData && state.moreRestaurentResponseModel != null) {
        if (!state
            .moreRestaurentResponseModel!.paginationTestModel.isLastPage) {
          final moreData =
              await foodHomeRepository.featchMoreHomeRestaurents(page: page);

          emit(state.copyWith(
            moreRestaurentResponseModel: state.moreRestaurentResponseModel!
                .paginationCopyWith(newData: moreData),
          ));
          return;
        }
      } else {
        final restoList =
            await foodHomeRepository.featchMoreHomeRestaurents(page: page);
        emit(state.copyWith(moreRestaurentResponseModel: restoList));
      }
    } catch (e) {
      if (isClosed) return;

      if (state.moreRestaurentListNotAvailable) {
        emit(
            state.copyWith(errorRestaurents: e.toString(), dataLoading: false));
      } else {
        emit(state.copyWith(dataLoading: false));
      }
    }
  }
}
