import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'payment_method_state.dart';

class PaymentMethodCubit extends Cubit<PaymentMethodState> {
  PaymentMethodCubit() : super(const PaymentMethodState());

  void updatePaymentMethod(String newPaymentMethod) {
    emit(state.copyWith(paymentMothodType: newPaymentMethod));
  }
}
