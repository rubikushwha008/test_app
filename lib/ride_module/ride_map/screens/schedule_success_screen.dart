import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/dotted_line_widget.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

import '../../../main_home/food_module/common_food/Widgets/network_image.dart';
import '../../../main_home/my_orders/screens/my_orders_screen.dart';
import '../../ride_confirm/cubit/ride_confirm_cubit.dart';
import '../../ride_wait/widgets/cancel_reason_widget.dart';

class ScheduleMapSuccessScreen extends StatefulWidget {
  final String rideId, message;

  const ScheduleMapSuccessScreen(
      {super.key, required this.rideId, required this.message});

  @override
  State<ScheduleMapSuccessScreen> createState() =>
      _ScheduleMapSuccessScreenState();
}

class _ScheduleMapSuccessScreenState extends State<ScheduleMapSuccessScreen> {
  @override
  void initState() {
    // TODO: implement initState
    context
        .read<RideConfirmCubit>()
        .fetchRideStatus(widget.rideId, payChange: '');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // ignore: deprecated_member_use
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: BlocConsumer<RideConfirmCubit, RideConfirmState>(
          listener: (context, state) {
            if (state.cancelRideSuccess == true) {
              Navigator.popUntil(context, (route) => route.isFirst);
            }
          },
          builder: (context, confirmState) {
            if (confirmState.addressSuccessLoad == true) {
              return Column(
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
                    text: 'Trip Scheduled Successfully!',
                    color: ApplicationColours.blackColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  CustomPaint(
                    painter: DottedLinePainter(),
                    child: const SizedBox(
                      width: double.infinity,
                      height: 1,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      NetworkImageWidget(
                        image: confirmState.confirmRideDetails!.vehicleImage,
                        height: 24,
                        width: 39.4,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      CommonProximaNovaTextWidget(
                        text:
                            '${confirmState.confirmRideDetails!.pickupDate} ,${confirmState.confirmRideDetails!.pickupTime}-${confirmState.confirmRideDetails!.vehicleName}',
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  CustomPaint(
                    painter: DottedLinePainter(),
                    child: const SizedBox(
                      width: double.infinity,
                      height: 1,
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CommonProximaNovaTextWidget(
                      text: widget.message,
                      color: Colors.red,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Row(
                      children: [
                        Expanded(
                            child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            shadowColor: Colors.transparent,
                            minimumSize: const Size.fromHeight(42),
                            side: const BorderSide(
                                width: 1, // the thickness
                                color: Colors.black // the color of the border
                                ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ), // NEW
                          ),
                          onPressed: () {
                            cancelRideAsk(
                                context,
                                widget.rideId,
                                confirmState
                                    .confirmRideDetails!.cancellationAmount,
                                'cab',
                                '');
                          },
                          child: const CommonProximaNovaTextWidget(
                              text: "Cancle Trip", color: Colors.black),
                        )),
                        10.pw,
                        Expanded(
                            child: ThemeElevatedButton(
                          buttonName: "View Trips",
                          height: 42,
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const MyOrdersScreen()));
                          },
                        ))
                      ],
                    ),
                  ),
                  const Spacer(),
                  Image.asset('assets/pick_and_drop/sucess_gif.png'),
                ],
              );
            }
            return const Center(
              child: ThemeSpinner(),
            );
          },
        ),
      ),
    );
  }
}
