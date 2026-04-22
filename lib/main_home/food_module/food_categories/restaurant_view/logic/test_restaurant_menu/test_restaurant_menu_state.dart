part of 'test_restaurant_menu_cubit.dart';

class TestRestaurantMenuState extends Equatable {
  final bool dataLoading;
  final String? error;
  final RestaurantDataManu? restaurantMenuData;
  final bool vegStatus;
  final bool nonVegStatus;
  final bool others;
  final bool bestSellerStatus;
  const TestRestaurantMenuState(
      {this.dataLoading = false,
      this.error,
      this.restaurantMenuData,
      this.vegStatus = false,
      this.nonVegStatus = false,
      this.others = false,
      this.bestSellerStatus = false});

  @override
  List<Object?> get props => [
        dataLoading,
        error,
        restaurantMenuData,
        vegStatus,
        nonVegStatus,
        others,
        bestSellerStatus
      ];

  TestRestaurantMenuState copyWith(
      {bool? dataLoading,
      String? error,
      RestaurantDataManu? restaurantMenuData,
      bool? vegStatus,
      bool? nonVegStatus,
      bool? others,
      bool? bestSellerStatus}) {
    return TestRestaurantMenuState(
        dataLoading: dataLoading ?? false,
        error: error,
        restaurantMenuData: restaurantMenuData ?? this.restaurantMenuData,
        vegStatus: vegStatus ?? false,
        nonVegStatus: nonVegStatus ?? false,
        others: others ?? false,
        bestSellerStatus: bestSellerStatus ?? false);
  }
}
