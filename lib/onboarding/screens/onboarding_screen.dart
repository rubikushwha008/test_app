import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/authentication/logic/authentication_bloc/authentication_bloc.dart';
import 'package:willcartfood/onboarding/logic/cubit/onboard_cubit.dart';
import 'package:willcartfood/onboarding/repository/onboarding_repository.dart';
import 'package:willcartfood/widgets/onboarding_widget.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

import '../../utility/constant/application_colours.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  static const routeName = 'onboarding_screen';

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late OnBoardingCubit onBoardingCubit;

  @override
  void initState() {
    super.initState();
    onBoardingCubit = OnBoardingCubit(OnBoardingRepository());
    onBoardingCubit.fetchOnboardingScreenDetails();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: onBoardingCubit,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: const SystemUiOverlayStyle(
          statusBarIconBrightness: Brightness.dark,
          statusBarColor: Colors.transparent,
        ),
        child: Scaffold(
          backgroundColor: Colors.white,
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          floatingActionButton:
              Column(mainAxisAlignment: MainAxisAlignment.end, children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
              child: ThemeElevatedButton(
                key: const Key("Next"),
                buttonName: "I’m New, Register Now",
                backgroundColor: ApplicationColours.mainColor,
                textFontSize: 16,
                onPressed: () async {
                  context.read<AuthenticationBloc>().add(SignIN());
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
              child: SizedBox(
                height: 50,
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () async {
                    context.read<AuthenticationBloc>().add(LogIN());
                  },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      width: 1.5,
                      color: ApplicationColours.mainColor,
                    ),
                  ),
                  child: Text(
                    'LOGIN',
                    style: TextStyle(
                      color: ApplicationColours.mainColor,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Center(
              child: InkWell(
                onTap: () async {
                  context
                      .read<AuthenticationBloc>()
                      .add(const LoggedIn(accessToken: ''));
                  // SharedPreferencesData.setGuestUser();
                  // Navigator.pushNamedAndRemoveUntil(
                  //   context,
                  //   RoutesConstant.location,
                  //   (Route<dynamic> route) =>
                  //       route.settings.name == RoutesConstant.location,
                  // );
                  // Navigator.push(
                  //     context,
                  //     MaterialPageRoute(
                  //         builder: (context) => SearchLocationWithMap(
                  //               fromType: 'guest',
                  //             )));
                },
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Continue as a ',
                        style: TextStyle(
                            color: ApplicationColours.mainColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'ProximaNova'),
                      ),
                      TextSpan(
                        text: 'Guest!!',
                        style: TextStyle(
                            color: ApplicationColours.mainColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'ProximaNova'),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
          ]),
          body: BlocBuilder<OnBoardingCubit, OnBoardingState>(
            builder: (context, state) {
              if (state is OnBoardingError) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      state.error,
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: ApplicationColours.headingColor),
                    ),
                  ),
                );
              } else if (state is OnBoardingDetailsFetched) {
                return OnboardingWidget(
                  onBoardingModel: state.onBoardingScreens,
                  // skipClicked: () async {
                  //   //context.read<AuthenticationBloc>().add(OpenAuth());
                  // },
                );
              } else {
                return const ThemeSpinner();
              }
            },
          ),
        ),
      ),
    );
  }
}
