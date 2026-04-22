import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:willcartfood/main_home/rate_your_delivery_partner/screens/rate_your_delivery_person_screen.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

import '../logic/bloc/rating_bloc.dart';

class RateYorMealScreen extends StatefulWidget {
  final String restaurantName, refID, selfpickOrder, delivery_boy;

  const RateYorMealScreen(
      {super.key,
      required this.restaurantName,
      required this.refID,
      required this.delivery_boy,
      required this.selfpickOrder});

  @override
  State<RateYorMealScreen> createState() => _RateYorMealScreenState();
}

class _RateYorMealScreenState extends State<RateYorMealScreen> {
  TextEditingController review = TextEditingController();
  double ratingGiven = 0.0;
  String reviewText = '';
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RatingBloc, RatingState>(
      listener: (context, state) {
        if (state is RatingSuccessState) {
          if (widget.selfpickOrder == "no") {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => RateYourDeliveryPersonScreen(
                          refID: widget.refID,
                          restaurant_feed_back: review.text,
                          delivery_boy: widget.delivery_boy,
                          restaurant_rating: ratingGiven.toString(),
                        )));
          } else {
            Navigator.pop(context, "true");
          }
        }
        // TODO: implement listener
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: ApplicationColours.whiteColor,
          appBar: AppBar(
            backgroundColor: ApplicationColours.backColor,
            automaticallyImplyLeading: false,
            shape: const OutlineInputBorder(
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25)),
                borderSide: BorderSide.none),
            title: Row(
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        color: const Color(0xffECECEC),
                        borderRadius: BorderRadius.circular(6)),
                    margin:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    height: 30,
                    width: 30,
                    child: const Icon(
                      Icons.chevron_left,
                      color: ApplicationColours.darkColor,
                    ),
                  ),
                ),
                const Text('Rate Your Meal',
                    style: TextStyle(
                        color: ApplicationColours.darkColor, fontSize: 16),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ],
            ),
            elevation: 0,
          ),
          body: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  Image.asset(
                    PNGAssetsImages.rateMeal,
                  ),
                  const Text(
                    'Rate Your Meal',
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w500, height: 3),
                  ),
                  Container(
                    width: 58,
                    height: 7,
                    decoration: BoxDecoration(
                        color: ApplicationColours.mainColor,
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  Text(
                    widget.restaurantName,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        height: 1.9,
                        color: ApplicationColours.headingColor),
                  ),
                  const Text(
                    'LOVED IT',
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        height: 1.5,
                        color: Color(0xff555555)),
                  ),
                  RatingBar.builder(
                    initialRating: ratingGiven,
                    minRating: 1,
                    direction: Axis.horizontal,
                    allowHalfRating: true,
                    itemCount: 5,
                    itemSize: 40,
                    itemPadding: const EdgeInsets.symmetric(horizontal: 0.0),
                    itemBuilder: (context, _) => const Icon(
                      Icons.star,
                      color: Color(0xffFF961E),
                    ),
                    onRatingUpdate: (rating) {
                      // Handle when the user updates the rating
                      print("New Rating: $rating");
                      ratingGiven = rating;
                      print(ratingGiven.toString());
                    },
                  ),
                  const Padding(
                    padding: EdgeInsets.only(top: 10, bottom: 8),
                    child: Divider(
                      color: Color(0xffF8F8F8),
                      thickness: 5,
                    ),
                  ),
                  const Text(
                    'Add a Review',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 20),
                    child: TextFormField(
                      controller: review,
                      decoration: InputDecoration(
                        hintText: 'Tell us What you Loved.....',
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(9),
                            borderSide: BorderSide.none),
                      ),
                      maxLines: 7,
                      minLines: 5,
                    ),
                  ),
                  BlocBuilder<RatingBloc, RatingState>(
                    builder: (context, state) {
                      if (state is RatingLoadingState) {
                        return const ThemeSpinner();
                      }
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 20),
                        child: MaterialButton(
                          onPressed: () {
                            print("rating");
                            print(ratingGiven);
                            print("review");
                            print(reviewText);

                            if (ratingGiven > 0 || review.text != "") {
                              context.read<RatingBloc>().add(RatingSubmitEvent(
                                  delivery_person_feedback: "",
                                  delivery_person_rating: "",
                                  refID: widget.refID,
                                  restaurant_feed_back: review.text,
                                  restaurant_rating: ratingGiven.toString()));
                            } else {
                              Fluttertoast.showToast(
                                msg: "Please give your feedback",
                                backgroundColor: Colors.red,
                                textColor: ApplicationColours.whiteColor,
                                fontSize: 15,
                              );
                            }
                            return;
                          },
                          color: ApplicationColours.mainColor,
                          minWidth: double.infinity,
                          shape: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(6)),
                          height: 45,
                          child: const Text(
                            'Submit Feedback..',
                            style:
                                TextStyle(color: ApplicationColours.whiteColor),
                          ),
                        ),
                      );
                    },
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  List<Object?> get props =>
      [widget.restaurantName, widget.refID, widget.selfpickOrder];
}
