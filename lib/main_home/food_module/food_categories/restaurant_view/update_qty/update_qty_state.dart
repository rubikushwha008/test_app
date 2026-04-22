part of 'update_qty_cubit.dart';

class UpdateQtyState extends Equatable {
  final int qty;
  const UpdateQtyState({this.qty = 0});
  UpdateQtyState copyWith({int? qty}) {
    return UpdateQtyState(qty: qty ?? this.qty);
  }

  @override
  List<Object?> get props => [qty];
}
