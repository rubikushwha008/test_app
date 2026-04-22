// ignore_for_file: must_be_immutable

import 'package:flutter/cupertino.dart';
import 'package:willcartfood/main_home/food_module/my_wallet/model/wallet_recharge_razorpay_model.dart';
import '../model/my_rewards_model.dart';

@immutable
abstract class MyWalletState {}

class MyWalletInitial extends MyWalletState {}

class MyWalletLoadingStates extends MyWalletState {}

class PaymentSucess extends MyWalletState {}

class PaymentFaild extends MyWalletState {}

class MyWalletLoadedState extends MyWalletState {
  late MyWalletModel MyWalletData;
  MyWalletLoadedState(this.MyWalletData);
}

class MyWalletErrorState extends MyWalletState {
  final String error;
  MyWalletErrorState(this.error);
}

class WalletRechargeRazorpayState extends MyWalletState {
  final WalletRechargeRazorpayResponse walletRechargeRazorpay;
  WalletRechargeRazorpayState(this.walletRechargeRazorpay);
}
