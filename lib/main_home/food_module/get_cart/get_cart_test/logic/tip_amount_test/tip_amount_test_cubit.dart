import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/repository/get_cart_test_repository.dart';
import 'package:willcartfood/main_home/food_module/get_cart/model/tip_amount_model.dart';

part 'tip_amount_test_state.dart';

class TipAmountTestCubit extends Cubit<TipAmountTestState> {
  final GetCartTestRepository getCartTestRepository;
  TipAmountTestCubit(this.getCartTestRepository) : super(TipAmountTestState());

  void fetchTipTestList() async {
    try {
      emit(state.copyWith(dataLoading: true));
      final data = await getCartTestRepository.fetchTipTestList();
      emit(state.copyWith(tipAmountModel: data));
    } catch (e) {
      emit(state.copyWith());
    }
    fetchDonation();
  }

  void fetchDonation() async {
    try {
      emit(state.copyWith(donationDataLoading: true));
      final data = await getCartTestRepository.fetchDonationList();
      emit(state.copyWith(donationModel: data));
    } catch (e) {
      emit(state.copyWith());
    }
  }

  donationSelected(value) {
    emit(state.copyWith(selectedDonation: value));
  }
}
