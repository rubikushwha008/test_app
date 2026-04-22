import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/food_home/models/home_categories_model.dart';
import 'package:willcartfood/main_home/food_module/food_home/repository/food_home_repository.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

part 'food_categories_state.dart';

class FoodCategoriesCubit extends Cubit<FoodCategoriesState> {
  final FoodHomeRepository foodHomeRepository;

  FoodCategoriesCubit(this.foodHomeRepository)
      : super(const FoodCategoriesState()) {
    fetchHomeCategories();
  }

  Future<void> fetchHomeCategories() async {
    try {
      // if (state.catTestRestResponseModel.categoryData.isEmpty) {
      //   emit(state.copyWith(dataLoading: true));
      // }
      emit(state.copyWith(dataLoading: true));
      final categoriesData = await foodHomeRepository.featchFoodHomeCategory();
      emit(state.copyWith(foodCategoriesResponseModel: categoriesData));
      return;
    } catch (e) {
      emit(state.copyWith());
      ThemeToast.errorToast(e.toString());
      return;
    }
  }
}
