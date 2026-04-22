part of 'coupon_availibility_check_cubit.dart';

abstract class CouponAvailibilityCheckState {}

final class CouponAvailibilityCheckInitialState
    extends CouponAvailibilityCheckState {}

final class CouponAvailibilityCheckLoadingState
    extends CouponAvailibilityCheckState {}

final class CouponAvailibilityCheckLoadedState
    extends CouponAvailibilityCheckState {
  String message;
  CouponAvailibilityCheckLoadedState(this.message);
}

class CouponAvailibilityCheckErrorState extends CouponAvailibilityCheckState {
  final String error;
  CouponAvailibilityCheckErrorState(this.error);
}
