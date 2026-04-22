// ignore_for_file: must_be_immutable

part of 'ProceedtoPay_cubit.dart';

@immutable
abstract class ProceedPay {}

class ProceedPayInitial extends ProceedPay {}

class ProceedPayDataFound extends ProceedPay {
  late ProceedPayModel ProceedPayModelData;
  ProceedPayDataFound(this.ProceedPayModelData);
}

class ProceedPayError extends ProceedPay {
  final String error;
  final String errorCode;
  ProceedPayError({required this.error, this.errorCode = ""});
}

class WalletUseLoading extends ProceedPay {
  final bool load;
  final bool otherOption;
  final String remainingAmount;
  final bool walletUse;
  WalletUseLoading(
      this.load, this.otherOption, this.remainingAmount, this.walletUse);
}

class ProceedPayLoading extends ProceedPay {}

class openRazorPayPaymentGateway extends ProceedPay {
  openRazorPayPaymentGateway({required this.paymentResponse});
  ProceedPayModel paymentResponse;

  @override
  List<Object> get props => [paymentResponse];
}

class onlinePaymentSuccessState extends ProceedPay {
  onlinePaymentSuccessState(
      {required this.refId, required this.onlinepaymentsuccess});

  String refId;
  OnlinePaymentSuccessModel onlinepaymentsuccess;
}

class onlinePaymentFailureState extends ProceedPay {
  onlinePaymentFailureState({required this.onlinepaymentfailure});
  OnlinePaymentFailureModel onlinepaymentfailure;
}

class WalletPaymentSuccessState extends ProceedPay {
  WalletPaymentSuccessState({required this.walletPaymentSuccessData});
  WalletpaymentsuccessModel walletPaymentSuccessData;
}

class phonepeSuccessState extends ProceedPay {
  phonepeSuccessState(
      {required this.refId, required this.onlinepaymentsuccess});

  String refId;
  RazorpaySuccessModel onlinepaymentsuccess;
}

class phonepeFailureState extends ProceedPay {
  phonepeFailureState({required this.onlinepaymentfailure});
  RazorpayFailModel onlinepaymentfailure;
}
