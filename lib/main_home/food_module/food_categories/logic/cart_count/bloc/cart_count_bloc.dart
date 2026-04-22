import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/cart_count_model.dart';
import 'package:willcartfood/main_home/food_module/food_categories/repository/cart_count_repository.dart';
import 'package:willcartfood/main_home/food_module/get_cart/cart_hold_values.dart';

part 'cart_count_event.dart';
part 'cart_count_state.dart';

class CartCountBloc extends Bloc<CartCountEvent, CartCountState> {
  CartCountRespository cartCountRespository;
  CartCountBloc({required this.cartCountRespository})
      : super(CartCountInitial()) {
    on<CartCountEvent>((event, emit) async {
      if (event is getCartCount) {
        print('hello');
        try {
          emit(CartCountLoading());
          print('get cart details');
          final cartResponse = await cartCountRespository.getCartCountDetails();
          print("emit the cart count outside $cartResponse");
          print(cartResponse['data']);
          if (cartResponse['data'] != "") {
            print('emit the cart count inside');
            print(jsonEncode(cartResponse));
            CartCountModel ct =
                CartCountModel.fromJson(cartResponse['data'][0]);
            print(ct);
            emit(cartCountDetailsLoadedSuccess(cartCountModel: ct));
          } else {
            emit(cartCountDetailsNoData());
            print('no items found in cart');
            CartTempHoldValues.appliedSmileAmount = "";
            CartTempHoldValues.appliedTipAmount = "";
            CartTempHoldValues.cookingRequests = "";
            CartTempHoldValues.appliedCoupon = "remove";
            CartTempHoldValues.deliveryInstructions = [];
          }
          return;
        } catch (e) {
          print('Cart count error ${e.toString()}');
          // ThemeToast().ErrorToast(e.toString());
          return;
        }
      }
      // TODO: implement event handler
    });
  }
}
