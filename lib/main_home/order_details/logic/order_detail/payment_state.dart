part of 'payment_cubit.dart';

@immutable
abstract class OrderPaymentState {}

class OrderPaymentInitial extends OrderPaymentState {}

class OrderPaymentInitiating extends OrderPaymentState {}

class OrderPaymentSuccess extends OrderPaymentState {}

class OrderPaymentFailed extends OrderPaymentState {
  final String message;
  OrderPaymentFailed(this.message);
}
