import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:flutter/cupertino.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/apply_coupon/model/ApplyCouponModel.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiHeaders.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';

part 'ApplyCoupon_state.dart';

class ApplyCouponCubit extends Cubit<ApplyCouponState> {
  ApplyCouponCubit() : super(ApplyCouponLoadingStates());

  final authPref = AuthenticationTokenSharedPref();

  void fetchRepository() async {
    final latitude = await authPref.getLatitude();
    final longitude = await authPref.getLongitude();
    String? accessToken = await authPref.getAccessToken();
    try {
      API api = API(url: '$baseUrl/Available_coupons');
      api.getRequest(
        ApiHeaders.defaultAvailableCoupons(
            latitude: latitude.toString(),
            longitude: longitude.toString(),
            accessToken: accessToken),
        (response) {
          print(response.toString());
          emit(ApplyCouponLoadedState(ApplyCouponModel.fromJson(response)));
        },
        (error) {
          emit(ApplyCouponErrorState(error.toString()));
        },
      );
    } catch (ex) {
      emit(ApplyCouponErrorState(ex.toString()));
    }
  }
}
