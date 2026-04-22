// ignore_for_file: must_be_immutable

part of 'OrderDetails_cubit.dart';

@immutable
abstract class OrderDetailsState {}

class OrderDetailsLoadingState extends OrderDetailsState {}

class OrderDetailsLoadedState extends OrderDetailsState {
  final OrderDetailsModel aboutRestaurantModel;
  OrderDetailsLoadedState(this.aboutRestaurantModel);
}

class OrderDetailsErrorState extends OrderDetailsState {
  final String error;
  OrderDetailsErrorState(this.error);
}
