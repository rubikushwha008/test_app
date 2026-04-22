import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

import '../../../../../utility/constant/application_colours.dart';
import '../../../../../widgets/common_text_widget.dart';
import '../../../../../widgets/theme_elevated_button.dart';
import '../../../../../widgets/theme_toaste.dart';
import '../logic/pick_drop_details/pick_drop_confirm_ride/cubit/pick_drop_confirm_ride_cubit.dart';

class ChangePickPaymentMethod extends StatefulWidget {
  final void Function()? onTapOnClose;
  String walletAmount, paymentType;

  ChangePickPaymentMethod(
      {super.key,
      this.onTapOnClose,
      required this.walletAmount,
      required this.paymentType});

  @override
  State<ChangePickPaymentMethod> createState() =>
      _ChangePickPaymentMethodState();
}

class _ChangePickPaymentMethodState extends State<ChangePickPaymentMethod> {
  String paymentMode = 'COD';

  @override
  void initState() {
    // TODO: implement initState
    context.read<PickDropConfirmRideCubit>().initalPaymentState();
    setState(() {
      paymentMode = widget.paymentType;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PickDropConfirmRideCubit, PickDropConfirmRideState>(
      listener: (context, confirmState) {
        if (confirmState.paymentSuccess == true) {
          Navigator.pop(context);
        }
      },
      builder: (context, confirmState) {
        // paymentMode = confirmState.confirmRideDetails!.paymentMode;
        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.0),
                topRight: Radius.circular(16.0),
              ),
            ),
            child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  10.ph,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(
                        height: 15,
                        width: 15,
                      ),
                      const Center(
                        child: CommonProximaNovaTextWidget(
                          text: "Set Your Payment Mode",
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      InkWell(
                        onTap: widget.onTapOnClose,
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x19000000),
                                blurRadius: 3,
                                offset: Offset(0, 0),
                                spreadRadius: 1,
                              )
                            ],
                          ),
                          height: 30,
                          width: 30,
                          child: const Icon(
                            Icons.close,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                  15.ph,
                  Row(
                    children: [
                      Radio(
                        value: 'COD',
                        groupValue: paymentMode,
                        onChanged: (value) {
                          setState(() {
                            paymentMode = "COD";
                          });
                        },
                      ),
                      const CommonProximaNovaTextWidget(
                        text: 'COD',
                        color: ApplicationColours.blackColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Radio(
                        value: 'Wallet',
                        groupValue: paymentMode,
                        onChanged: (value) {
                          if (double.parse(widget.walletAmount
                                  .toString()
                                  .replaceAll(',', '')) >
                              0) {
                            setState(() {
                              paymentMode = "Wallet";
                            });
                          } else {
                            setState(() {
                              paymentMode = "COD";
                            });
                            ThemeToast.errorToast(
                                "Your wallet didn't have sufficient amount !");
                          }
                        },
                      ),
                      const CommonProximaNovaTextWidget(
                        text: 'WALLET',
                        color: ApplicationColours.blackColor,
                        fontWeight: FontWeight.w700,
                      ),
                      const Spacer(),
                      CommonProximaNovaTextWidget(
                        text: '₹ ${widget.walletAmount}',
                        color: ApplicationColours.blackColor,
                        fontWeight: FontWeight.w700,
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                    ],
                  ),
                  const Row(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12.0, vertical: 10),
                    child: confirmState.paymentLoad == false
                        ? ThemeElevatedButton(
                            buttonName: "Set Payment Mode",
                            height: 42,
                            onPressed: () {
                              if (paymentMode == "Wallet") {
                                if (double.parse(widget.walletAmount
                                        .toString()
                                        .replaceAll(',', '')) ==
                                    0) {
                                  setState(() {
                                    paymentMode = "COD";
                                  });

                                  ThemeToast.errorToast(
                                      "Your wallet didn't have sufficient amount !");
                                }
                              }
                              context
                                  .read<PickDropConfirmRideCubit>()
                                  .changePaymentMethod(
                                      rideId: confirmState
                                          .pickUPRideConfirmDataModel!.id,
                                      paymentMode: paymentMode,
                                      appFrom: 'paychange');
                            },
                          )
                        : MaterialButton(
                            onPressed: () {},
                            height: 50,
                            minWidth: double.infinity,
                            color: ApplicationColours.mainColor,
                            shape: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5),
                                borderSide: BorderSide.none),
                            child: const SizedBox(
                                height: 12,
                                width: 12,
                                child: CircularProgressIndicator(
                                    color: Colors.white, strokeWidth: 2))),
                  ),
                ]),
          ),
        );
      },
    );
  }
}
