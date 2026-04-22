import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import '../../../ride_module/ride_wait/widgets/cancel_reason_widget.dart';
import '../../../utility/constant/application_colours.dart';
import '../../../widgets/common_text_widget.dart';
import '../../../widgets/dotted_line_widget.dart';
import '../../../widgets/theme_elevated_button.dart';
import '../../../widgets/theme_spinner.dart';
import '../logic/pick_drop_details/pick_drop_confirm_ride/cubit/pick_drop_confirm_ride_cubit.dart';

class SucessDataScreen extends StatefulWidget {
  final bool? isPickAndDrop;
  final String rideId, message;

  const SucessDataScreen(
      {super.key,
      this.isPickAndDrop,
      required this.rideId,
      required this.message});

  @override
  State<SucessDataScreen> createState() => _SucessDataScreenState();
}

class _SucessDataScreenState extends State<SucessDataScreen> {
  @override
  void initState() {
    print("widget.rideId${widget.rideId}");
    context
        .read<PickDropConfirmRideCubit>()
        .fetchPickDropRideStatus(widget.rideId.toString(), payChange: '');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: BlocConsumer<PickDropConfirmRideCubit, PickDropConfirmRideState>(
            listener: (context, state) {
          if (state.cancelRideSuccess == true) {
            print("cancelRideSuccess");

            Navigator.popUntil(context, (route) => route.isFirst);
          }
        }, builder: (context, state) {
          if (state.addressSuccessLoad == true) {
            return Column(
              children: [
                SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.25,
                ),
                Image.asset('assets/pick_and_drop/sucess_tickpng.png',
                    height: 70, width: 70),
                const CommonProximaNovaTextWidget(
                  text: 'Trip Scheduled Successfully!',
                  color: ApplicationColours.blackColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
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
                CommonProximaNovaTextWidget(
                  text:
                      '${state.pickUPRideConfirmDataModel!.dateTime} -${state.pickUPRideConfirmDataModel!.vehicleName}',
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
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
                CommonProximaNovaTextWidget(
                  text: widget.message,
                  color: Colors.red,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(
                  height: 10,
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
                              state.pickUPRideConfirmDataModel!
                                  .cancellationAmount,
                              'pick_drop',
                              'schedule');
                          //Navigator.popUntil(context, (route) => route.isFirst);
                        },
                        child: const CommonProximaNovaTextWidget(
                            text: "Cancle Trip", color: Colors.black),
                      )),
                      10.pw,
                      Expanded(
                          child: ThemeElevatedButton(
                        buttonName: "Continue",
                        height: 42,
                        onPressed: () {
                          Navigator.popUntil(context, (route) => route.isFirst);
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
        }),
      ),
    );
  }
}
