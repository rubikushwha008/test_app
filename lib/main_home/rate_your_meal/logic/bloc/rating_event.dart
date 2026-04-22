part of 'rating_bloc.dart';

abstract class RatingEvent extends Equatable {
  const RatingEvent();

  @override
  List<Object> get props => [];
}

class RatingSubmitEvent extends RatingEvent {
  const RatingSubmitEvent(
      {required this.delivery_person_feedback,
      required this.delivery_person_rating,
      required this.refID,
      required this.restaurant_feed_back,
      required this.restaurant_rating});
  final String refID;
  final String restaurant_feed_back;
  final String restaurant_rating;
  final String delivery_person_feedback;
  final String delivery_person_rating;
  @override
  List<Object> get props => [
        refID,
        restaurant_feed_back,
        restaurant_rating,
        delivery_person_feedback,
        delivery_person_rating
      ];
}
