import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/my_wallet/model/wallet_data_model.dart';
import 'package:willcartfood/main_home/food_module/my_wallet/model/wallet_recharge_razorpay_model.dart';
import 'package:willcartfood/main_home/food_module/my_wallet/repository/wallet_repository.dart';

import '../../../model/wallet_phonpe_model.dart';

part 'wallet_data_state.dart';

class WalletDataCubit extends Cubit<WalletDataState> {
  MyWalletRepository myWalletRepository;
  WalletDataCubit(this.myWalletRepository)
      : super(WalletDataState(
            walletDataResponseModel:
                WalletDataResponseModel(data: [], walletAmount: '0')));

  Future<void> fetchWalletData({bool showLoading = true}) async {
    print('HELLOOOO WALLET LIST');
    try {
      if (showLoading) {
        emit(state.copyWith(dataLoading: true));
      }
      final walletDataResponseModel =
          await myWalletRepository.featchWalletDetails();
      emit(state.copyWith(
        walletDataResponseModel: walletDataResponseModel,
      ));
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  Future<void> addWallet() async {
    try {
      fetchWalletData();
      emit(state.copyWith());
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  addWalletStatus(amount) async {
    try {
      emit(state.copyWith(walletAddLoading: true));
      WalletPhonepeResponse walletRechargeRazorpayResponse =
          await myWalletRepository.addMoneyToWallet(amount);

      emit(state.copyWith(
          walletRechargeRazorpayResponse: walletRechargeRazorpayResponse,
          razorSuccess: true));
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  moneyUpdate() async {
    try {
      emit(state.copyWith(walletAddLoading: true));
      bool status = await myWalletRepository
          .addMoneyToWalletUpdate(state.walletRechargeRazorpayResponse!);
      if (status == true) {
        emit(state.copyWith(paymentSucess: true));
        fetchWalletData();
      }
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  //addMoneyToWalletStatus

  void setAddMoney(bool isSet) {
    emit(state.copyWith(isAddMoneyVisible: isSet));
  }
}
