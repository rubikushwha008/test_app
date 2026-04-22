import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/restaurant_data_menu.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/repository/food_categories_test_repository.dart';

part 'test_restaurant_menu_state.dart';

class TestRestaurantMenuCubit extends Cubit<TestRestaurantMenuState> {
  final FoodCategoriesTestRepository foodCategoryTestRepository;
  TestRestaurantMenuCubit(this.foodCategoryTestRepository)
      : super(TestRestaurantMenuState());

  void fetchRestaurantMenuData(String args, String mobile) async {
    try {
      emit(state.copyWith(dataLoading: true));
      final data =
          await foodCategoryTestRepository.fetchRestaurantMenu(args, mobile);
      if (data.data.isNotEmpty) {
        // Set isExpanded to true for the first item, false for the rest
        // data.data[0].isExpanded = true;
        for (int i = 0; i < data.data.length; i++) {
          data.data[i].isExpanded = true;
        }
      }

      emit(state.copyWith(
        restaurantMenuData: data.copyWith(data: data.data),
      ));
      // emit(state.copyWith(
      //   restaurantMenuData: data,
      // ));
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  void changeStatus(title) {
    bool newVegStatus = state.vegStatus;
    bool newNonVegStatus = state.nonVegStatus;

    if (title == 'Veg') {
      newVegStatus = !state.vegStatus;
      if (newVegStatus) {
        newNonVegStatus = false;
      }
    } else if (title == 'Non Veg') {
      newNonVegStatus = !state.nonVegStatus;
      if (newNonVegStatus) {
        newVegStatus = false;
      }
    }
    for (var item in state.restaurantMenuData!.data) {
      item.isExpanded = true;
    }
    emit(state.copyWith(
        restaurantMenuData: state.restaurantMenuData,
        vegStatus: newVegStatus,
        nonVegStatus: newNonVegStatus,
        bestSellerStatus: state.bestSellerStatus));
  }

  void toggleExpansion(int index) {
    // Get the current list of data
    final currentData = state.restaurantMenuData!.data;

    // Update the isExpanded property of the item at the specified index
    final updatedData =
        List<Data>.from(currentData); // Make a copy of the list to modify
    updatedData[index] =
        updatedData[index].copyWith(isExpanded: !updatedData[index].isExpanded);

    // Emit the updated state with the modified data
    emit(state.copyWith(
        restaurantMenuData:
            state.restaurantMenuData!.copyWith(data: updatedData),
        vegStatus: state.vegStatus,
        nonVegStatus: state.nonVegStatus,
        bestSellerStatus: state.bestSellerStatus));
  }

  changeBestSellerStatus() {
    bool bestSellerStatus = !state.bestSellerStatus;
    for (var item in state.restaurantMenuData!.data) {
      item.isExpanded = true;
    }
    emit(state.copyWith(
        bestSellerStatus: bestSellerStatus,
        vegStatus: state.vegStatus,
        nonVegStatus: state.nonVegStatus,
        restaurantMenuData: state.restaurantMenuData));
  }
}
