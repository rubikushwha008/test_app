part of 'restaurant_data_test_cubit.dart';

class RestaurantDataTestState extends Equatable {
  final bool dataLoading;
  final String? error;
  final RestaurantDataTestModel? restaurantAddressData;
  const RestaurantDataTestState(
      {this.dataLoading = false,
      this.error,
      this.restaurantAddressData = null});

  @override
  List<Object?> get props => [dataLoading, error, restaurantAddressData];

  RestaurantDataTestState copyWith(
      {bool? dataLoading,
      String? error,
      RestaurantDataTestModel? restaurantAddressData}) {
    return RestaurantDataTestState(
        dataLoading: dataLoading ?? false,
        error: error,
        restaurantAddressData:
            restaurantAddressData ?? this.restaurantAddressData);
  }
}
