import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../widgets/common_text_widget.dart';
import '../../../../widgets/theme_elevated_button.dart';
import '../../../../widgets/theme_spinner.dart';
import '../../../../widgets/theme_toaste.dart';
import '../cubit/ride_confirm_cubit.dart';
import 'cancel_trip_widget.dart';

class MoreInfoWidget extends StatelessWidget {
  String? type;
  String? rideId;
  String? cancellationAmount;

  MoreInfoWidget({super.key, this.type, this.rideId, this.cancellationAmount});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      itemBuilder: (BuildContext context) {
        return [
          const PopupMenuItem<String>(
            height: 24,
            value: 'option1',
            child: Row(
              children: [
                Icon(
                  Icons.cancel,
                  color: ApplicationColours.darkColor,
                  size: 14,
                ),
                SizedBox(
                  width: 4,
                ),
                Text(
                  'Cancel Trip',
                  style: TextStyle(
                    fontFamily: ApplicationFont.proximaNovaFontFamily,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ];
      },
      shadowColor: ApplicationColours.darkColor,
      elevation: 1000,
      constraints: const BoxConstraints(maxHeight: 80, maxWidth: 142),
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide.none,
      ),
      position: PopupMenuPosition.under,
      onSelected: (String value) {
        print(value);
        switch (value) {
          case 'option1':
            print("herre");
            List<String> reason = [
              'I Changed my Mind',
              'Wrong Pickup Location',
              'Wrong Dropping Location',
              'High Budget',
              'I will book sometime',
              'Others',
            ];
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              enableDrag: false,
              backgroundColor: Colors.transparent,
              builder: (BuildContext context) {
                return SafeArea(
                  bottom: true,
                  child: StatefulBuilder(builder: (context, setState) {
                    return CancelTripSheet(
                        reason: reason,
                        type: type,
                        rideId: rideId,
                        cancellationAmount: cancellationAmount);
                  }),
                );
              },
            );

            break;
        }
      },
      child: Icon(
        Icons.more_vert,
        color: ApplicationColours.mainColor,
        size: 25,
      ),
    );
  }
}

class ChangePaymentMethod extends StatefulWidget {
  final void Function()? onTapOnClose;
  String walletAmount, paymentType;

  ChangePaymentMethod(
      {super.key,
      this.onTapOnClose,
      required this.walletAmount,
      required this.paymentType});

  @override
  State<ChangePaymentMethod> createState() => _ChangePaymentMethodState();
}

class _ChangePaymentMethodState extends State<ChangePaymentMethod> {
  String paymentMode = 'COD';

  @override
  void initState() {
    // TODO: implement initState
    context.read<RideConfirmCubit>().initalPaymentState();
    setState(() {
      paymentMode = widget.paymentType;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RideConfirmCubit, RideConfirmState>(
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
                                  .read<RideConfirmCubit>()
                                  .changePaymentMethod(
                                      rideId:
                                          confirmState.confirmRideDetails!.id,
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

class SafetyWidget extends StatelessWidget {
  const SafetyWidget({super.key});

  Future<void> _makePhoneCall(String phoneNumber) async {
    phoneNumber = phoneNumber.replaceAll(" ", "");

    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );

    await launchUrl(launchUri);
  }

  @override
  Widget build(BuildContext context) {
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
            child: BlocBuilder<RideConfirmCubit, RideConfirmState>(
              builder: (context, rideConfirmState) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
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
                              Center(
                                child: Row(
                                  children: [
                                    Image.asset(
                                      'assets/taxi_user/safety.png',
                                      height: 20,
                                      width: 20,
                                    ),
                                    5.pw,
                                    const CommonProximaNovaTextWidget(
                                      text: "Safety Toolkit",
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ],
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.pop(context);
                                },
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
                            ]),
                        10.ph,
                        GestureDetector(
                          onTap: () async {
                            if (rideConfirmState.sosLoad == false) {
                              context.read<RideConfirmCubit>().sendSos(
                                  rideConfirmState.confirmRideDetails!.bokingId,
                                  'sos');
                            }
                            Navigator.pop(context);
                          },
                          child: Padding(
                            padding:
                                const EdgeInsets.only(top: 8.0, bottom: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.message, size: 15),
                                    10.pw,
                                    const Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CommonProximaNovaTextWidget(
                                          text: "SOS Helpline",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        CommonProximaNovaTextWidget(
                                          text:
                                              "Text us 24/7 to report any safety issue",
                                          fontSize: 12,
                                          color: Colors.grey,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                rideConfirmState.sosType == 'sos' &&
                                        rideConfirmState.sosLoad == true
                                    ? const ThemeSpinner(
                                        color: Colors.black, size: 20)
                                    : Icon(Icons.arrow_forward_ios, size: 15)
                              ],
                            ),
                          ),
                        ),
                        const Divider(),
                        GestureDetector(
                          onTap: () async {
                            if (rideConfirmState.sosLoad == false) {
                              context.read<RideConfirmCubit>().sendSos(
                                  rideConfirmState.confirmRideDetails!.bokingId,
                                  'emergency');
                            }
                            Navigator.pop(context);
                          },
                          child: Padding(
                            padding:
                                const EdgeInsets.only(top: 8.0, bottom: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.message, size: 15),
                                    10.pw,
                                    const Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CommonProximaNovaTextWidget(
                                          text: "Emergency Contact",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        CommonProximaNovaTextWidget(
                                          text:
                                              "Let your dear one report any safety issue",
                                          fontSize: 12,
                                          color: Colors.grey,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                rideConfirmState.sosType == 'emergency' &&
                                        rideConfirmState.sosLoad == true
                                    ? const ThemeSpinner(
                                        color: Colors.black, size: 20)
                                    : const Icon(Icons.arrow_forward_ios,
                                        size: 15)
                              ],
                            ),
                          ),
                        ),
                        const Divider(),
                        GestureDetector(
                          onTap: () async {
                            await _makePhoneCall('112');
                          },
                          child: Padding(
                            padding:
                                const EdgeInsets.only(top: 8.0, bottom: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      'assets/taxi_user/police.png',
                                      height: 20,
                                      width: 20,
                                    ),
                                    10.pw,
                                    const Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CommonProximaNovaTextWidget(
                                          text: "Call 112",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        CommonProximaNovaTextWidget(
                                          text:
                                              "24/7 Police helpline. Use in case of emergency",
                                          fontSize: 12,
                                          color: Colors.grey,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Icon(Icons.arrow_forward_ios, size: 15)
                              ],
                            ),
                          ),
                        )
                      ]),
                );
              },
            )));
  }
}
