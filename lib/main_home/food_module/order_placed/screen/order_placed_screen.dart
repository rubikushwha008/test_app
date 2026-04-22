import 'dart:async';
import 'dart:math';

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/cms_data_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_bottom_bar/bottom_bar/food_bottom_sscreen.dart';
import 'package:willcartfood/main_home/food_module/get_cart/cart_hold_values.dart';
import 'package:willcartfood/main_home/food_module/order_placed/logic/order_placed/OrderPlaced_cubit.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/dotted_line_widget.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';

import '../../../../main_home_bottom_bar/screens/main_home_bottom_bar.dart';

class OrderPlacedScreen extends StatefulWidget {
  final Map paymentPayModel;
  const OrderPlacedScreen({super.key, required this.paymentPayModel});
  @override
  State<OrderPlacedScreen> createState() => _OrderPlacedScreenState();
}

class _OrderPlacedScreenState extends State<OrderPlacedScreen> {
  late ConfettiController _confettiController;
  double _sliderValue = 0.0;
  int _durationInSeconds = 60;
  final int _elapsedSeconds = 0;
  Timer? _timer;
  int stopTimer = 0;
  bool? hideCancelButton = false;

  @override
  void initState() {
    super.initState();
    startTimer();
    print("order placed screen");
    CartTempHoldValues.cookingRequests = '';
    CartTempHoldValues.appliedCoupon = '';
    CartTempHoldValues.appliedDeliveryType = '';
    CartTempHoldValues.appliedSmileAmount = '';
    CartTempHoldValues.appliedCustomerAddressId = '';
    CartTempHoldValues.appliedTipAmount = "";
    CartTempHoldValues.deliveryInstructions = [];
    CartTempHoldValues.appliedDeliveryType = "";
    _confettiController =
        ConfettiController(duration: const Duration(milliseconds: 1000));
    _confettiController.play();
  }

  void startTimer() {
    print("duration in seconds: ${CartTempHoldValues.cancellationDuration}");
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(oneSec, (Timer timer) {
      if (_durationInSeconds == 0) {
        setState(() {
          hideCancelButton = true;
        });
        timer.cancel();
      } else {
        setState(() {
          _sliderValue = 1 - (_durationInSeconds / 60);
          _durationInSeconds--;
        });
      }
    });
    // _durationInSeconds = (CartTempHoldValues.cancellationDuration * 60);

    // _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
    //   if (mounted) {
    //     setState(() {
    //       if (_elapsedSeconds < _durationInSeconds) {
    //         _elapsedSeconds++;
    //         _sliderValue = _elapsedSeconds / _durationInSeconds;
    //       } else {
    //         setState(() {
    //           hideCancelButton = true;
    //         });
    //         _timer?.cancel();
    //       }
    //     });
    //   }
    //   print("timer after order placed: $_elapsedSeconds");
    //   if (_elapsedSeconds == 5 && stopTimer == 0) {
    //     _timer?.cancel();
    //     // GoRouter.of(context).pushNamed(
    //     //   FoodBottomBar.routeName,
    //     // );
    //   } else if (_elapsedSeconds > 5 && stopTimer == 2) {
    //     _timer?.cancel();
    //     // GoRouter.of(context).pushNamed(
    //     //   FoodBottomBar.routeName,
    //     // );
    //   }
    // });
  }

  @override
  void dispose() {
    _timer!.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //  Map args = ModalRoute.of(context)?.settings.arguments as Map;
    print("payment done............... payments screen entered");

    return Scaffold(
      body: PopScope(
        canPop: false,
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/home_page/Group 867.png',
                  height: 90,
                  width: 90,
                ),
                18.ph,
                const Text(
                  'Order Placed Successfully',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 22,
                    fontFamily: 'Manrope',
                    fontWeight: FontWeight.w800,
                  ),
                ),
                6.ph,
                11.ph,
                CustomPaint(
                  painter: DottedLinePainter(),
                  child: const SizedBox(
                    width: double.infinity,
                    height: 1.0,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      backgroundColor: const Color(0xFFE9FFD7),
                      radius: 18,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset(
                            'assets/home_page/Restaurant will be accepting soon.png'),
                      ),
                    ),
                    6.pw,
                    const Text(
                      'Restaurant will be accepting soon',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontFamily: 'Manrope',
                        fontWeight: FontWeight.w400,
                      ),
                    )
                  ],
                ),
                2.ph,
                CustomPaint(
                  painter: DottedLinePainter(),
                  child: const SizedBox(
                    width: double.infinity,
                    height: 1.0,
                  ),
                ),
                17.ph,
                Align(
                  child: ConfettiWidget(
                    confettiController: _confettiController,
                    blastDirection: pi / 2,
                    emissionFrequency: 0.2,
                    numberOfParticles: 5,
                    blastDirectionality: BlastDirectionality.explosive,
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Note: ',
                          style: TextStyle(
                            color: ApplicationColours.mainColor,
                            fontSize: 10,
                            fontFamily: ApplicationFont.manropeFontFamily,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        WidgetSpan(
                          child: BlocBuilder<CmsDataCubit, CmsDataState>(
                            builder: (context, cmsDataState) {
                              if (cmsDataState.cancelDataLoading) {
                                return Column(
                                  children: [
                                    buildSimmer1(
                                        width: double.infinity, height: 50),
                                    6.ph,
                                    buildSimmer1(
                                        width: double.infinity, height: 30),
                                  ],
                                );
                              } else if (cmsDataState.cancelerror != null) {
                                return CommonProximaNovaTextWidget(
                                    text: cmsDataState.cancelerror!);
                              } else {
                                if (cmsDataState.cancelPolicyResponseModel !=
                                    null) {
                                  final cmsdata = cmsDataState
                                      .cancelPolicyResponseModel!.page;
                                  CartTempHoldValues.cancellationDuration =
                                      int.parse(cmsdata.duration);
                                  return Text(
                                      'If a cancellation is made within ${cmsdata.duration} minute without the vendor accepting, a 100% refund will be issued. No refund will be given for cancellations made after ${cmsdata.duration} minute',
                                      style: const TextStyle(
                                        color: ApplicationColours.darkColor,
                                        fontSize: 10,
                                        fontFamily:
                                            ApplicationFont.manropeFontFamily,
                                        fontWeight: FontWeight.w400,
                                      ));
                                } else {
                                  return const Text("Something Went Wrong!");
                                }
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Text('$_durationInSeconds seconds remaining'),
                hideCancelButton == false
                    ? Slider(
                        value: _sliderValue,
                        onChanged: (value) {
                          print(value);
                          if (value == 59) {
                            setState(() {
                              hideCancelButton = false;
                            });
                            _timer?.cancel();
                          }
                        },
                        activeColor: Colors.red,
                        inactiveColor: const Color(0xFFB6B6B6),
                        thumbColor: Colors.red,
                        secondaryActiveColor: Colors.red,
                        overlayColor: MaterialStateColor.resolveWith(
                            (states) => const Color(0xFF010201)),
                        min: 0.0,
                        max: 1.0,
                        // divisions: _durationInSeconds > 0 ? _durationInSeconds : null,
                      )
                    : const SizedBox.shrink(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    children: [
                      hideCancelButton == false
                          ? Expanded(
                              child: OutlinedButton(
                                child: Text(
                                  'Cancel Order',
                                  style: TextStyle(
                                    color: ApplicationColours.mainColor,
                                    fontSize: 14,
                                    fontFamily:
                                        ApplicationFont.manropeFontFamily,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                onPressed: () {
                                  setState(() {
                                    stopTimer = 1;
                                  });
                                  cancelOrderAsk(context,
                                      widget.paymentPayModel['ref_id']);
                                },
                              ),
                            )
                          : const SizedBox.shrink(),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: MaterialButton(
                          onPressed: () {
                            _timer?.cancel();
                            Navigator.of(context)
                                .popUntil((route) => route.isFirst);
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const MainHomeBottomBarScreen(),
                              ),
                              (route) => false,
                            );
                          },
                          minWidth: double.infinity,
                          color: ApplicationColours.mainColor,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6)),
                          child: const Text(
                            'Go Home',
                            style: TextStyle(
                              color: ApplicationColours.whiteColor,
                              fontSize: 14,
                              fontFamily: ApplicationFont.manropeFontFamily,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<dynamic> cancelOrderAsk(BuildContext context, refId) {
    // Timer t = startTimer();
    // print(t);
    // t.cancel();
    return showModalBottomSheet(
      enableDrag: false,
      isDismissible: false,
      backgroundColor: const Color(0xFFF1F0F5),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      context: context,
      builder: (context) {
        return SizedBox(
          height: 177,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                    child: InkWell(
                      onTap: () {
                        _timer?.cancel();
                        startTimer();
                        Navigator.pop(context);
                      },
                      child: const Icon(
                        Icons.close,
                        size: 20,
                        color: Colors.red,
                      ),
                    )),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 18),
                child: Text(
                  'Are you sure you want to cancel\nthe order?',
                  style: TextStyle(
                    color: ApplicationColours.blackColor,
                    fontSize: 20,
                    fontFamily: ApplicationFont.manropeFontFamily,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        child: Text(
                          "Cancel Order",
                          style: TextStyle(
                            color: ApplicationColours.mainColor,
                            fontSize: 16,
                            fontFamily: ApplicationFont.manropeFontFamily,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                          cancelOrder(context, refId);
                        },
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: MaterialButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        minWidth: double.infinity,
                        color: ApplicationColours.mainColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6)),
                        child: const Text(
                          'Don\'t Cancel',
                          style: TextStyle(
                            color: ApplicationColours.whiteColor,
                            fontSize: 14,
                            fontFamily: ApplicationFont.manropeFontFamily,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Future<dynamic> cancelOrder(BuildContext context, refId) {
    TextEditingController cancelReason = TextEditingController();
    List<String> reason = [
      'I Changed my Mind',
      'The Rate is too Heavy',
      'My Issue has been resolved',
      'I found another restuarant',
      'I want another order',
    ];
    final ValueNotifier<int> selectedRadio = ValueNotifier<int>(0);
    return showModalBottomSheet(
      enableDrag: false,
      backgroundColor: const Color(0xFFF1F0F5),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      context: context,
      builder: (context) {
        return SizedBox(
          height: 371,
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                    left: 15, right: 15, top: 15, bottom: 13),
                child: Row(
                  children: [
                    Text(
                      'Cancel Order',
                      style: TextStyle(
                        color: ApplicationColours.mainColor,
                        fontSize: 20,
                        fontFamily: ApplicationFont.manropeFontFamily,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 25,
                        height: 25,
                        decoration: const ShapeDecoration(
                          color: Colors.white,
                          shape: OvalBorder(),
                          shadows: [
                            BoxShadow(
                              color: Color(0x3F000000),
                              blurRadius: 4,
                              offset: Offset(0, 0),
                              spreadRadius: 0,
                            )
                          ],
                        ),
                        child: const Icon(
                          Icons.close,
                          size: 18,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              CustomPaint(
                painter: DottedLinePainter(),
                child: const SizedBox(
                  width: double.infinity,
                  height: 1,
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(top: 7, left: 15),
                child: Text(
                  'Reason for Cancellation',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontFamily: ApplicationFont.manropeFontFamily,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              5.ph,
              ListView.builder(
                itemCount: reason.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return SizedBox(
                    height: 38,
                    child: Row(
                      children: [
                        ValueListenableBuilder<int>(
                          valueListenable: selectedRadio,
                          builder: (context, selectedValue, _) {
                            cancelReason.text = reason[index];
                            return Radio<int>(
                              value: index,
                              groupValue: selectedValue,
                              onChanged: (int? newValue) {
                                selectedRadio.value = newValue!;
                                print(selectedRadio.value);
                                print(reason[selectedRadio.value]);
                              },
                            );
                          },
                        ),
                        Text(
                          reason[index],
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: ApplicationFont.manropeFontFamily,
                            fontWeight: FontWeight.w400,
                          ),
                        )
                      ],
                    ),
                  );
                },
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 21, vertical: 15),
                child: Text(
                  'Note: Delivery partner fee cannot be return ',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 10,
                    fontFamily: ApplicationFont.manropeFontFamily,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: BlocListener<OrderPlacedCubit, OrderPlacedState>(
                  listener: (context, state) {
                    print(state);
                    if (state is OrderPlacedError) {
                      print("muralii...");

                      Fluttertoast.showToast(
                          msg: state.error.toString(),
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                          timeInSecForIosWeb: 1,
                          backgroundColor: Colors.red,
                          textColor: Colors.white,
                          fontSize: 16.0);
                      Navigator.pop(context);
                      // FlutterToast.show(context, state.error);
                    }
                    if (state is OrderPlacedFound) {
                      print("muralii...");
                      Fluttertoast.showToast(
                          msg: state.message.toString(),
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                          timeInSecForIosWeb: 1,
                          backgroundColor: Colors.red,
                          textColor: Colors.white,
                          fontSize: 16.0);
                      _timer?.cancel();

                      if (state.message == "Your order has been cancelled") {
                        Navigator.pop(context);
                        Navigator.of(context)
                            .popUntil((route) => route.isFirst);
                      }

                      print("Hello Boss");
                    }
                    // TODO: implement listener
                  },
                  child: BlocBuilder<OrderPlacedCubit, OrderPlacedState>(
                    builder: (context, state) {
                      if (state is OrderPlacedLoading) {
                        return MaterialButton(
                            elevation: 0,
                            onPressed: () {},
                            color: ApplicationColours.mainColor,
                            minWidth: double.infinity,
                            height: 43,
                            shape: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide.none,
                            ),
                            child: const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                  color: Colors.white, strokeWidth: 2),
                            ));
                      } else {
                        return MaterialButton(
                            onPressed: () {
                              print('object');
                              print(refId);
                              print(reason[selectedRadio.value]);

                              if (hideCancelButton == true) {
                                Fluttertoast.showToast(
                                    msg: "Order cancellation time out! ",
                                    toastLength: Toast.LENGTH_SHORT,
                                    gravity: ToastGravity.BOTTOM,
                                    timeInSecForIosWeb: 1,
                                    backgroundColor: Colors.black,
                                    textColor: Colors.white,
                                    fontSize: 12.0);
                                Navigator.pop(context);
                              } else {
                                print("cancell reason submitted");
                                final bloc =
                                    BlocProvider.of<OrderPlacedCubit>(context);
                                bloc.cancelOrder(
                                    refId: refId.toString(),
                                    reason:
                                        reason[selectedRadio.value].toString());
                              }
                            },
                            color: ApplicationColours.mainColor,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6)),
                            minWidth: double.infinity,
                            height: 45,
                            child: const Text(
                              'SUBMIT',
                              style: TextStyle(
                                color: ApplicationColours.whiteColor,
                                fontSize: 16,
                                fontFamily: ApplicationFont.manropeFontFamily,
                                fontWeight: FontWeight.w600,
                              ),
                            ));
                      }
                    },
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
