import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:willcartfood/authentication/logic/login_bloc.dart';
import 'package:willcartfood/authentication/models/register_user_model.dart';
import 'package:willcartfood/authentication/screens/login_screen.dart';
import 'package:willcartfood/authentication/screens/verify_otp_screen.dart';
import 'package:willcartfood/main_home/accounts/screens/terms_and_condictions.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/phone_number_widget.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({
    super.key,
  });

  static const routeName = 'signup';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final fullnameController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final emailController = TextEditingController();
  final referCodeController = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    phoneNumberController.dispose();
    emailController.dispose();
  }

  void _registerUser() {
    final registerUserModel = RegisterUserModel(
      customerCame: fullnameController.text.trim(),
      email: emailController.text.trim(),
      mobileNumber: phoneNumberController.text.trim(),
      referralCode: referCodeController.text.trim(),
    );
    context.read<LoginBloc>().add(RegisterUser(registerUserModel));
  }

  bool _acceptTerms = false;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Form(
            key: formkey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(
                    height: 60,
                  ),
                  CommonProximaNovaTextWidget(
                    text: 'Register Now!',
                    color: ApplicationColours.headingColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  CommonProximaNovaTextWidget(
                    text: 'Hi, Welcome to the Willcart',
                    color: ApplicationColours.subTitleBlackColor,
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  CommonTextFieldAuthentication(
                    keyboardPopType: TextInputType.name,
                    controller: fullnameController,
                    hintText: 'Full name',
                    textInputAction: TextInputAction.next,
                    isPassword: false,
                    isObscureText: false,
                    typeOfRed: <TextInputFormatter>[
                      FilteringTextInputFormatter.deny(
                          RegExp("['0-9''-@#%&*^(_)()_+']")),
                    ],
                    validator: (value) {
                      if (value!.trim().isEmpty) {
                        return "Enter Full Name";
                      } else {
                        return null;
                      }
                    },
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  CommonTextFieldAuthentication(
                    controller: phoneNumberController,
                    hintText: 'Phone Number',
                    isPassword: false,
                    textInputAction: TextInputAction.next,
                    isObscureText: false,
                    typeOfRed: [
                      LengthLimitingTextInputFormatter(10),
                      FilteringTextInputFormatter.allow(
                        RegExp(r'[0-9]'),
                      ),
                      FilteringTextInputFormatter.deny(
                        RegExp(r'^0+'), //users can't type 0 at 1st position
                      ),
                    ],
                    keyboardPopType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Enter Phone Number";
                      } else if (value.trim().isEmpty) {
                        return "Phone Number field required";
                      } else if (value.length < 10) {
                        return "Phone Number must be 10 digit";
                      } else {
                        return null;
                      }
                    },
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  CommonTextFieldAuthentication(
                    // enabled: widget.profileModel.email.isEmpty,
                    keyboardPopType: TextInputType.emailAddress,
                    controller: emailController,
                    textCapitalization: TextCapitalization.none,
                    hintText: 'Email ID',
                    textInputAction: TextInputAction.next,
                    isPassword: false,
                    isObscureText: false,
                    typeOfRed: <TextInputFormatter>[
                      FilteringTextInputFormatter.deny(RegExp("[ ]")),
                    ],

                    validator: (value) {
                      String pattern =
                          r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+";
                      RegExp regex = RegExp(pattern);
                      if (value == null || value.isEmpty) {
                        return "Enter Email ID";
                      } else if (!regex.hasMatch(value)) {
                        return 'Enter a valid email address';
                      } else if (value.trim().isEmpty) {
                        return "Invalid Email ID";
                      } else {
                        return null;
                      }
                    },
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  CommonTextFieldAuthentication(
                    keyboardPopType: TextInputType.name,
                    controller: referCodeController,
                    hintText: 'Referral Code (optional)',
                    isPassword: false,
                    isObscureText: false,
                    typeOfRed: const <TextInputFormatter>[
                      // FilteringTextInputFormatter.deny(RegExp("[ ]")),
                    ],
                  ),
                  5.ph,
                  Row(
                    children: [
                      Checkbox(
                        value:
                            _acceptTerms, // _acceptTerms is a boolean variable to track the state of the checkbox
                        onChanged: (bool? value) {
                          if (mounted) {
                            setState(() {
                              _acceptTerms = value ??
                                  false; // Update the state when the checkbox value changes
                            });
                          }
                        },
                      ),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            children: [
                              const TextSpan(
                                text: 'While Registering I accept all ',
                                style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontFamily:
                                        'ProximaNova' // You can change the color as desired
                                    ),
                              ),
                              TextSpan(
                                text: 'Terms and Conditions',
                                style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: ApplicationColours.headingColor,
                                    fontSize: 14,
                                    fontFamily:
                                        'ProximaNova' // You can change the color as desired
                                    ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const TermsAndConditionsScreen()));
                                  },
                              ),
                              const TextSpan(
                                text: ' ',
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  BlocListener<LoginBloc, LoginState>(
                    listener: (context, loginState) {
                      if (loginState.signupCompleted == true) {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => VerifyOtpScreen(
                                  phoneNumber:
                                      phoneNumberController.text.trim(),
                                  fromRoute: 'register',
                                )));

                        // GoRouter.of(context).pushNamed(
                        //   VerifyOtpScreen.routeName,
                        //   queryParameters: {
                        //     "mobile": phoneNumberController.text.trim(),
                        //     "from_route": "register"
                        //   },
                        // );
                      }
                    },
                    child: BlocBuilder<LoginBloc, LoginState>(
                      builder: (context, loginstate) {
                        return ThemeElevatedButton(
                          key: const Key("RegisterNow"),
                          buttonName: "Register Now",
                          backgroundColor: ApplicationColours.mainColor,
                          textFontSize: 16,
                          showLoadingSpinner: loginstate.signupLoading,
                          onPressed: loginstate.signupLoading
                              ? () {}
                              : () {
                                  FocusScope.of(context).unfocus();

                                  if (!loginstate.sendOTPLoading &&
                                      formkey.currentState!.validate()) {
                                    if (_acceptTerms == true) {
                                      _registerUser();
                                    } else {
                                      Fluttertoast.showToast(
                                          msg: "Accept Terms & Conditions",
                                          toastLength: Toast.LENGTH_SHORT,
                                          gravity: ToastGravity.BOTTOM,
                                          timeInSecForIosWeb: 1,
                                          backgroundColor: Colors.black,
                                          textColor: Colors.white,
                                          fontSize: 12.0);
                                    }
                                  }
                                },
                        );
                      },
                    ),
                  ),
                  Container(
                      padding: const EdgeInsets.all(10),
                      child: Center(
                        child: RichText(
                          text: TextSpan(
                              text: 'Do you have an account?',
                              style: TextStyle(
                                  color: ApplicationColours.headingColor,
                                  fontSize: 18,
                                  fontFamily: 'ProximaNova',
                                  fontWeight: FontWeight.w600),
                              children: <TextSpan>[
                                TextSpan(
                                    text: ' Login',
                                    style: const TextStyle(
                                        color: Colors.orange, fontSize: 18),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        // context
                                        //     .read<AuthenticationBloc>()
                                        //     .add(LogIN());
                                        Navigator.of(context).push(
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    LoginScreen()));
                                        // GoRouter.of(context)
                                        //     .pushNamed(LoginScreen.routeName);
                                      })
                              ]),
                        ),
                      ))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
