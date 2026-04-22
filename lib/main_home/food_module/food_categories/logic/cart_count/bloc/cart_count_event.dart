part of 'cart_count_bloc.dart';

abstract class CartCountEvent extends Equatable {
  const CartCountEvent();

  @override
  List<Object> get props => [];
}

class getCartCount extends CartCountEvent {}
