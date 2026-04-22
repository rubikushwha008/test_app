// ignore_for_file: must_be_immutable
part of 'CareerView_cubit.dart';

@immutable
abstract class CareerViewState {}

class CareerViewInitial extends CareerViewState {}

class CareerViewLoadingStates extends CareerViewState {}

class CareerViewLoadedState extends CareerViewState {
  late CareerView careerView;
  CareerViewLoadedState(this.careerView);
}

class CareerViewErrorState extends CareerViewState {
  final String error;
  CareerViewErrorState(this.error);
}

class CareerViewFileUploadLoading extends CareerViewState {}
