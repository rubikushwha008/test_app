// ignore_for_file: must_be_immutable, file_names

part of 'PaymentOptionsConfig_cubit.dart';

@immutable
abstract class ApiState {}

class PaymentOptionsConfigLoadingStates extends ApiState {}

class PaymentOptionsConfigLoadedState extends ApiState {
  PaymentOptionsConfigModel paymentOptionsConfig;
  PaymentOptionsConfigLoadedState(this.paymentOptionsConfig);
}

class MyOrderLoadedEmpty extends ApiState {}

class PaymentOptionsConfigErrorState extends ApiState {
  final String error;
  PaymentOptionsConfigErrorState(this.error);
}
