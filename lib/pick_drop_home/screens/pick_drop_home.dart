// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:willcartfood/utility/tools/shared_preference_manager.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

import '../../authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import '../../authentication/logic/authentication_bloc/authentication_bloc.dart';
import '../../authentication/screens/login_screen.dart';
import '../../authentication/screens/sign_up_screen.dart';
import '../../location/screens/address_book_screen.dart';
import '../../main_home/Support/screens/Support.dart';
import '../../main_home/accounts/logic/cubit/featch_profile_data_cubit.dart';
import '../../main_home/food_module/common_food/Widgets/network_image.dart';
import '../../main_home/food_module/food_common_widgets/banners_slider_widget.dart';
import '../../main_home/notifications/screens/norifications_screen.dart';
import '../../main_home/widgets/main_home_shimmer_widget.dart';
import '../../ride_module/ride_book_home/screens/ride_booking_home.dart';
import '../../ride_module/ride_confirm/cubit/ride_confirm_cubit.dart';
import '../../ride_module/ride_wait/screens/ride_wait_screen.dart';
import '../../utility/constant/application_colours.dart';
import '../../utility/constant/assets_images.dart';
import '../../utility/constant/common_app_bar.dart';
import '../../widgets/common_text_widget.dart';
import '../../widgets/theme_spinner.dart';
import '../logic/cubit/ongoing_rides_cubit.dart';
import '../logic/cubit/pick_drop_home_cubit.dart';
import '../pick_and_drop_enter_details/logic/pick_drop_details/cubit/pick_and_drop_details_cubit.dart';
import '../pick_and_drop_enter_details/screens/enter_pick_and_drop_details_screen.dart';
import '../pick_and_drop_enter_details/wedgets/no_services_sheet.dart';
import '../pick_drop_repository/pick_drop_home_repository.dart';

class PickAndDropHome extends StatefulWidget {
  const PickAndDropHome({super.key});

  static const routeName = 'pickdrophome';

  @override
  State<PickAndDropHome> createState() => _PickAndDropHomeState();
}

class _PickAndDropHomeState extends State<PickAndDropHome> {
  final authPref = AuthenticationTokenSharedPref();
  String? _address;
  bool viewClicked = false;

  Future<void> _loadAddress() async {
    final address = await authPref.getAddress();
    if (mounted) {
      setState(() {
        _address = address;
      });
    }
  }

  late PickDropHomeCubit pickDropHomeCubit;
  late OngoingRidesCubit ongoingRidesCubit;

  @override
  void initState() {
    _fetchHomeData();

    _loadAddress();
    pickDropHomeCubit =
        PickDropHomeCubit(context.read<PickAndDropHomeRepository>());
    ongoingRidesCubit =
        OngoingRidesCubit(context.read<PickAndDropHomeRepository>());
    pickDropHomeCubit.fetchHomeDashboardData();
    ongoingRidesCubit.fetchHomeOngoingRides(type: 'pickupanddrop');
    context.read<PickAndDropDetailsCubit>().selectItem(-1);
    super.initState();
  }

  void _fetchHomeData() async {
    //foodCategoriesCubit.fetchHomeCategories();
    await Future.delayed(
        const Duration(milliseconds: 100)); // Delay for 500 milliseconds
    if (mounted) {
      context.read<FeatchProfileDataCubit>().featchProfileDataNew();
    }
  }

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: pickDropHomeCubit),
        BlocProvider.value(value: ongoingRidesCubit)
      ],
      child: Scaffold(
        backgroundColor: ApplicationColours.whiteColor,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: BlocBuilder<OngoingRidesCubit, OngoingRidesState>(
          builder: (context, state) {
            if (state.onGoingdataLoading) {
              return const SizedBox(height: 0, width: 0);
            } else {
              if (state.ongoingRideDetailsModel.isNotEmpty) {
                final onGoingData = state.ongoingRideDetailsModel;
                return SizedBox(
                  height: 60,
                  child: ListView.builder(
                      itemCount: onGoingData.length,
                      physics: const BouncingScrollPhysics(),
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (BuildContext context, int index) {
                        return Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Container(
                            color: Colors.white,
                            margin: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 5),
                            constraints: BoxConstraints(
                                maxHeight: 90,
                                maxWidth:
                                    MediaQuery.of(context).size.width * 0.93),
                            child: Row(
                              children: [
                                Image.asset(
                                  'assets/pick_and_drop/vTGU2D3nhV.gif',
                                  height: 50,
                                  width: 80,
                                ),
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CommonProximaNovaTextWidget(
                                      text:
                                          'BookingId :${onGoingData[index].bookingId}',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    CommonProximaNovaTextWidget(
                                      text:
                                          'Grand Total:₹${onGoingData[index].grandTotal}',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                BlocBuilder<RideConfirmCubit, RideConfirmState>(
                                  builder: (context, state) {
                                    return GestureDetector(
                                      onTap: viewClicked == false
                                          ? () {
                                              setState(() {
                                                viewClicked = true;
                                              });
                                              context
                                                  .read<RideConfirmCubit>()
                                                  .fetchRideStatus(
                                                      onGoingData[index]
                                                          .id
                                                          .toString(),
                                                      payChange: '')
                                                  .then((value) {
                                                Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            RideWaitScreen(
                                                              isHome: true,
                                                              rideId: onGoingData[
                                                                      index]
                                                                  .id
                                                                  .toString(),
                                                            )));
                                                setState(() {
                                                  viewClicked = false;
                                                });
                                              });
                                            }
                                          : null,
                                      child: Container(
                                        margin:
                                            const EdgeInsets.only(right: 10),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 5),
                                        decoration: BoxDecoration(
                                          color: ApplicationColours.blackColor,
                                          borderRadius:
                                              BorderRadius.circular(5),
                                        ),
                                        child: CommonProximaNovaTextWidget(
                                          text: state.loadSuccess == true
                                              ? 'Wait.'
                                              : 'View',
                                          color: ApplicationColours.whiteColor,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                );
              } else {
                return const SizedBox(height: 0, width: 0);
              }
            }
          },
        ),
        appBar: CommonAppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          showBackButton: true,
          titleSpacing: 0,
          appBarHeight: 100,
          backButton: () {
            Navigator.of(context).pushReplacement(MaterialPageRoute(
                builder: (context) => const RideBookingHome()));
          },
          ontapOnNotifications: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => const Notifications()));
          },
          supportTap: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => const SupportScreen()));
          },
          title: Row(
            children: [
              SvgPicture.asset(SVGAssetsImages.pinIcon),
              const SizedBox(
                width: 5,
              ),
              Expanded(
                child: InkWell(
                  onTap: () async {
                    String? accessToken = await authPref.getAccessToken();
                    if (accessToken == 'null' || accessToken.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Please Login')));
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => const SignUpScreen()));
                      // GoRouter.of(context).pushNamed(SignUpScreen.routeName);
                    } else {
                      print("trimmit_main");
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => const AddressBookDataScreen(
                                type: 'pickup_drop',
                              )));
                      // GoRouter.of(context).pushNamed(
                      //   AddressBookDataScreen.routeName,
                      //   extra: 'trimmit_main',
                      // );
                    }
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const CommonProximaNovaTextWidget(
                            text: 'HOME ',
                            color: ApplicationColours.blackColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                          SvgPicture.asset(SVGAssetsImages.downArrow),
                        ],
                      ),
                      _address != null
                          ? CommonProximaNovaTextWidget(
                              text: _address!,
                              color: ApplicationColours.blackColor,
                              fontWeight: FontWeight.w400,
                              textOverflow: TextOverflow.ellipsis,
                              fontSize: 10,
                            )
                          : const ThemeSpinner(),
                    ],
                  ),
                ),
              ),
            ],
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(50),
            child: BlocBuilder<PickDropHomeCubit, PickDropHomeState>(
              builder: (context, pickDropHomeState) {
                return Padding(
                  padding: const EdgeInsets.only(
                      left: 10.0, right: 10.0, bottom: 5.0),
                  child: InkWell(
                    onTap: () async {
                      String? accessToken = await authPref.getAccessToken();
                      /*if (pickDropHomeState.pickAndDropHomeResponseModel.data
                          .banners.isNotEmpty) {*/
                      if (accessToken == '' || accessToken.isEmpty) {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => LoginScreen()));
                        //GoRouter.of(context).pushNamed(SignUpScreen.routeName);
                        context.read<AuthenticationBloc>().add(SignIN());
                      } else {
                        authPref.storeData(
                            key: SharedPreferenceKeys.pickAndDropType,
                            data: "all");

                        await Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const EnterPickAndDropScreen()));
                        context.read<PickAndDropDetailsCubit>().selectItem(-1);
                      }
                      /*} else {
                        ThemeToast.errorToast("We are coming soon!");
                      }*/
                    },
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: Colors.black,
                            width: 1.0), // Add black border here
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: Row(
                          children: [
                            const SizedBox(
                              width: 5,
                            ),
                            const Icon(
                              Icons.search,
                              color: Colors.black,
                              size: 18,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            CommonProximaNovaTextWidget(
                              text: 'Where to',
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey.shade700,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        body: BlocBuilder<PickDropHomeCubit, PickDropHomeState>(
          builder: (context, pickDropHomeState) {
            if (pickDropHomeState.dataLoading) {
              return const MainHomeShimmerWidget();
            } else if (pickDropHomeState.error != null) {
              return Center(child: Text(pickDropHomeState.error!));
            } else {
              final banners =
                  pickDropHomeState.pickAndDropHomeResponseModel.data.banners;
              final categories = pickDropHomeState
                  .pickAndDropHomeResponseModel.data.categories;
              return /*banners.isEmpty
                  ? const ComingSoonImageWidget()
                  :*/
                  SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8, bottom: 8),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (banners.isNotEmpty)
                        BannerSliderPickWidget(
                          length: banners.length,
                          onPageChanged: (index, reason) {
                            setState(() {
                              _currentIndex = index;
                            });
                          },
                          currentIndex: _currentIndex,
                          image: banners[_currentIndex].image,
                        ),
                      10.ph,
                      GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: categories.length,
                        // Update itemCount
                        padding: const EdgeInsets.all(0),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          mainAxisExtent:
                              MediaQuery.of(context).size.height * 0.27,
                          crossAxisCount: 2,
                        ),

                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () async {
                              String? accessToken =
                                  await authPref.getAccessToken();
                              if (accessToken == '' || accessToken.isEmpty) {
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => LoginScreen()));
                                //GoRouter.of(context).pushNamed(SignUpScreen.routeName);
                                context
                                    .read<AuthenticationBloc>()
                                    .add(SignIN());
                              } else {
                                if (index == 0) {
                                  authPref.storeData(
                                      key: SharedPreferenceKeys.pickAndDropType,
                                      data: "bike");
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const EnterPickAndDropScreen()));
                                } else if (index == 1) {
                                  authPref.storeData(
                                      key: SharedPreferenceKeys.pickAndDropType,
                                      data: "all");

                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const EnterPickAndDropScreen()));
                                } else if (index == 2) {
                                  showModalBottomSheet(
                                    context: context,
                                    backgroundColor: Colors.transparent,
                                    builder: (BuildContext context) {
                                      return NoServicesSheet(
                                        messageData:
                                            'We Provide This Service Soon',
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                      );
                                    },
                                  );
                                } else if (index == 3) {
                                  showModalBottomSheet(
                                    context: context,
                                    backgroundColor: Colors.transparent,
                                    builder: (BuildContext context) {
                                      return NoServicesSheet(
                                        messageData:
                                            'We Provide This Service Soon',
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                      );
                                    },
                                  );
                                } else {
                                  Fluttertoast.showToast(
                                      msg: "Something went wrong",
                                      toastLength: Toast.LENGTH_SHORT,
                                      gravity: ToastGravity.BOTTOM,
                                      timeInSecForIosWeb: 1,
                                      backgroundColor: Colors.black,
                                      textColor: Colors.white,
                                      fontSize: 12.0);
                                }
                              }
                            },
                            child: Container(
                                decoration: ShapeDecoration(
                                  color: Colors.white,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(9)),
                                  shadows: const [
                                    BoxShadow(
                                      color: Color(0x19000000),
                                      blurRadius: 3,
                                      offset: Offset(0, 0),
                                      spreadRadius: 1,
                                    )
                                  ],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(9.0),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            CommonProximaNovaTextWidget(
                                              text: categories[index].title,
                                              color:
                                                  ApplicationColours.blackColor,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            const SizedBox(
                                              height: 2,
                                            ),
                                            CommonProximaNovaTextWidget(
                                              text:
                                                  categories[index].description,
                                              color:
                                                  ApplicationColours.blackColor,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            const SizedBox(
                                              height: 2,
                                            ),
                                            Container(
                                              height: 3,
                                              width: 60,
                                              decoration: const BoxDecoration(
                                                  color: ApplicationColours
                                                      .orangeColor),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            NetworkImageWidget(
                                              image: categories[index].image,
                                              height: 70,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                )),
                          );
                        },
                      ),
                      // const OpenSoonCard(),
                    ],
                  ),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
