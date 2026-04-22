import 'package:bloc/bloc.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiHeaders.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';

part 'coupon_availibility_check_state.dart';

class CouponAvailibilityCheckCubit extends Cubit<CouponAvailibilityCheckState> {
  final String couponcode;
  CouponAvailibilityCheckCubit({required this.couponcode})
      : super(CouponAvailibilityCheckInitialState()) {
    if (couponcode != "") {
      fetchRepository(couponcode: couponcode);
    }
  }
  final authPref = AuthenticationTokenSharedPref();

  void fetchRepository({required String couponcode}) async {
    emit(CouponAvailibilityCheckLoadingState());
    try {
      String? token = await authPref.getAccessToken();
      String? seSCartId = await authPref.getSessionId();
      API api = API(url: '$baseUrl/Validate_coupon_code');
      api.getRequest(
        ApiHeaders.defaultValidateCoupons(
          access_token: token,
          m_sess_cart_id: seSCartId ?? "",
          coupon_code: couponcode,
        ),
        (response) {
          print("HEREEEO AM ${response.toString()}");
          if (response["err_code"] == "invalid") {
            emit(CouponAvailibilityCheckErrorState(response["message"]));
          } else {
            emit(CouponAvailibilityCheckLoadedState(response["message"]));
          }
        },
        (error) {
          emit(CouponAvailibilityCheckErrorState(error.toString()));
        },
      );
    } catch (ex) {
      emit(CouponAvailibilityCheckErrorState(ex.toString()));
    }
  }
}
