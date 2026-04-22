import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiResponseErrorMassage.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/main_home/food_module/order_placed/model/cancel_order_model.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
part 'OrderPlaced_state.dart';

class OrderPlacedCubit extends Cubit<OrderPlacedState> {
  OrderPlacedCubit() : super(OrderPlacedInitial());
  final authPref = AuthenticationTokenSharedPref();
  cancelOrder({
    required String refId,
    required String reason,
  }) async {
    emit(OrderPlacedLoading());
    String? access = await authPref.getAccessToken();
    try {
      API api = API(url: '$baseUrl/customer/Cancel_order');

      api.postApi({
        "ref_id": refId,
        "reason": reason,
      }, isTrue: false, (response) {
        print("cancel order  res: $response");

        CancelOrderModel value = CancelOrderModel.fromJson(response);

        if (value.errCode == ApiResponseErrorMassage.valid) {
          print("cancel order  message: ${value.message}");
          // print('object');
          emit(OrderPlacedFound(value.message));
        } else {
          print("cancel order  message1: ${value.title}");
          emit(OrderPlacedError(value.title));
        }
      }, (error) {
        print("cancel order  message2: ${error.toString()}");
        emit(OrderPlacedError(error.toString()));
        emit(OrderPlacedFound(error.toString()));
      });
    } catch (ex) {
      print('error Part 4');
      emit(OrderPlacedError(ex.toString()));
      emit(OrderPlacedFound(ex.toString()));
    }
  }
}
