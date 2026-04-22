import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/model/restaurant_model.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/repository/food_categories_test_repository.dart';

part 'restaurant_data_test_state.dart';

class RestaurantDataTestCubit extends Cubit<RestaurantDataTestState> {
  final FoodCategoriesTestRepository foodCategoryTestRepository;
  RestaurantDataTestCubit(this.foodCategoryTestRepository)
      : super(const RestaurantDataTestState());

  void fetchRestaurantData(String args, String mobile) async {
    try {
      emit(state.copyWith(dataLoading: true));
      final data =
          await foodCategoryTestRepository.fetchRestaurantAddress(args, mobile);
      emit(state.copyWith(restaurantAddressData: data));
    } catch (e) {
      emit(state.copyWith());
    }
  }
}
