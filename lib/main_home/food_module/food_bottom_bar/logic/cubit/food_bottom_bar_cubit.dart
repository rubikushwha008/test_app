import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'food_bottom_bar_state.dart';

class FoodBottomBarCubit extends Cubit<FoodBottomBarState> {
  FoodBottomBarCubit() : super(const FoodBottomBarState(currentSelectedScreenIndex: 0));

  void goToFoodHome() {
    emit(state.copyWith(currentSelectedScreenIndex: 0));
  }

  void changeScreen({required int selectedIndex}) {
    emit(state.copyWith(isLoading: true));
    emit(state.copyWith(currentSelectedScreenIndex: selectedIndex));
  }
}
