part of 'repeat_order_cubit.dart';

abstract class RepeatOrderState extends Equatable {
  const RepeatOrderState();

  @override
  List<Object> get props => [];
}

class RepeatOrderInitial extends RepeatOrderState {}

class ClearCartLoadingState extends RepeatOrderState {}

class ClearCartLoadedState extends RepeatOrderState {}

class RepeatOrderLoadingState extends RepeatOrderState {}

class RepeatOrderLoadedState extends RepeatOrderState {
  RepeatOrderLoadedState({required this.sess_cart_id});
  final String sess_cart_id;
}
