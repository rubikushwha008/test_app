part of 'AddToCart_cubit.dart';

@immutable
abstract class AddToCartState {}

class AddToCartInitial extends AddToCartState {}

class AddToCarLoading extends AddToCartState {}

class AddToCartDataFound extends AddToCartState {
  AddToCartDataFound(
      {required this.tempcartmodel,
      required this.mainIndex,
      required this.itemIndex});

  final Tempcartmodel tempcartmodel;
  final int mainIndex;
  final int itemIndex;
}

class AddToCartError extends AddToCartState {
  final String error;
  AddToCartError(this.error);
}

class AddToCartDiffRestaurant extends AddToCartState {
  // final String error;
  final DiffRestAddItemModel CartDiffRestaurant;
  AddToCartDiffRestaurant(this.CartDiffRestaurant);
}

class CartClearedSuccessState extends AddToCartState {
  final DiffRestAddItemModel? diffcartitem;
  CartClearedSuccessState({required this.diffcartitem});
}

class CartClearedErrorState extends AddToCartState {
  final String error;
  CartClearedErrorState(this.error);
}

class UpdateCartLoading extends AddToCartState {
  final int mainIndex;
  final int foodItemIndex;
  UpdateCartLoading(this.mainIndex, this.foodItemIndex);
}

class UpdateCartSuccess extends AddToCartState {
  final String msg;
  final int mainIndex;
  final int foodItemIndex;
  final String qty;
  UpdateCartSuccess(this.msg, this.mainIndex, this.foodItemIndex, this.qty);
}

class UpdateCartError extends AddToCartState {
  final String msg;
  UpdateCartError(this.msg);
}

class CartData extends AddToCartState {
  final A cartSmallData;
  CartData(this.cartSmallData);
}

class InvalidCartData extends AddToCartState {}
