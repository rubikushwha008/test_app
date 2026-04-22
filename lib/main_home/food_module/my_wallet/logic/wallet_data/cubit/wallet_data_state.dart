part of 'wallet_data_cubit.dart';

class WalletDataState extends Equatable {
  final bool dataLoading;
  final bool walletAddLoading;
  final bool paymentLoading;

  final bool paymentSucess;
  final bool paymentFailed;

  final String? error;
  final WalletDataResponseModel walletDataResponseModel;
  final WalletPhonepeResponse? walletRechargeRazorpayResponse;
  final bool isAddMoneyVisible;
  final bool razorSuccess;

  const WalletDataState({
    this.dataLoading = false,
    this.walletAddLoading = false,
    this.paymentLoading = false,
    this.paymentSucess = false,
    this.paymentFailed = false,
    this.error,
    required this.walletDataResponseModel,
    this.isAddMoneyVisible = false,
    this.walletRechargeRazorpayResponse,
    this.razorSuccess = false,
  });

  @override
  List<Object?> get props => [
        dataLoading,
        error,
        walletDataResponseModel,
        isAddMoneyVisible,
        walletAddLoading,
        paymentLoading,
        paymentSucess,
        paymentFailed,
        walletRechargeRazorpayResponse,
        razorSuccess
      ];

  WalletDataState copyWith(
      {bool? dataLoading,
      bool? walletAddLoading,
      bool? paymentLoading,
      bool? paymentSucess,
      bool? paymentFailed,
      String? error,
      WalletDataResponseModel? walletDataResponseModel,
      WalletPhonepeResponse? walletRechargeRazorpayResponse,
      bool? isAddMoneyVisible,
      bool? razorSuccess}) {
    return WalletDataState(
        dataLoading: dataLoading ?? false,
        walletAddLoading: walletAddLoading ?? false,
        paymentSucess: paymentSucess ?? false,
        paymentFailed: paymentFailed ?? false,
        paymentLoading: paymentLoading ?? false,
        error: error,
        walletDataResponseModel:
            walletDataResponseModel ?? this.walletDataResponseModel,
        isAddMoneyVisible: isAddMoneyVisible ?? this.isAddMoneyVisible,
        walletRechargeRazorpayResponse: walletRechargeRazorpayResponse ??
            this.walletRechargeRazorpayResponse,
        razorSuccess: razorSuccess ?? false);
  }
}
