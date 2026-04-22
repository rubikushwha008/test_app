import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'bottom_bar_navigator_state.dart';

class BottomBarNavigatorCubit extends Cubit<BottomBarNavigatorState> {
  BottomBarNavigatorCubit()
      : super(const BottomBarNavigatorState(currentSelectedScreenIndex: 0));

  void goToHome() {
    emit(state.copyWith(currentSelectedScreenIndex: 0));
  }

  void changeScreen({required int selectedIndex}) {
    emit(state.copyWith(isLoading: true));
    emit(state.copyWith(currentSelectedScreenIndex: selectedIndex));
  }
}
