import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'update_qty_state.dart';

class UpdateQtyCubit extends Cubit<UpdateQtyState> {
  UpdateQtyCubit({required int qty}) : super(UpdateQtyState(qty: qty));

  // Increment quantity
  void increment() {
    emit(state.copyWith(qty: state.qty + 1));
  }

  // Decrement quantity (optional: prevent going below 0)
  void decrement() {
    if (state.qty > 0) {
      emit(state.copyWith(qty: state.qty - 1));
    }
  }

  // Set to a custom quantity
  void update(int qty) {
    emit(state.copyWith(qty: qty));
  }
}
