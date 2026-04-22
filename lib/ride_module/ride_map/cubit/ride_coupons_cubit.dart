import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../model/ride_coupon_model.dart';
import '../model/validate_ride_coupon_model.dart';
import '../repository/ride_map_repository.dart';
import 'ride_map_cubit.dart';

part 'ride_coupons_state.dart';

class RideCouponsCubit extends Cubit<RideCouponsState> {
  final RideMapRepository rideMapRepository;
  RideCouponsCubit(this.rideMapRepository)
      : super(RideCouponsState(applyCouponLoader: false));

  Future<void> fetchRideCoupons({bool showLoading = false}) async {
    try {
      if (showLoading) {
        emit(state.copyWith(couponsLoad: true));
      }
      final rideCouponsList = await rideMapRepository.fetchCouponsList();
      emit(state.copyWith(
          rideCouponsList: rideCouponsList, applyCouponLoader: false));
    } catch (e) {
      print('ERROR FETCHING COUPONS');
      print(e);
      emit(state.copyWith(couponsError: e.toString()));
    }
  }

  setCouponCode(code, id, RideMapState rideMapState) async {
    emit(state.copyWith(
        appliedCouponCode: code, appliedCouponId: id, applyCouponLoader: true));
    final valideCode =
        await rideMapRepository.validateCouponCode(code, rideMapState);
    if (valideCode.errCode == 'valid') {
      emit(state.copyWith(appliedCoupon: valideCode, applyCouponLoader: false));
    } else {
      emit(state.copyWith(
        applyCouponLoader: false,
        appliedCouponCode: '',
        appliedCouponId: '',
        appliedCoupon: null,
      ));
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
}
