import 'package:flutter/material.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';

import '../../ride_confirm/screens/ride_rate_screen.dart';

class RideSuccessScreen extends StatefulWidget {
  final String deliveryBoy;
  final String bookingId;
  final String rideId;
  final bool isPickUp;
  final String type;
  const RideSuccessScreen(
      {super.key,
      required this.deliveryBoy,
      required this.bookingId,
      required this.rideId,
      required this.isPickUp,
      required this.type});

  static const routeName = 'rideSuccessScreen';

  @override
  State<RideSuccessScreen> createState() => _RideSuccessScreenState();
}

class _RideSuccessScreenState extends State<RideSuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.25,
              ),
              Image.asset('assets/pick_and_drop/sucess_tickpng.png',
                  height: 90, width: 90),
              const SizedBox(
                height: 10,
              ),
              const CommonProximaNovaTextWidget(
                text: 'Trip has been Completed',
                color: ApplicationColours.blackColor,
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
              const SizedBox(
                height: 15,
              ),
              const CommonProximaNovaTextWidget(
                text:
                    "Your Feedback will help to improve driving experience better",
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w400,
                textAlign: TextAlign.center,
              ),
              const SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    Expanded(
                        child: ThemeElevatedButton(
                      buttonName: "Rate Trip",
                      height: 42,
                      width: 165,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RideRateScreen(
                                deliveryBoy: widget.deliveryBoy,
                                bookingId: widget.bookingId,
                                rideId: widget.rideId,
                                isPickUp: widget.isPickUp,
                                type: widget.type),
                          ),
                        );
                      },
                    ))
                  ],
                ),
              ),
              const Spacer(),
              Image.asset('assets/pick_and_drop/sucess_gif.png'),
            ],
          ),
        ),
      ),
    );
  }
}
