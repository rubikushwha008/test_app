import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/internet/logic/cubit/internet_check_cubit.dart';
import 'package:willcartfood/internet/screens/no_internet.dart';
import 'package:willcartfood/location/logic/current_location_lat_long/current_location_lat_long_cubit.dart';
import 'package:willcartfood/location/logic/current_location_lat_long/current_locatton_lat_long_state.dart';
import 'package:willcartfood/location/models/location_address_with_latlong.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/featch_profile_data_cubit.dart';
import 'package:willcartfood/main_home/main_home_logic/cubit/firebasetoken_cubit.dart';
import 'package:willcartfood/main_home_bottom_bar/screens/main_home_bottom_bar.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/tools/shared_preference_manager.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

class FetchCurrentLocationScreen extends StatefulWidget {
  const FetchCurrentLocationScreen({super.key});

  static const routeName = 'featch_current_location_screen';

  @override
  State<FetchCurrentLocationScreen> createState() =>
      _FetchCurrentLocationScreenState();
}

class _FetchCurrentLocationScreenState extends State<FetchCurrentLocationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    context.read<FirebasetokenCubit>().updateFirebaseToken();
    context.read<FeatchProfileDataCubit>().featchProfileDataNew();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );

    _animation = Tween<Offset>(
      begin: const Offset(
          0, -1.5), // Start from a little higher to give room for bouncing
      end: Offset.zero,
    )
        .chain(
          CurveTween(
            curve:
                Curves.elasticOut, // Apply elasticOut curve for bouncing effect
          ),
        )
        .animate(_controller);

    _controller.forward();

    context.read<CurrentLocationServiceCubit>().getLocation();
  }

  ///Store address and lat logn on the device local cache
  // Future<void> _storeAddressLatLon({
  //   required double latitude,
  //   required double longitude,
  //   required String address,
  // }) async {
  //   await AuthenticationTokenSharedPref().storeLatLonCreds(
  //     latitudeKey: SharedPreferenceKeys.latitude,
  //     longitudeKey: SharedPreferenceKeys.longitude,
  //     latitude: latitude,
  //     longitude: longitude,
  //     address: address,
  //   );
  // }

  Future<void> _storeAddressLatLon(
      {required double latitude,
      required double longitude,
      required String address,
      required String addressType}) async {
    final location = LocationAddressWithLatLngNew(
      address: address,
      latitude: latitude,
      longitude: longitude,
    );

    // Directly use the map representation of the location object
    await AuthenticationTokenSharedPref().storeLatLonCreds(
        latitudeKey: SharedPreferenceKeys.latitude,
        longitudeKey: SharedPreferenceKeys.longitude,
        addressKey: SharedPreferenceKeys.address,
        addressTypeKey: SharedPreferenceKeys.addressType,
        latitude: location.latitude,
        longitude: location.longitude,
        address: location.address,
        addressType: addressType);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InternetCheckCubit, InternetCheckState>(
      builder: (context, internetCheckState) {
        if (internetCheckState.disconnected) {
          return const NoInterNetScreen();
        } else {
          return PopScope(
            canPop: false,
            child: Scaffold(
              backgroundColor: Colors.white,
              body: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SlideTransition(
                      position: _animation,
                      child: SvgPicture.asset(
                        'assets/svg/Frame.svg',
                        fit: BoxFit.fitWidth,
                        height: MediaQuery.of(context).size.height * .25,
                        width: 25,
                        colorFilter: ColorFilter.mode(
                          ApplicationColours.mainColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    CommonProximaNovaTextWidget(
                      text: 'Willcart APP',
                      color: ApplicationColours.themeorangeColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    BlocListener<CurrentLocationServiceCubit,
                        CurrentLocationServiceState>(
                      listener: (context, locationLatState) {
                        if (locationLatState is LocationLoaded) {
                          if (locationLatState.isAddressFeatched == true &&
                              locationLatState.address.isNotEmpty) {
                            Future.delayed(const Duration(milliseconds: 700),
                                () {
                              _storeAddressLatLon(
                                      latitude: locationLatState.latitude,
                                      longitude: locationLatState.longitude,
                                      address: locationLatState.address,
                                      addressType: "Location Information")
                                  .then((value) {
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const MainHomeBottomBarScreen(),
                                  ),
                                  (route) => false,
                                );
                              });
                            });
                          }
                        }
                      },
                      child: BlocBuilder<CurrentLocationServiceCubit,
                          CurrentLocationServiceState>(
                        builder: (context, state) {
                          if (state is LocationLoading) {
                            return Column(
                              children: [
                                const ThemeSpinner(),
                                CommonProximaNovaTextWidget(
                                  text: 'We Are Fetching Location.....',
                                  fontSize: 13,
                                  color: ApplicationColours.mainColor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ],
                            );
                          } else if (state is LocationLoaded) {
                            return SlideTransition(
                              position: _animation,
                              child: Column(
                                children: [
                                  5.ph,
                                  // CommonProximaNovaTextWidget(
                                  //   text: state.address.split(',').isNotEmpty
                                  //       ? state.address.split(',')[0]
                                  //       : '',
                                  //   color: ApplicationColours.blackColor,
                                  //   fontSize: 16,
                                  //   fontWeight: FontWeight.bold,
                                  //   textAlign: TextAlign.center,
                                  // ),
                                  // 3.ph,

                                  CommonProximaNovaTextWidget(
                                    text: state.address,
                                    color: ApplicationColours.blackColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            );
                          } else if (state is LocationError) {
                            return Column(
                              children: [
                                CommonProximaNovaTextWidget(
                                  text: 'Something went wrong\n ${state.error}',
                                  textAlign: TextAlign.center,
                                ),
                                const CommonProximaNovaTextWidget(
                                  text: 'Location -> Location access -> on',
                                  textAlign: TextAlign.center,
                                ),
                                const CommonProximaNovaTextWidget(
                                  text:
                                      'Willcart -> App setting -> App Permissions -> Location -> Allow Location Permission',
                                  textAlign: TextAlign.center,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15, vertical: 10),
                                  child: ThemeElevatedButton(
                                    backgroundColor:
                                        ApplicationColours.mainColor,
                                    buttonName: 'Retry',
                                    onPressed: () {
                                      context
                                          .read<CurrentLocationServiceCubit>()
                                          .getLocation();
                                    },
                                  ),
                                ),
                              ],
                            );
                          } else {
                            return const Center(child: ThemeSpinner());
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
      },
    );
  }
}
