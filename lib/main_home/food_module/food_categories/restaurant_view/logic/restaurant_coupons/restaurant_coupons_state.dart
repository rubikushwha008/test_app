part of 'restaurant_coupons_cubit.dart';

class TestRestaurantCouponsState extends Equatable {
  final bool dataLoading;
  final String? error;
  final RestaurantCoupons? couponsData;
  final int? currentIndex;

  const TestRestaurantCouponsState(
      {this.dataLoading = false,
      this.error,
      this.couponsData,
      this.currentIndex});

  @override
  List<Object?> get props => [dataLoading, error, couponsData, currentIndex];

  TestRestaurantCouponsState copyWith(
      {bool? dataLoading,
      String? error,
      RestaurantCoupons? couponsData,
      int? currentIndex}) {
    return TestRestaurantCouponsState(
        dataLoading: dataLoading ?? false,
        error: error,
        couponsData: couponsData ?? this.couponsData,
        currentIndex: currentIndex ?? 0);
  }
}
