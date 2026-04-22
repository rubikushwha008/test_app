part of 'payment_method_cubit.dart';

class PaymentMethodState extends Equatable {
  final String? paymentMothodType;

  const PaymentMethodState({
    this.paymentMothodType = 'COD',
  });

  @override
  List<Object?> get props => [paymentMothodType];

  PaymentMethodState copyWith({
    String? paymentMothodType,
  }) {
    return PaymentMethodState(
      paymentMothodType: paymentMothodType ?? this.paymentMothodType,
    );
  }
}
