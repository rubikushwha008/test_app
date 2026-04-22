part of 'quntyUpdate_cubit.dart';

@immutable
abstract class quntyUpdateSate {}

class quntyUpdateInitial extends quntyUpdateSate {}

class quntyUpdateFound extends quntyUpdateSate {}

class quntyUpdateError extends quntyUpdateSate {
  final String error;
  quntyUpdateError(this.error);
}

class quntyUpdateLoading extends quntyUpdateSate {}
