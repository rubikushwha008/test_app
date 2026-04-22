import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../ride_module/ride_map/model/ride_coupon_model.dart';
import '../../../../../../widgets/theme_toaste.dart';
import '../../../../models/apply_coupon_response_model.dart';
import '../../../../repository/enter_pick_up_drop_repository.dart';

part 'featch_pick_up_coupons_state.dart';

class FeatchPickUpCouponsCubit extends Cubit<FeatchPickUpCouponsState> {
  final EnterPickDropDetailsRepository enterPickDropDetailsRepository;
  FeatchPickUpCouponsCubit(this.enterPickDropDetailsRepository)
      : super(FeatchPickUpCouponsState(applyCouponLoader: false));

  Future<void> featchCouponDataList() async {
    try {
      print('Helloooooooo');

      emit(state.copyWith(couponsLoad: true));

      final pickUpCouponDataResponseModel =
          await enterPickDropDetailsRepository.featchCoupons();
      print('Coupon Data Cubit');

      emit(state.copyWith(
          pickCouponsList: pickUpCouponDataResponseModel, couponsLoad: false));
    } catch (e) {
      print('CATCH ERROR COUPONS');
      print(e);
      emit(state.copyWith(couponsError: e.toString()));
    }
  }

  initialState() {
    emit(state.copyWith(
        appliedCouponCode: '',
        applyCouponLoader: false,
        appliedCoupon: null,
        appliedCouponId: ''));
  }

  void resetState() {
    emit(state.copyWith());
  }

  Future<void> applyCoupon(
    String couponCode,
    id,
    String subTotal,
  ) async {
    try {
      emit(state.copyWith(
          appliedCouponCode: couponCode,
          appliedCouponId: id,
          applyCouponLoader: true));
      final couponResponseModel = await enterPickDropDetailsRepository
          .applyCoupon(couponCode, subTotal, 'android_app');

      emit(state.copyWith(
          appliedCoupon: couponResponseModel, applyCouponLoader: false));
    } catch (e) {
      print('CATCH ERROR COUPONS');
      print(e);
      ThemeToast.errorToast(e.toString());
      emit(state.copyWith(
        applyCouponLoader: false,
        appliedCouponCode: '',
        appliedCouponId: '',
        appliedCoupon: null,
      ));
    }
  }
}
