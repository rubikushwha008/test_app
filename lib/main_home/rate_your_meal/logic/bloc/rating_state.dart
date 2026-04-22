part of 'rating_bloc.dart';

sealed class RatingState extends Equatable {
  const RatingState();

  @override
  List<Object> get props => [];
}

final class RatingInitial extends RatingState {}

final class RatingLoadingState extends RatingState {}

final class RatingSuccessState extends RatingState {}

final class RatingErrorState extends RatingState {}
