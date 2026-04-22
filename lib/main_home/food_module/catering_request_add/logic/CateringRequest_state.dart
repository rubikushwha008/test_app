part of 'CateringRequest_cubit.dart';

@immutable
abstract class CateringRequestSate {}

class CateringRequestInitial extends CateringRequestSate {}

class CateringRequestFound extends CateringRequestSate {}

class CateringRequestError extends CateringRequestSate {
  final String error;
  CateringRequestError(this.error);
}

class CateringRequestLoading extends CateringRequestSate {}
