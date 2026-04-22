import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/onboarding/models/onboarding_model.dart';
import 'package:willcartfood/onboarding/repository/onboarding_repository.dart';

part 'onboard_state.dart';

// class OnboardCubit extends Cubit<OnboardState> {
//  final OnBoardingRepository onBoardingRepository;
//   OnboardCubit(this.onBoardingRepository) : super(const OnboardState(onBoardingScreens:  []));

//    Future<void> fetchOnboardingScreenDetails() async {
//     try {
//          emit(state.copyWith(dataLoading: true));
//       final onBoardingScreens =
//       await onBoardingRepository.fetchOnBoardingData();
//       emit(state.copyWith(onBoardingScreens: onBoardingScreens));
//     } catch (e) {
//        emit(state.copyWith(error: e.toString()));
//     }
//   }
// }

class OnBoardingCubit extends Cubit<OnBoardingState> {
  final OnBoardingRepository onBoardingRepository;
  OnBoardingCubit(this.onBoardingRepository)
      : super(LoadingOnBoardingDetails());

  Future<void> fetchOnboardingScreenDetails() async {
    try {
      emit(const OnBoardingError(error: ''));
      emit(LoadingOnBoardingDetails());
      final onBoardingScreens =
          await onBoardingRepository.fetchOnBoardingData();
      emit(OnBoardingDetailsFetched(onBoardingScreens: onBoardingScreens));
    } catch (e) {
      emit(OnBoardingError(error: e.toString()));
    }
  }
}
