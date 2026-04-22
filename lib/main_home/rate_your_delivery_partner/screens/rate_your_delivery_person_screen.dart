import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:willcartfood/main_home/food_module/food_bottom_bar/bottom_bar/food_bottom_sscreen.dart';
import 'package:willcartfood/main_home/rate_your_meal/logic/bloc/rating_bloc.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

import '../../../main_home_bottom_bar/screens/main_home_bottom_bar.dart';

class RateYourDeliveryPersonScreen extends StatefulWidget {
  final String refID;
  final bool directNav;
  final String delivery_boy;
  final String restaurant_rating;
  final String restaurant_feed_back;
  const RateYourDeliveryPersonScreen(
      {super.key,
      required this.refID,
      required this.restaurant_rating,
      required this.restaurant_feed_back,
      required this.delivery_boy,
      this.directNav = false});

  @override
  State<RateYourDeliveryPersonScreen> createState() =>
      _RateYourDeliveryPersonScreenState();
}

class _RateYourDeliveryPersonScreenState
    extends State<RateYourDeliveryPersonScreen> {
  double ratingGiven = 0.0;
  TextEditingController review = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RatingBloc, RatingState>(
      listener: (context, state) {
        if (state is RatingSuccessState) {
          print("del review success state ${widget.directNav}");

          if (widget.directNav == true) {
            print('screen poping');
            Navigator.of(context).popUntil((route) => route.isFirst);
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => const MainHomeBottomBarScreen(),
              ),
              (route) => false,
            );
            // Navigator.of(context).popUntil((route) => route.isFirst);
          } else {
            print('screen poping-2');
            Navigator.of(context).popUntil((route) => route.isFirst);
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => const MainHomeBottomBarScreen(),
              ),
              (route) => false,
            );
            // Navigator.of(context).popUntil((route) => route.isFirst);
          }
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: ApplicationColours.backgroundColor,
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
                const Text('Rate your Delivery Boy',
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
                  10.ph,
                  Image.asset(
                    PNGAssetsImages.ratePartner,
                  ),
                  const Text(
                    'Rate your Delivery Boy',
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w500, height: 4),
                  ),
                  Container(
                    width: 58,
                    height: 7,
                    decoration: BoxDecoration(
                        color: ApplicationColours.mainColor,
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  Text(
                    widget.delivery_boy,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        height: 2,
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
                      // onChanged: (val) {
                      //   setState(() {
                      //     review.text = val;
                      //   });
                      // },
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
                            if (ratingGiven > 0 || review.text != "") {
                              context.read<RatingBloc>().add(RatingSubmitEvent(
                                  delivery_person_feedback: review.text,
                                  delivery_person_rating:
                                      ratingGiven.toString(),
                                  refID: widget.refID,
                                  restaurant_feed_back:
                                      widget.restaurant_feed_back,
                                  restaurant_rating: widget.restaurant_rating));
                            } else {
                              Fluttertoast.showToast(
                                msg: "Please give your feedback",
                                backgroundColor: Colors.red,
                                textColor: ApplicationColours.whiteColor,
                                fontSize: 15,
                              );
                            }
                          },
                          color: ApplicationColours.mainColor,
                          minWidth: double.infinity,
                          shape: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(6)),
                          height: 45,
                          child: const Text(
                            'Submit Feedback',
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
}
