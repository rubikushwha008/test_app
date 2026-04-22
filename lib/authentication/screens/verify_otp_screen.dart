// ignore_for_file: use_build_context_synchronously

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:willcartfood/authentication/logic/login_bloc.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/featch_profile_data_cubit.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/widgets/cart_data_widget.dart';
import 'package:willcartfood/utility/common/active_button/active_button_cubit.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/otp_text_field_widget.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';

import '../../main_home/main_home_logic/cubit/firebasetoken_cubit.dart';

class VerifyOtpScreen extends StatefulWidget {
  final String phoneNumber;
  final String fromRoute;
  const VerifyOtpScreen(
      {super.key, required this.phoneNumber, required this.fromRoute});

  static const routeName = 'verifyotp';

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  final otpTextController = TextEditingController();
  final activeVerifyButtonCubit = ActiveButtonCubit();
  late StreamController<ErrorAnimationType> errorController;
  late Timer _timer;
  int _start = 30;

  @override
  void initState() {
    super.initState();
    errorController = StreamController<ErrorAnimationType>();
    activeVerifyButtonCubit.toggleStatus(false);
    startTimer();
  }

  bool willPopScope(bool allowPop) {
    return allowPop;
  }

  @override
  void dispose() {
    otpTextController.dispose();
    _timer.cancel(); // Cancel the timer to avoid memory leaks
    super.dispose();
  }

  void startTimer() {
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        if (_start == 0) {
          setState(() {
            timer.cancel();
          });
        } else {
          setState(() {
            _start--;
          });
        }
      },
    );
  }

  String getFormattedTime(int time) {
    int minutes = time ~/ 60;
    int seconds = time % 60;
    String minutesStr = (minutes % 60).toString().padLeft(2, '0');
    String secondsStr = seconds.toString().padLeft(2, '0');
    return '$minutesStr:$secondsStr';
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: activeVerifyButtonCubit,
        ),
        //BlocProvider(create: (context) => ResendCodeButtonCubit()),
      ],
      child: BlocConsumer<LoginBloc, LoginState>(
        listener: (context, loginstate) async {
          if (loginstate.otpVerified) {
            await authPref.generateServiceSessionId();
            context.read<FeatchProfileDataCubit>().featchProfileDataNew();
            context.read<FirebasetokenCubit>().updateFirebaseToken();
            Navigator.of(context).popUntil((route) => route.isFirst);
          }
        },
        builder: (context, loginstate) {
          return Scaffold(
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                children: [
                  const SizedBox(
                    height: 60,
                  ),
                  CommonProximaNovaTextWidget(
                    text: 'Verification!',
                    color: ApplicationColours.headingColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Center(
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: 'We have sent you a OTP to your Registered\n',
                        style: TextStyle(
                          color: ApplicationColours.subTitleBlackColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        children: [
                          TextSpan(
                            text: 'Mobile Number', // "\n" adds a line break
                            style: TextStyle(
                              color: ApplicationColours.subTitleBlackColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text: ' +91 ${widget.phoneNumber}',
                            style: TextStyle(
                              color: ApplicationColours.subTitleBlackColor,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    child: OTPTextFieldWidget(
                      key: const Key("otp_text_field"),
                      errorController: errorController,
                      onCompleted: (otp) {
                        otpTextController.text = otp.trim();
                        context.read<LoginBloc>().add(
                              VerifyOTP(
                                  otp: otpTextController.text,
                                  phoneNumber: widget.phoneNumber,
                                  isForgotPassword: false,
                                  fromRoute: widget.fromRoute),
                            );
                        context.read<ActiveButtonCubit>().toggleStatus(true);
                      },
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),

                  // ThemeElevatedButton(
                  //   key: const Key("Continue"),
                  //   buttonName: "Continue",
                  //   backgroundColor: Colors.black,
                  //   textFontSize: 16,
                  //   showLoadingSpinner: false,
                  //   onPressed: () {},
                  // ),
                  BlocBuilder<ActiveButtonCubit, ActiveButtonState>(
                    builder: (context, state) {
                      return ThemeElevatedButton(
                        key: const Key("verify_otp"),
                        buttonName: "Continue",
                        textFontSize: 18,
                        backgroundColor: ApplicationColours.mainColor,
                        // disableButton: !state.isEnabled,
                        showLoadingSpinner: loginstate.verifyOTPLoading,
                        onPressed: () {
                          //close the soft keyboard
                          if (otpTextController.text.isEmpty) {
                            Fluttertoast.showToast(
                                msg: "Please Enter OTP",
                                toastLength: Toast.LENGTH_SHORT,
                                gravity: ToastGravity.BOTTOM,
                                timeInSecForIosWeb: 1,
                                backgroundColor: Colors.black,
                                textColor: Colors.white,
                                fontSize: 12.0);
                          } else {
                            FocusScope.of(context).unfocus();
                            if (!loginstate.verifyOTPLoading) {
                              context.read<LoginBloc>().add(
                                    VerifyOTP(
                                        otp: otpTextController.text,
                                        phoneNumber: widget.phoneNumber,
                                        isForgotPassword: false,
                                        fromRoute: widget.fromRoute),
                                  );
                            }
                          }
                        },
                      );
                    },
                  ),

                  BlocBuilder<LoginBloc, LoginState>(
                    builder: (context, loginState) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CommonProximaNovaTextWidget(
                            text: 'Resend OTP in',
                            color: ApplicationColours.blackColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          TextButton(
                            onPressed: loginState.sendOTPLoading
                                ? () {}
                                : () {
                                    // Call function to resend OTP
                                    if (_start == 0) {
                                      setState(() {
                                        _start = 30; // Reset timer value
                                      });
                                      startTimer(); // Start the timer again
                                      context.read<LoginBloc>().add(ResendOTP(
                                            phoneNumber: widget.phoneNumber,
                                          ));
                                    }
                                  },
                            child: loginState.sendOTPLoading
                                ? const CommonProximaNovaTextWidget(
                                    text: 'Please wait',
                                    color: ApplicationColours.orangeColor,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  )
                                : CommonProximaNovaTextWidget(
                                    text: _start == 0
                                        ? 'Resend Now'
                                        : getFormattedTime(_start),
                                    color: ApplicationColours.orangeColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
