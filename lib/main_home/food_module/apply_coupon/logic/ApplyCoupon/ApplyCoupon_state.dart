// ignore_for_file: must_be_immutable, file_names

part of 'ApplyCoupon_cubit.dart';

@immutable
abstract class ApplyCouponState {}
class ApplyCouponLoadingStates extends ApplyCouponState {}
class ApplyCouponLoadedState extends ApplyCouponState {
  ApplyCouponModel applyCouponModel;
  ApplyCouponLoadedState(this.applyCouponModel);
}
class ApplyCouponErrorState extends ApplyCouponState {
  final String error;
  ApplyCouponErrorState(this.error);
}
