import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/restaurant_coupons_model.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/repository/food_categories_test_repository.dart';

part 'restaurant_coupons_state.dart';

class TestRestaurantCouponsCubit extends Cubit<TestRestaurantCouponsState> {
  final FoodCategoriesTestRepository foodCategoryTestRepository;
  TestRestaurantCouponsCubit(this.foodCategoryTestRepository)
      : super(TestRestaurantCouponsState());

  void fetchCouponsData(String args, String mobile) async {
    try {
      emit(state.copyWith(dataLoading: true));
      final data =
          await foodCategoryTestRepository.fetchCouponsData(args, mobile);
      emit(state.copyWith(couponsData: data));
    } catch (e) {
      emit(state.copyWith());
    }
  }

  void changePage(int pageIndex) {
    // Emit a new state with the updated page index
    emit(state.copyWith(
        couponsData: state.couponsData, currentIndex: pageIndex));
  }
}
