part of 'payment_method_cubit.dart';

class PickUpDropPaymentMethodState extends Equatable {
  final String? paymentMothodType;
  final String? payAt;

  const PickUpDropPaymentMethodState(
      {this.paymentMothodType = 'COD', this.payAt = 'Pay at Delivery'});

  @override
  List<Object?> get props => [paymentMothodType, payAt];

  PickUpDropPaymentMethodState copyWith(
      {String? paymentMothodType, String? payAt}) {
    return PickUpDropPaymentMethodState(
        paymentMothodType: paymentMothodType ?? this.paymentMothodType,
        payAt: payAt ?? this.payAt);
  }
}
