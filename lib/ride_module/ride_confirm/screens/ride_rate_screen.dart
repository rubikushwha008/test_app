import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

import '../cubit/ride_confirm_cubit.dart';

class RideRateScreen extends StatefulWidget {
  final String deliveryBoy;
  final String bookingId;
  final String rideId;
  final bool isPickUp;
  final String type;

  const RideRateScreen(
      {super.key,
      required this.deliveryBoy,
      required this.bookingId,
      required this.rideId,
      required this.isPickUp,
      required this.type});

  @override
  State<RideRateScreen> createState() => _RideRateScreenState();
}

class _RideRateScreenState extends State<RideRateScreen> {
  double ratingGiven = 0.0;
  TextEditingController review = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () async {
        Navigator.popUntil(context, (route) => route.isFirst);
        return true;
      },
      child: Scaffold(
        backgroundColor: ApplicationColours.backgroundColor,
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          title: Row(
            children: [
              InkWell(
                onTap: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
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
              const Text('Rate your Rider',
                  style: TextStyle(
                      fontFamily: ApplicationFont.proximaNovaFontFamily,
                      color: ApplicationColours.darkColor,
                      fontSize: 16),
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
                  widget.type == 'cab'
                      ? 'assets/taxi_user/cab_rate.png'
                      : widget.type == 'pickdrop'
                          ? 'assets/taxi_user/pick_rate.png'
                          : PNGAssetsImages.ratePartner,
                ),
                const Text(
                  'Rate your Rider',
                  style: TextStyle(
                      fontFamily: ApplicationFont.proximaNovaFontFamily,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      height: 4),
                ),
                Container(
                  width: 58,
                  height: 7,
                  decoration: BoxDecoration(
                      color: ApplicationColours.mainColor,
                      borderRadius: BorderRadius.circular(12)),
                ),
                Text(
                  widget.deliveryBoy,
                  style: const TextStyle(
                      fontFamily: ApplicationFont.proximaNovaFontFamily,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      height: 2),
                ),
                const Text(
                  'LOVED IT',
                  style: TextStyle(
                      fontFamily: ApplicationFont.proximaNovaFontFamily,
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
                  style: TextStyle(
                      fontFamily: ApplicationFont.proximaNovaFontFamily,
                      fontSize: 16,
                      fontWeight: FontWeight.w500),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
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
                BlocListener<RideConfirmCubit, RideConfirmState>(
                  listener: (context, rateState) {
                    // TODO: implement listener
                    if (rateState.rideRateSuccess == true) {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    }
                  },
                  child: BlocBuilder<RideConfirmCubit, RideConfirmState>(
                    builder: (context, state) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 20),
                        child: MaterialButton(
                          onPressed: state.rideRateLoad
                              ? () {}
                              : () {
                                  // if (ratingGiven > 0) {
                                  context
                                      .read<RideConfirmCubit>()
                                      .submitRiderRating(
                                          widget.bookingId,
                                          ratingGiven,
                                          review.text,
                                          widget.isPickUp == true
                                              ? 'pickup_and_drop'
                                              : 'cab');
                                  // } else {
                                  //   Fluttertoast.showToast(
                                  //     msg: "Please give your feedback",
                                  //     backgroundColor: Colors.red,
                                  //     textColor: ApplicationColours.whiteColor,
                                  //     fontSize: 15,
                                  //   );
                                  // }
                                },
                          color: ApplicationColours.mainColor,
                          minWidth: double.infinity,
                          shape: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(6)),
                          height: 45,
                          child: Text(
                            state.rideRateLoad
                                ? 'Please wait..'
                                : 'Submit Feedback',
                            style: const TextStyle(
                                fontFamily:
                                    ApplicationFont.proximaNovaFontFamily,
                                color: ApplicationColours.whiteColor),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
