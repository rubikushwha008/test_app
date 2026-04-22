import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiHeaders.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiResponseErrorMassage.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
import 'package:willcartfood/utility/tools/shared_preference_manager.dart';

part 'repeat_order_state.dart';

class RepeatOrderCubit extends Cubit<RepeatOrderState> {
  RepeatOrderCubit() : super(RepeatOrderInitial());
  final authPref = AuthenticationTokenSharedPref();
  void repeatOrder(String refId) async {
    String? token = await authPref.getAccessToken();
    String? mSesCartId = await authPref.getSessionId();
    print('Access Token: ${token}');
    print('Ref Id: ${refId}');
    try {
      emit(RepeatOrderLoadingState());
      API api = API(url: '$baseUrl/Repeat_order');
      api.getRequest(
        ApiHeaders.defaultRepeatOrder(
            accessToken: token ?? "",
            mSesCartId: mSesCartId ?? "",
            ref_id: refId.toString()),
        (response) async {
          // final serviceOrderResponse = MyOrderModel.fromJson(response);
          print(response);
          print('REPEAT ORDER API RESPONSE');
          if (response['err_code'] == ApiResponseErrorMassage.valid) {
            await authPref.storeSessionId(
                sionIdKey: SharedPreferenceKeys.sionId,
                sionId: response['sess_cart_id'].toString());
            emit(
                RepeatOrderLoadedState(sess_cart_id: response['sess_cart_id']));
          } else {
            print(response['message']);
          }
        },
        (error) {
          print(error.toString());
          // emit(MyOrdersErrorState(error.toString()));
        },
      );
    } catch (ex) {
      print(ex.toString());
      // emit(MyOrdersErrorState(ex.toString()));
    }
  }

  ClearCart() async {
    String? token = await authPref.getAccessToken();
    String? mSesCartId = await authPref.getSessionId();
    print('Session Cart id: ${mSesCartId}');
    print('id : ${token}');
    try {
      emit(ClearCartLoadingState());
      API api = API(url: '$baseUrl/customer/clear_cart');
      Map<String, String> data = {
        "access_token": token ?? "",
        "m_sess_cart_id": mSesCartId ?? "",
      };
      api.postApi(
        data,
        (Map<String, dynamic> response) async {
          print(response);

          // ClearCartResponse clearCartResponse =
          //     ClearCartResponse.fromJson(response);
          if (response['err_code'] == ApiResponseErrorMassage.valid) {
            print('emitted.....');
            emit(ClearCartLoadedState());
          } else {
            print('Invalid State');
            // emit(ClearCartLoadedState());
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
}
