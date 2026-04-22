// ignore_for_file: must_be_immutable

part of 'api_cubit.dart';

@immutable
abstract class ApiState {}

class ApiLoadingState extends ApiState {}

class ApiLoadedState extends ApiState {
  late AboutRestaurantModel aboutRestaurantModel;
  ApiLoadedState(this.aboutRestaurantModel);
}

class ApiErrorState extends ApiState {
  final String error;
  ApiErrorState(this.error);
}

