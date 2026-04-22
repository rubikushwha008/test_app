part of 'cart_count_bloc.dart';

class CartCountState extends Equatable {
  const CartCountState();

  @override
  List<Object> get props => [];
}

final class CartCountInitial extends CartCountState {}

final class CartCountLoading extends CartCountState {}

class cartCountDetailsLoadedSuccess extends CartCountState {
  cartCountDetailsLoadedSuccess({required this.cartCountModel});
  final CartCountModel cartCountModel;

  @override
  List<Object> get props => [cartCountModel];
}

class cartCountDetailsNoData extends CartCountState {}
