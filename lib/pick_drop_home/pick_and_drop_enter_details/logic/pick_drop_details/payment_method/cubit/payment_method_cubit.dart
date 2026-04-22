import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'payment_method_state.dart';

class PickUpDropPaymentMethodCubit extends Cubit<PickUpDropPaymentMethodState> {
  PickUpDropPaymentMethodCubit() : super(const PickUpDropPaymentMethodState());

  void updatePaymentMethod(String newPaymentMethod) {
    if (newPaymentMethod == 'COD') {
      emit(state.copyWith(
          paymentMothodType: newPaymentMethod, payAt: "Pay at Delivery"));
    } else {
      emit(state.copyWith(
          paymentMothodType: newPaymentMethod, payAt: 'Pay at Pickup'));
    }
  }

  void updatePayAt(String payAt) {
    if (payAt == "Pay at Pickup") {
      emit(state.copyWith(payAt: payAt, paymentMothodType: 'ONLINE'));
    } else {
      emit(state.copyWith(payAt: payAt, paymentMothodType: 'COD'));
    }
  }
}
