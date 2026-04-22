part of 'ride_coupons_cubit.dart';

class RideCouponsState extends Equatable {
  final bool couponsLoad;
  final String? couponsError;
  final List<RideCouponModel> rideCouponsList;
  final bool applyCouponLoader;
  final String? appliedCouponId;
  final String? appliedCouponCode;
  final ValidateRideCouponModel? appliedCoupon;
  final TextEditingController? rideCouponController;
  const RideCouponsState(
      {this.couponsLoad = false,
      this.couponsError,
      this.rideCouponsList = const [],
      this.appliedCoupon,
      this.appliedCouponCode = '',
      this.appliedCouponId,
      this.applyCouponLoader = false,
      this.rideCouponController});

  @override
  List<Object?> get props => [
        couponsError,
        couponsLoad,
        rideCouponsList,
        appliedCoupon,
        appliedCouponCode,
        appliedCouponId,
        applyCouponLoader,
        rideCouponController
      ];

  RideCouponsState copyWith(
      {bool? couponsLoad,
      String? couponsError,
      List<RideCouponModel>? rideCouponsList,
      ValidateRideCouponModel? appliedCoupon,
      String? appliedCouponCode,
      String? appliedCouponId,
      bool? applyCouponLoader,
      TextEditingController? rideCouponController}) {
    return RideCouponsState(
        couponsLoad: couponsLoad ?? false,
        couponsError: couponsError,
        rideCouponsList: rideCouponsList ?? this.rideCouponsList,
        appliedCoupon: appliedCoupon ?? this.appliedCoupon,
        appliedCouponCode: appliedCouponCode ?? this.appliedCouponCode,
        appliedCouponId: appliedCouponId ?? this.appliedCouponId,
        applyCouponLoader: applyCouponLoader ?? this.applyCouponLoader,
        rideCouponController:
            rideCouponController ?? this.rideCouponController);
  }
}
