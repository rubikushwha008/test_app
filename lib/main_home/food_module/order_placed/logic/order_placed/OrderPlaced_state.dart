part of 'OrderPlaced_cubit.dart';

@immutable
// abstract class  OrderPlacedState {}

// class  OrderPlacedInitial extends  OrderPlacedState {}

// class  OrderPlacedDataFound extends  OrderPlacedState {

// }
// class  OrderPlacedError extends  OrderPlacedState {
//  final String error;
//   OrderPlacedError(this.error);

// }

// class  OrderPlacedLoading   extends  OrderPlacedState {}
// class VerifyLoading   extends  OrderPlacedState {}
// class VerifyFound   extends  OrderPlacedState {}

abstract class OrderPlacedState {}

class OrderPlacedInitial extends OrderPlacedState {}

class OrderPlacedFound extends OrderPlacedState {
  final String message;
  OrderPlacedFound(this.message);
}

class OrderPlacedError extends OrderPlacedState {
  final String error;
  OrderPlacedError(this.error);
}

class OrderPlacedLoading extends OrderPlacedState {}
