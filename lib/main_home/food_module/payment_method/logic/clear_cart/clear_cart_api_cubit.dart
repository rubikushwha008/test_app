import 'package:bloc/bloc.dart';

import 'package:meta/meta.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiHeaders.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiResponseErrorMassage.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/item_price_model.dart';
import 'package:willcartfood/main_home/food_module/payment_method/model/clear_cart_model.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';

part 'clear_cart_api_state.dart';

class ClearCartApiCubit extends Cubit<ClearCart> {
  ClearCartApiCubit() : super(ClearCartInitial());
  final authPref = AuthenticationTokenSharedPref();
  void postRepository(
      {required String seSCartId, required String token}) async {
    emit(ClearCartLoading());

    try {
      API api = API(
        url: '$baseUrl/customer/clear_cart',
      );
      api.postApi(
          ApiHeaders.defaultClearCart(
            accessToken: token,
            sesCartId: seSCartId,
          ), (response) async {
        ClearCartModel value = ClearCartModel.fromJson(response);
        if (value.errCode == ApiResponseErrorMassage.valid) {
          emit(ClearCartError(value.title.toString()));
          await authPref.getSessionId();
          await ItemPriceModel.clearAllData();
          emit(ClearCartDataFound());
          emit(ClearCartInitial());
        } else {
          emit(ClearCartError(value.title.toString()));
          emit(ClearCartInitial());
        }
      }, (error) {
        emit(ClearCartError(error.toString()));
        emit(ClearCartInitial());
      });
    } catch (ex) {
      emit(ClearCartError(ex.toString()));
      emit(ClearCartInitial());
    }
  }
}
