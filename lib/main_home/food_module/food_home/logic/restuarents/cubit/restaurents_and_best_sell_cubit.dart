import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/food_home/models/best_selling_resto_model.dart';
import 'package:willcartfood/main_home/food_module/food_home/models/deals_model.dart';
import 'package:willcartfood/main_home/food_module/food_home/models/more_restaurents_model.dart';
import 'package:willcartfood/main_home/food_module/food_home/repository/food_home_repository.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

part 'restaurents_and_best_sell_state.dart';

class RestaurentsAndBestSellCubit extends Cubit<RestaurentsAndBestSellState> {
  final FoodHomeRepository foodHomeRepository;
  RestaurentsAndBestSellCubit(this.foodHomeRepository)
      : super(const RestaurentsAndBestSellState());

  Future<void> fetchDealsResto() async {
    try {
      emit(state.copyWith(dataLoadingDeals: true));
      final dealsRestaurents = await foodHomeRepository.featchHomeDeals();
      featchBestSellingResto();
      emit(state.copyWith(dealsRestaurentHomeResponseModel: dealsRestaurents));
      return;
    } catch (e) {
      featchBestSellingResto();
      emit(state.copyWith());
      ThemeToast.errorToast(e.toString());
      return;
    }
  }

  Future<void> featchBestSellingResto() async {
    try {
      emit(state.copyWith(dataLoadingBestSell: true));
      final bestSellingRestaurents =
          await foodHomeRepository.featchHomeBestSelling();

      emit(state.copyWith(
          bestSellingRestaurentTestResponseModel: bestSellingRestaurents));
      return;
    } catch (e) {
      emit(state.copyWith());
      ThemeToast.errorToast(e.toString());
      return;
    }
  }
}
