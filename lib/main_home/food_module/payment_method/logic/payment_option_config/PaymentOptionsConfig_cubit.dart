import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiHeaders.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/main_home/food_module/payment_method/model/payment_option_config_model.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';

import '../../../get_cart/cart_hold_values.dart';

part 'PaymentOptionsConfig_state.dart';

class PaymentOptionsConfigCubit extends Cubit<ApiState> {
  String type;
  PaymentOptionsConfigCubit(this.type)
      : super(PaymentOptionsConfigLoadingStates()) {
    fetchRepository(type: type);
  }
  final authPref = AuthenticationTokenSharedPref();

  void fetchRepository({required String type}) async {
    String? seSCartId = await authPref.getSessionId();
    String? token = await authPref.getAccessToken();
    try {
      API api = API(url: '$baseUrl/customer/Payment_options_config');
      api.getRequest(
        ApiHeaders.defaultPaymentOptionsConfig(
            accessToken: token,
            sesCartId: seSCartId!,
            type: type,
            membershipPlanId: CartTempHoldValues.membershipPlanId),
        (response) {
          print(response);

          if (response['err_code'] == 'valid') {
            emit(PaymentOptionsConfigLoadedState(
                PaymentOptionsConfigModel.fromJson(response)));
          } else if (response['err_code'] == 'invalid_expired_items') {
            Fluttertoast.showToast(
                msg: response['message'],
                toastLength: Toast.LENGTH_LONG,
                gravity: ToastGravity.CENTER,
                timeInSecForIosWeb: 3,
                backgroundColor: Colors.red,
                textColor: Colors.white,
                fontSize: 16.0);
            emit(PaymentOptionsConfigLoadedState(
                PaymentOptionsConfigModel.fromJson(response)));
          } else {
            Fluttertoast.showToast(
                msg: response['message'],
                toastLength: Toast.LENGTH_LONG,
                gravity: ToastGravity.CENTER,
                timeInSecForIosWeb: 3,
                backgroundColor: Colors.red,
                textColor: Colors.white,
                fontSize: 16.0);
          }
          // res.data['data'].push(Data(
          //     name: 'Wallet',
          //     note: 'test',
          //     description: 'use wallet',
          //     value: 'Wallet',
          //     image:
          //         'https://colormoon.in/Trimmit_food/web_assets/images/razorpay.png',
          //     enabled: true));
        },
        (error) {
          print(error);
          emit(PaymentOptionsConfigErrorState(error.toString()));
        },
      );
    } catch (ex) {
      emit(PaymentOptionsConfigErrorState(ex.toString()));
    }
  }
}
