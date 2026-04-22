import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/authentication/logic/login_bloc.dart';
import 'package:willcartfood/authentication/screens/sign_up_screen.dart';
import 'package:willcartfood/authentication/screens/verify_otp_screen.dart';
import 'package:willcartfood/location/screens/featch_current_location_screen.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/tools/shared_preference_manager.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/continue_as_guest_button.dart';
import 'package:willcartfood/widgets/phone_number_widget.dart';
import 'package:willcartfood/widgets/text_field_validator.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static const routeName = 'login';
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final phoneNumberController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    phoneNumberController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.white,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom: 15.0),
          child: ContinueAsGuestButton(
            onTapGuest: () async {
              await _storeToken(
                accessToken: '',
              ).then((value) => Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                      builder: (context) => FetchCurrentLocationScreen())));

              // context
              //     .read<AuthenticationBloc>()
              //     .add(const LoggedIn(accessToken: ''));
            },
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              const SizedBox(
                height: 60,
              ),
              CommonProximaNovaTextWidget(
                text: 'LOGIN!',
                color: ApplicationColours.headingColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              const SizedBox(
                height: 15,
              ),
              CommonProximaNovaTextWidget(
                text: 'Hi, Welcome Back to the Willcart',
                color: ApplicationColours.subTitleBlackColor,
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
              const SizedBox(
                height: 20,
              ),
              CommonTextFieldAuthentication(
                controller: phoneNumberController,
                hintText: 'Phone Number',
                isPassword: false,
                isObscureText: false,
                typeOfRed: [
                  LengthLimitingTextInputFormatter(10),
                  FilteringTextInputFormatter.allow(
                    RegExp(r'[0-9]'),
                  ),
                  FilteringTextInputFormatter.deny(
                    RegExp(r'^0+'), //users can't type 0 at 1st position
                  ),
                  FilteringTextInputFormatter.digitsOnly,
                ],
                keyboardPopType: TextInputType.phone,
              ),
              const SizedBox(
                height: 10,
              ),
              BlocListener<LoginBloc, LoginState>(
                listener: (context, loginState) {
                  if (loginState.phoneVerified == true) {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => VerifyOtpScreen(
                              phoneNumber: phoneNumberController.text.trim(),
                              fromRoute: 'login',
                            )));
                    // GoRouter.of(context).pushNamed(
                    //   VerifyOtpScreen.routeName,
                    //   queryParameters: {
                    //     "mobile": phoneNumberController.text.trim(),
                    //     "from_route": "login"
                    //   },
                    // );
                  }
                },
                child: BlocBuilder<LoginBloc, LoginState>(
                  builder: (context, state) {
                    return ThemeElevatedButton(
                      key: const Key("Login"),
                      buttonName: "Login",
                      backgroundColor: ApplicationColours.mainColor,
                      textFontSize: 16,
                      showLoadingSpinner: state.phoneVerifyLoading,
                      onPressed: state.phoneVerifyLoading
                          ? () {}
                          : () {
                              final phoneValidation =
                                  TextFieldValidator.phoneNumberValidator(
                                      phoneNumberController.text);
                              if (phoneValidation != null) {
                                ThemeToast.errorToast(phoneValidation);
                                return;
                              } else {
                                FocusScope.of(context).unfocus();
                                context
                                    .read<LoginBloc>()
                                    .add(VerifyMobileNumber(
                                      phoneNumber:
                                          phoneNumberController.text.trim(),
                                    ));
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
                          text: 'Don\'t you have an account?',
                          style: TextStyle(
                              color: ApplicationColours.headingColor,
                              fontSize: 18,
                              fontFamily: 'ProximaNova',
                              fontWeight: FontWeight.w600),
                          children: <TextSpan>[
                            TextSpan(
                                text: ' Sign up',
                                style: const TextStyle(
                                    color: Colors.orange, fontSize: 18),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    // context
                                    //       .read<AuthenticationBloc>()
                                    //       .add(SignIN());
                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                SignUpScreen()));
                                    // GoRouter.of(context)
                                    //     .pushNamed(SignUpScreen.routeName);
                                  })
                          ]),
                    ),
                  ))
            ],
          ),
        ),
      ),
    );
  }

  ///Store accessToken on the device local cache
  Future<void> _storeToken({
    required String accessToken,
  }) async {
    await AuthenticationTokenSharedPref().storeCreds(
      key: SharedPreferenceKeys.accessToken,
      token: accessToken,
    );
  }
}
