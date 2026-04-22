import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'pick_drop_bottom_state.dart';

class PickDropBottomCubit extends Cubit<PickDropBottomState> {
  PickDropBottomCubit() : super(const PickDropBottomState(currentSelectedScreenIndex:0));

  void goToPickDropHome() {
    emit(state.copyWith(currentSelectedScreenIndex: 0));
  }

  void changeScreen({required int selectedIndex}) {
    emit(state.copyWith(isLoading: true));
    emit(state.copyWith(currentSelectedScreenIndex: selectedIndex));
  }
}


 
  
