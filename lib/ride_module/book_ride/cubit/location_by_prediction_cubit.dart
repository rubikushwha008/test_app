import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

import '../model/location_by_prediction_model.dart';
import '../repository/location_by_prediction_repository.dart';

part 'location_by_prediction_state.dart';

class LocationByPredictionCubit extends Cubit<LocationByPredictionState> {
  LocationByPredictionCubit() : super(LocationByPredictionState());

  Future<void> getRideAddressSuggestions(String query) async {
    try {
      emit(state.copyWith(
        isLoading: true,
        showBlankScreen: state.addressSugegstions.isEmpty,
      ));

      final addressSugegstions = await LocationByPredictionRepository()
          .getRideAddressSuggestions(query);
      emit(state.copyWith(addressSugegstions: addressSugegstions));

      return;
    } catch (e) {
      ThemeToast.errorToast(e.toString());
      emit(state.copyWith());
    }
  }

  Future<void> showLoader() async {
    emit(state.copyWith(isLoading: true));
  }

  Future<void> showBlankScreen() async {
    emit(state.copyWith(showBlankScreen: true, addressSugegstions: []));
  }

  Future<void> emptySuggestion() async {
    print("emptyr");
    emit(state.copyWith(addressSugegstions: []));
  }
}
