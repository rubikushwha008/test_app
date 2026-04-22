import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/location/models/location_by_address_model.dart';
import 'package:willcartfood/location/repository/location_repository.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

part 'fetch_address_suggestions_by_query_state.dart';

class FetchAddressSuggestionsByQueryCubit
    extends Cubit<FetchAddressSuggestionsByQueryState> {
  FetchAddressSuggestionsByQueryCubit()
      : super(const FetchAddressSuggestionsByQueryState());

  Future<void> getAddressSuggestions(String query) async {
    try {
      emit(state.copyWith(
        isLoading: true,
        showBlankScreen: state.addressSugegstions.isEmpty,
      ));
      // final addressSugegstions = await makeIsolateApiCallWithInternetCheck(
      //     LocationServiceRepository().getAddressSuggestions, query);

      final addressSugegstions =
          await LocationServiceRepository().getAddressSuggestions(query);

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
    emit(state.copyWith(showBlankScreen: true));
  }
}
