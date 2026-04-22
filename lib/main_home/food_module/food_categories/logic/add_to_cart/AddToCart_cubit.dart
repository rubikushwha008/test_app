import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiHeaders.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiResponseErrorMassage.dart';
import 'package:willcartfood/main_home/food_module/common_food/Massage/Massage.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/cart_count/bloc/cart_count_bloc.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/add_to_cart_invalid.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/add_to_cart_model.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/clear_cart_response_model.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/diff_rest_add_item_model.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/restaurant_data_menu.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/temp_cart_model.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/update_cart_response.dart';
import 'package:willcartfood/main_home/food_module/get_cart/cart_hold_values.dart';
import 'package:willcartfood/main_home/food_module/get_cart/model/get_cart_model.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
import 'package:willcartfood/utility/tools/shared_preference_manager.dart';
import 'package:willcartfood/widgets/flutter_toast_widget.dart';

import '../../restaurant_view/update_qty/update_qty_cubit.dart';
part 'AddToCart.dart';

class AddToCartCubit extends Cubit<AddToCartState> {
  AddToCartCubit() : super(AddToCartInitial());
  final authPref = AuthenticationTokenSharedPref();
  bool _isProcessing = false;
  addToCart({
    required String restaurantsId,
    required String restaurantFoodItemsId,
    required String restaurantFoodItemOptionsId,
    required String restaurantFoodItemAddonsId,
    required String qty,
    required int mainIndex,
    required int itemIndex,
    ValueNotifier<bool>? enableCountNotifier,
    required BuildContext context,
  }) async {
    if (_isProcessing) {
      print('addToCart blocked: already processing');
      return;
    }
    _isProcessing = true;
    String? token = await authPref.getAccessToken();
    String? mSesCartId = await authPref.getSessionId();
    print("add to cart api triggered");
    try {
      UpdateQtyCubit updateQtyCubit;
      updateQtyCubit = context!.read<UpdateQtyCubit>();
      emit(AddToCarLoading());
      API api = API(url: '$baseUrl/cart/add');
      api.postApi(
        ApiHeaders.defaultAddToCart(
          mSessCartId: mSesCartId ?? "",
          restaurantsId: restaurantsId,
          restaurantFoodItemsId: restaurantFoodItemsId,
          restaurantFoodItemOptionsId: restaurantFoodItemOptionsId,
          restaurantFoodItemAddonsId: restaurantFoodItemAddonsId,
          qty: qty,
          accessToken: token,
        ),
        (Map<String, dynamic> response) async {
          AddToCartModel addToCartModel = AddToCartModel.fromJson(response);
          if (addToCartModel.errCode == ApiResponseErrorMassage.valid) {
            await authPref.storeSessionId(
                sionIdKey: SharedPreferenceKeys.sionId,
                sionId: addToCartModel.sessCartId);
            final Tempcartmodel temp = Tempcartmodel(
                id: addToCartModel.tempCartItemsId.toString(),
                restaurantFoodItemsId: restaurantFoodItemsId,
                restaurantFoodItemOptionsId: restaurantFoodItemOptionsId,
                restaurantFoodItemAddonsId: restaurantFoodItemAddonsId,
                qty: qty);
            int qtyItem = int.tryParse(qty ?? '0') ?? 0;
            updateQtyCubit.update(qtyItem);

            emit(AddToCartDataFound(
                tempcartmodel: temp,
                mainIndex: mainIndex,
                itemIndex: itemIndex));
            getCartData();
          } else if (addToCartModel.errCode ==
              ApiResponseErrorMassage.invalid) {
            AddToCartInvalid addToCartInvalidModel =
                AddToCartInvalid.fromJson(response);

            if (addToCartInvalidModel.errType == 'ORDER_DIFF_RESTAURANT') {
              emit(
                AddToCartDiffRestaurant(
                  DiffRestAddItemModel(
                    restaurantsId: restaurantsId,
                    restaurantFoodItemsId: restaurantFoodItemsId,
                    restaurantFoodItemOptionsId: restaurantFoodItemOptionsId,
                    restaurantFoodItemAddonsId: restaurantFoodItemAddonsId,
                    qty: qty,
                    mainIndex: mainIndex,
                    itemIndex: itemIndex,
                  ),
                ),
              );
            } else {
              emit(AddToCartError(Massage.notUserFound));
            }
          }
          _isProcessing = false;
        },
        (error) {
          emit(AddToCartError(error.toString()));
          _isProcessing = false;
        },
        isTrue: true,
      );
    } catch (ex) {
      emit(AddToCartError(ex.toString()));
      _isProcessing = false;
    }
  }

  updateItemQty({
    required String id,
    required String qty,
    required int mainIndex,
    required int foodItemIndex,
    ValueNotifier<bool>? enableCountNotifier,
    required BuildContext context,
  }) async {
    if (_isProcessing) {
      print('updateItemQty blocked: already processing');
      return;
    }
    print("update item qty api triggered");
    _isProcessing = true;
    String? token = await authPref.getAccessToken();
    String? mSesCartId = await authPref.getSessionId();
    try {
      UpdateQtyCubit updateQtyCubit;
      updateQtyCubit = context!.read<UpdateQtyCubit>();
      emit(UpdateCartLoading(mainIndex, foodItemIndex));
      API api = API(url: '$baseUrl/cart/update_qty');
      Map<String, String> data = {
        "access_token": token.toString(),
        "m_sess_cart_id": mSesCartId.toString(),
        "id": id,
        "qty": qty
      };
      print(data);
      api.postApi(
        data,
        (Map<String, dynamic> response) async {
          UpdateCartResponseModel updateCartResponse =
              UpdateCartResponseModel.fromJson(response);
          if (updateCartResponse.errCode == ApiResponseErrorMassage.valid) {
            emit(UpdateCartSuccess(
                updateCartResponse.title, mainIndex, foodItemIndex, qty));
            int qtyItem = int.tryParse(qty ?? '0') ?? 0;
            updateQtyCubit.update(qtyItem);
            getCartData();
          } else {
            emit(UpdateCartError(Massage.notUserFound));
          }
          _isProcessing = false;
        },
        (error) {
          emit(UpdateCartError(error.toString()));
          _isProcessing = false;
        },
        isTrue: true,
      );
    } catch (ex) {
      emit(UpdateCartError(ex.toString()));
      _isProcessing = false;
    }
  }

  ClearCart(DiffRestAddItemModel cartDiffRestaurant) async {
    String? token = await authPref.getAccessToken();
    String? mSesCartId = await authPref.getSessionId();
    print('Session Cart id: ${mSesCartId}');
    print('id : $token');
    try {
      API api = API(url: '$baseUrl/customer/clear_cart');
      Map<String, String> data = {
        "access_token": token ?? "",
        "m_sess_cart_id": mSesCartId ?? "",
      };
      api.postApi(
        data,
        (Map<String, dynamic> response) async {
          print('Clear Cart Response2');
          print(response);
          ClearCartResponse clearCartResponse =
              ClearCartResponse.fromJson(response);

          if (clearCartResponse.errCode == ApiResponseErrorMassage.valid) {
            emit(CartClearedSuccessState(diffcartitem: cartDiffRestaurant));
          } else {
            emit(CartClearedErrorState(clearCartResponse.message));
          }
        },
        (error) {
          // emit(UpdateCartError(error.toString()));
        },
        isTrue: true,
      );
    } catch (ex) {
      // emit(UpdateCartError(ex.toString()));
    }
  }

  clearFromCart() async {
    String? token = await authPref.getAccessToken();
    String? mSesCartId = await authPref.getSessionId();
    print('clear cart: ${mSesCartId}');
    print('id : $token');
    try {
      API api = API(url: '$baseUrl/customer/clear_cart');
      Map<String, String> data = {
        "access_token": token ?? "",
        "m_sess_cart_id": mSesCartId ?? "",
      };
      api.postApi(
        data,
        (Map<String, dynamic> response) async {
          print('Clear Cart Response2');
          print(response);
          ClearCartResponse clearCartResponse =
              ClearCartResponse.fromJson(response);

          if (clearCartResponse.errCode == ApiResponseErrorMassage.valid) {
            emit(CartClearedSuccessState(diffcartitem: null));
          } else {
            emit(CartClearedErrorState(clearCartResponse.message));
          }
        },
        (error) {
          // emit(UpdateCartError(error.toString()));
        },
        isTrue: true,
      );
    } catch (ex) {
      // emit(UpdateCartError(ex.toString()));
    }
  }

  getCartData() async {
    String? token = await authPref.getAccessToken();
    String? mSesCartId = await authPref.getSessionId();
    print('GetCart${mSesCartId}');
    print('id : ${token}');
    try {
      API api = API(url: '$baseUrl/cart');
      Map<String, String> data = {
        "access_token": token ?? "",
        "m_sess_cart_id": mSesCartId ?? "",
      };
      print(data);
      api.postApi(
        data,
        (Map<String, dynamic> response) async {
          print('Cart Response3');
          print(jsonEncode(response));
          final getCartData = A.fromJson(response);
          if (getCartData.errCode == ApiResponseErrorMassage.valid) {
            // CartTempHoldValues.cartCount =
            //     getCartData.data!.cartItems.length.toString();

            emit(CartData(getCartData));
          }
          if (getCartData.errCode == ApiResponseErrorMassage.invalid) {
            emit(InvalidCartData());
          }
        },
        (error) {
          print(error.toString());
        },
        isTrue: true,
      );
    } catch (ex) {
      print(ex.toString());
    }
  }

  setInitialState() {
    emit(AddToCartInitial());
    _isProcessing = false;
  }
}
