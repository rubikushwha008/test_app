part of 'featch_pick_up_coupons_cubit.dart';

class FeatchPickUpCouponsState extends Equatable {
  final bool couponsLoad;
  final String? couponsError;
  final List<RideCouponModel> pickCouponsList;
  final bool applyCouponLoader;
  final String? appliedCouponId;
  final String? appliedCouponCode;
  final CouponResponseModel? appliedCoupon;
  final TextEditingController? pickCouponController;
  const FeatchPickUpCouponsState(
      {this.couponsLoad = false,
      this.couponsError,
      this.pickCouponsList = const [],
      this.appliedCoupon,
      this.appliedCouponCode,
      this.appliedCouponId,
      this.applyCouponLoader = false,
      this.pickCouponController});
  @override
  List<Object?> get props => [
        couponsError,
        couponsLoad,
        pickCouponsList,
        appliedCoupon,
        appliedCouponCode,
        appliedCouponId,
        applyCouponLoader,
        pickCouponController
      ];
  FeatchPickUpCouponsState copyWith(
      {bool? couponsLoad,
      String? couponsError,
      List<RideCouponModel>? pickCouponsList,
      CouponResponseModel? appliedCoupon,
      String? appliedCouponCode,
      String? appliedCouponId,
      bool? applyCouponLoader,
      TextEditingController? pickCouponController}) {
    return FeatchPickUpCouponsState(
        //pick up start
        couponsLoad: couponsLoad ?? false,
        couponsError: couponsError,
        pickCouponsList: pickCouponsList ?? this.pickCouponsList,
        appliedCoupon: appliedCoupon ?? this.appliedCoupon,
        appliedCouponCode: appliedCouponCode ?? this.appliedCouponCode,
        appliedCouponId: appliedCouponId ?? this.appliedCouponId,
        applyCouponLoader: applyCouponLoader ?? this.applyCouponLoader,
        pickCouponController:
            pickCouponController ?? this.pickCouponController);
  }
}
