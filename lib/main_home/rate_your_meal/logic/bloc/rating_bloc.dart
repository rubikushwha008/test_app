import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';

import '../../repository/rating_repo.dart';

part 'rating_event.dart';
part 'rating_state.dart';

class RatingBloc extends Bloc<RatingEvent, RatingState> {
  RatingScreenRespository ratingRepo;
  RatingBloc({required this.ratingRepo}) : super(RatingInitial()) {
    on<RatingEvent>((event, emit) async {
      if (event is RatingSubmitEvent) {
        try {
          emit(RatingLoadingState());
          final Response = await ratingRepo.RatingRepo(
              refID: event.refID,
              restaurant_feed_back: event.restaurant_feed_back,
              restaurant_rating: event.restaurant_rating,
              delivery_person_feedback: event.delivery_person_feedback,
              delivery_person_rating: event.delivery_person_rating);
          Fluttertoast.showToast(
            msg: Response,
            backgroundColor: ApplicationColours.mainColor,
            textColor: ApplicationColours.whiteColor,
            fontSize: 15,
          );
          emit(RatingSuccessState());
        } catch (e) {
          emit(RatingErrorState());
          Fluttertoast.showToast(
            msg: "Something went wrong, Please try submitting again",
            backgroundColor: Colors.red,
            textColor: ApplicationColours.whiteColor,
            fontSize: 15,
          );

          print(e);
        }
      }

      // TODO: implement event handler
    });
  }
}
