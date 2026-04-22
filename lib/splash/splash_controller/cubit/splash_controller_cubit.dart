import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'splash_controller_state.dart';

class SplashControllerCubit extends Cubit<SplashControllerState> {
  SplashControllerCubit() : super(const SplashControllerState()) {
    checkSplashStatus();
  }

  Future<void> checkSplashStatus() async {
    emit(state.copyWith(loadSplash: true));
    showSplash();
    int timerSeconds = 3;
    Future.delayed(Duration(seconds: timerSeconds), () {
      closeSplash();
    });
  }

  void showSplash() {
    emit(state.copyWith(showSplash: true));
  }

  void closeSplash() {
    emit(state.copyWith());
  }
}
