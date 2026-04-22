// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/authentication/logic/authentication_bloc/authentication_bloc.dart';
import 'package:willcartfood/authentication/screens/login_screen.dart';
import 'package:willcartfood/location/screens/address_book_screen.dart';
import 'package:willcartfood/main.dart';
import 'package:willcartfood/main_home/accounts/screens/eddit_profile.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/coming_soon_widget.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../pick_and_drop_bottom_bar/bottom_bar/pick_drop_bottom_bar.dart';
import '../../../../pick_drop_home/pick_and_drop_enter_details/screens/pick_up_waiting_for_driver_screen.dart';
import '../../../../utility/tools/shared_preference_manager.dart';
import '../../../../version_control/cubit/version_control_cubit.dart';
import '../../../main_home/accounts/logic/cubit/featch_profile_data_cubit.dart';
import '../../../main_home/food_module/common_food/Widgets/network_image.dart';
import '../../../main_home/food_module/food_common_widgets/banners_slider_widget.dart';
import '../../../pick_drop_home/logic/cubit/ongoing_rides_cubit.dart';
import '../../../widgets/no_services_sheet.dart';
import '../../book_ride/cubit/ride_address_list_cubit.dart';
import '../../book_ride/cubit/select_ride_address_cubit.dart';
import '../../book_ride/screens/book_ride_screen.dart';
import '../../book_ride/screens/ride_add_address_screen.dart';
import '../../ride_confirm/cubit/ride_confirm_cubit.dart';
import '../../ride_map/cubit/ride_map_cubit.dart';
import '../../ride_map/screens/ride_map_screen.dart';
import '../../ride_map/widgets/no_trips_widget.dart';
import '../../ride_wait/screens/ride_wait_screen.dart';
import '../logic/cubit/ride_booking_home_cubit.dart';
import '../widgets/address_list_widget.dart';
import '../widgets/home_grid_shimmer.dart';

class RideBookingHome extends StatefulWidget {
  const RideBookingHome({super.key});

  static const routeName = 'rideBookingHome';

  @override
  State<RideBookingHome> createState() => _RideBookingHomeState();
}

class _RideBookingHomeState extends State<RideBookingHome> {
  final authPref = AuthenticationTokenSharedPref();
  String? _address;

  bool isNavigating = false;

  bool viewClicked = false;

  Future<void> _loadAddress() async {
    final address = await authPref.getAddress();

    if (mounted) {
      setState(() {
        _address = address;
      });
    }
  }

  Future<void>? _launched;

  Future<void> _launchInBrowser(Uri url) async {
    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }

  @override
  void initState() {
    context.read<VersionControlCubit>().fetchRepository();
    context.read<SelectRideAddressCubit>().getLocation();
    _loadAddress();
    context.read<RideBookingHomeCubit>().fetchHomeDashboardData();
    context.read<OngoingRidesCubit>().fetchHomeOngoingRides(type: 'cab');
    context
        .read<RideAddressListCubit>()
        .fetchRideAddressList(showLoading: true);

    super.initState();
  }

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<RideBookingHomeCubit>().fetchHomeDashboardData();
        context.read<OngoingRidesCubit>().fetchHomeOngoingRides(type: 'cab');
      },
      child: Scaffold(
        // endDrawer: const Drawer(child: CommonDrawerWidget()),
        backgroundColor: ApplicationColours.whiteColor,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: AppBar(
            backgroundColor: ApplicationColours.whiteColor,
            elevation: 0,
            title: BlocBuilder<RideBookingHomeCubit, RideBookingHomeState>(
              builder: (context, rideBookingHomeState) {
                return BlocBuilder<FeatchProfileDataCubit,
                    FeatchProfileDataState>(
                  builder: (context, featchProfileDataState) {
                    return Padding(
                      padding: const EdgeInsets.only(
                          left: 0.0, right: 0.0, top: 20.0, bottom: 5.0),
                      child: InkWell(
                        onTap: () async {
                          String? accessToken = await authPref.getAccessToken();
                          /* if (rideBookingHomeState.rideBookHomeResponseModel
                                  .data.banners.isNotEmpty) {*/
                          if (accessToken == '' || accessToken.isEmpty) {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => LoginScreen()));
                            //GoRouter.of(context).pushNamed(SignUpScreen.routeName);
                            context.read<AuthenticationBloc>().add(SignIN());
                          } else {
                            if (featchProfileDataState
                                    .profileDataModel.mobile !=
                                '') {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          const BookRideScreen()));
                            } else {
                              ThemeToast.errorToast("Please complete profile!");
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => EditProfileScreen(
                                            userName: featchProfileDataState
                                                .profileDataModel.customerName,
                                            phoneNumber: featchProfileDataState
                                                .profileDataModel.mobile,
                                            emailAddress: featchProfileDataState
                                                .profileDataModel.email,
                                            // emergencyNumber:
                                            //     featchProfileDataState
                                            //         .profileDataModel
                                            //         .emergencyNumber,
                                          )));
                            }
                          }
                          /*} else {
                                ThemeToast.errorToast("We are coming soon!");
                              }*/
                        },
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xffE7E7E7),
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
                );
              },
            ),
            // actions: const [
            //   Center(child: DrawerIcon()),
            // ],
          ),
        ),

        body: BlocBuilder<RideBookingHomeCubit, RideBookingHomeState>(
          builder: (context, rideBookingHomeState) {
            if (rideBookingHomeState.dataLoading) {
              return const GirdShimmierWidget();
            } else if (rideBookingHomeState.error != null) {
              return Center(child: Text(rideBookingHomeState.error!));
            } else {
              final banners =
                  rideBookingHomeState.rideBookHomeResponseModel.data.banners;
              final categories = rideBookingHomeState
                  .rideBookHomeResponseModel.data.categories;
              return /*banners.isEmpty
                      ? const ComingSoonImageWidget()
                      : */
                  SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8, bottom: 8),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (banners.isNotEmpty)
                        BannerSliderWidget(
                          length: banners.length,
                          onPageChanged: (index, reason) {
                            setState(() {
                              _currentIndex = index;
                            });
                          },
                          currentIndex: _currentIndex,
                          image: banners[_currentIndex].image,
                          fit: BoxFit.fill,
                        ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Center(
                          child: RichText(
                            text: TextSpan(
                                text: 'EXPLORE WITH ',
                                style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 15,
                                    fontFamily:
                                        ApplicationFont.proximaNovaFontFamily,
                                    fontWeight: FontWeight.w600),
                                children: [
                                  WidgetSpan(
                                      child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 5, vertical: 2),
                                    decoration: BoxDecoration(
                                        color: Colors.black,
                                        borderRadius: BorderRadius.circular(5)),
                                    child: const CommonProximaNovaTextWidget(
                                      text: "RIDERS",
                                      color: Color(0xffF9CB06),
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ))
                                ]),
                          ),
                        ),
                      ),
                      10.ph,
                      BlocBuilder<FeatchProfileDataCubit,
                          FeatchProfileDataState>(
                        builder: (context, featchProfileDataState) {
                          return SizedBox(
                              width: double.infinity,
                              height: 130,
                              child: GridView(
                                  scrollDirection: Axis.horizontal,
                                  physics: const PageScrollPhysics(),
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                          mainAxisSpacing: 10.0,
                                          crossAxisSpacing: 2.0,
                                          crossAxisCount: 1,
                                          childAspectRatio: 1 / 0.80),
                                  children: categories
                                      .map((cat) => InkWell(
                                            onTap: () async {
                                              print(cat.title);
                                              if (cat.note == 'COMING SOON') {
                                                showModalBottomSheet(
                                                  context: context,
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  builder:
                                                      (BuildContext context) {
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
                                                String? accessToken =
                                                    await authPref
                                                        .getAccessToken();
                                                if (accessToken == '' ||
                                                    accessToken.isEmpty) {
                                                  Navigator.of(context).push(
                                                      MaterialPageRoute(
                                                          builder: (context) =>
                                                              LoginScreen()));
                                                  //GoRouter.of(context).pushNamed(SignUpScreen.routeName);
                                                  context
                                                      .read<
                                                          AuthenticationBloc>()
                                                      .add(SignIN());
                                                } else {
                                                  if (featchProfileDataState
                                                          .profileDataModel
                                                          .mobile !=
                                                      '') {
                                                    if (cat.title !=
                                                        "Parcels") {
                                                      Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (context) =>
                                                                  const BookRideScreen()));
                                                    } else {
                                                      Navigator.of(context)
                                                          .pushAndRemoveUntil(
                                                        MaterialPageRoute(
                                                            builder: (context) =>
                                                                const PickDropBottomBar()),
                                                        (route) =>
                                                            false, // Remove all previous routes
                                                      );
                                                    }
                                                  } else {
                                                    ThemeToast.errorToast(
                                                        "Please complete profile!");
                                                    Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                            builder: (context) =>
                                                                EditProfileScreen(
                                                                  userName: featchProfileDataState
                                                                      .profileDataModel
                                                                      .customerName,
                                                                  phoneNumber:
                                                                      featchProfileDataState
                                                                          .profileDataModel
                                                                          .mobile,
                                                                  emailAddress:
                                                                      featchProfileDataState
                                                                          .profileDataModel
                                                                          .email,
                                                                  // emergencyNumber:
                                                                  //     featchProfileDataState
                                                                  //         .profileDataModel
                                                                  //         .emergencyNumber,
                                                                )));
                                                  }
                                                }
                                              }
                                            },
                                            child: Column(
                                              children: [
                                                Container(
                                                  height: 96,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    color:
                                                        const Color(0xfff5edd7),
                                                  ),
                                                  alignment: Alignment.center,
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            15.0),
                                                    child: NetworkImageWidget(
                                                        image: cat.image),
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          top: 8.0),
                                                  child:
                                                      CommonProximaNovaTextWidget(
                                                    text: cat.title,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                )
                                              ],
                                            ),
                                          ))
                                      .toList()));

                          // StaggeredGrid.count(
                          //   crossAxisCount: 4,
                          //   mainAxisSpacing: 10,
                          //   crossAxisSpacing: 10,
                          //   children: List.generate(
                          //     categories.length,
                          //     (index) {
                          //       if (index == 0) {
                          //         // For the third item, set crossAxisCellCount to 4
                          //         return StaggeredGridTile.count(
                          //           crossAxisCellCount: 4,
                          //           mainAxisCellCount: 2.4,
                          //           child: InkWell(
                          //             onTap: () async {
                          //               String? accessToken =
                          //                   await authPref.getAccessToken();
                          //               print(index);
                          //               if (accessToken == '' ||
                          //                   accessToken.isEmpty) {
                          //                 Navigator.of(context).push(
                          //                     MaterialPageRoute(
                          //                         builder: (context) =>
                          //                             LoginScreen()));
                          //                 //GoRouter.of(context).pushNamed(SignUpScreen.routeName);
                          //                 context
                          //                     .read<AuthenticationBloc>()
                          //                     .add(SignIN());
                          //               } else {
                          //                 if (featchProfileDataState
                          //                         .profileDataModel
                          //                         .mobile !=
                          //                     '') {
                          //                   Navigator.push(
                          //                       context,
                          //                       MaterialPageRoute(
                          //                           builder: (context) =>
                          //                               const BookRideScreen()));
                          //                 } else {
                          //                   ThemeToast.errorToast(
                          //                       "Please complete profile!");
                          //                   Navigator.push(
                          //                       context,
                          //                       MaterialPageRoute(
                          //                           builder: (context) =>
                          //                               EditProfileScreen(
                          //                                 userName: featchProfileDataState
                          //                                     .profileDataModel
                          //                                     .customerName,
                          //                                 phoneNumber:
                          //                                     featchProfileDataState
                          //                                         .profileDataModel
                          //                                         .mobile,
                          //                                 emailAddress:
                          //                                     featchProfileDataState
                          //                                         .profileDataModel
                          //                                         .email,
                          //                                 emergencyNumber:
                          //                                     featchProfileDataState
                          //                                         .profileDataModel
                          //                                         .emergencyNumber,
                          //                               )));
                          //                 }
                          //               }
                          //             },
                          //             child: Container(
                          //               // height: 200,
                          //               decoration: ShapeDecoration(
                          //                 color: Colors.white,
                          //                 shape: RoundedRectangleBorder(
                          //                   borderRadius:
                          //                       BorderRadius.circular(11),
                          //                 ),
                          //                 shadows: const [
                          //                   BoxShadow(
                          //                     color: Color(0x3F000000),
                          //                     blurRadius: 2,
                          //                     offset: Offset(0, 0),
                          //                     spreadRadius: 1,
                          //                   )
                          //                 ],
                          //               ),
                          //               child: Padding(
                          //                 padding:
                          //                     const EdgeInsets.all(8.0),
                          //                 child: Column(
                          //                   mainAxisAlignment:
                          //                       MainAxisAlignment.start,
                          //                   crossAxisAlignment:
                          //                       CrossAxisAlignment.start,
                          //                   children: [
                          //                     CommonProximaNovaTextWidget(
                          //                       text:
                          //                           categories[index].title,
                          //                       color: ApplicationColours
                          //                           .blackColor,
                          //                       fontSize: 14,
                          //                       fontWeight: FontWeight.w600,
                          //                     ),
                          //                     const SizedBox(
                          //                       height: 2,
                          //                     ),
                          //                     CommonProximaNovaTextWidget(
                          //                       text: categories[index]
                          //                           .description,
                          //                       color: ApplicationColours
                          //                           .blackColor,
                          //                       fontSize: 12,
                          //                       fontWeight: FontWeight.w400,
                          //                     ),
                          //                     const SizedBox(
                          //                       height: 2,
                          //                     ),
                          //                     Container(
                          //                       height: 3,
                          //                       width: 60,
                          //                       decoration: const BoxDecoration(
                          //                           color:
                          //                               ApplicationColours
                          //                                   .orangeColor),
                          //                     ),
                          //                     Padding(
                          //                       padding:
                          //                           const EdgeInsets.only(
                          //                               top: 10),
                          //                       child: Stack(
                          //                         children: [
                          //                           ConstrainedBox(
                          //                             constraints:
                          //                                 BoxConstraints(
                          //                               maxHeight:
                          //                                   135, // Set the maximum height
                          //                               maxWidth: MediaQuery
                          //                                       .sizeOf(
                          //                                           context)
                          //                                   .width,
                          //                             ),
                          //                             child: ClipRRect(
                          //                               borderRadius:
                          //                                   BorderRadius
                          //                                       .circular(
                          //                                           11),
                          //                               child:
                          //                                   Image.network(
                          //                                 categories[index]
                          //                                     .image,
                          //                                 fit: BoxFit.fill,
                          //                                 width: MediaQuery
                          //                                         .sizeOf(
                          //                                             context)
                          //                                     .width,
                          //                               ),
                          //                             ),
                          //                           ),
                          //                           const Positioned(
                          //                               right: 0,
                          //                               top: 0,
                          //                               child:
                          //                                   ThemeElevatedButton(
                          //                                 buttonName:
                          //                                     'Book Now',
                          //                                 height: 30,
                          //                                 width: 100,
                          //                                 textFontSize: 8,
                          //                                 padding: EdgeInsets
                          //                                     .symmetric(
                          //                                         vertical:
                          //                                             5),
                          //                                 borderRadius: 0,
                          //                               ))
                          //                         ],
                          //                       ),
                          //                     ),
                          //                   ],
                          //                 ),
                          //               ),
                          //             ),
                          //           ),
                          //         );
                          //       } else {
                          //         // For other items, set crossAxisCellCount to 2
                          //         return StaggeredGridTile.count(
                          //           crossAxisCellCount: 2,
                          //           mainAxisCellCount: 2.3,
                          //           child: InkWell(
                          //             onTap: () {
                          //               showModalBottomSheet(
                          //                 context: context,
                          //                 backgroundColor:
                          //                     Colors.transparent,
                          //                 builder: (BuildContext context) {
                          //                   return NoServicesSheet(
                          //                     messageData:
                          //                         'We Provide This Service Soon',
                          //                     onPressed: () {
                          //                       Navigator.pop(context);
                          //                     },
                          //                   );
                          //                 },
                          //               );
                          //             },
                          //             child: Container(
                          //                 decoration: ShapeDecoration(
                          //                   color: Colors.white,
                          //                   shape: RoundedRectangleBorder(
                          //                     borderRadius:
                          //                         BorderRadius.circular(11),
                          //                   ),
                          //                   shadows: const [
                          //                     BoxShadow(
                          //                       color: Color(0x3F000000),
                          //                       blurRadius: 2,
                          //                       offset: Offset(0, 0),
                          //                       spreadRadius: 1,
                          //                     )
                          //                   ],
                          //                 ),
                          //                 child: Padding(
                          //                   padding:
                          //                       const EdgeInsets.all(8.0),
                          //                   child: Column(
                          //                     mainAxisAlignment:
                          //                         MainAxisAlignment.start,
                          //                     crossAxisAlignment:
                          //                         CrossAxisAlignment.start,
                          //                     children: [
                          //                       CommonProximaNovaTextWidget(
                          //                         text: categories[index]
                          //                             .title,
                          //                         color: ApplicationColours
                          //                             .blackColor,
                          //                         fontSize: 14,
                          //                         fontWeight:
                          //                             FontWeight.w600,
                          //                       ),
                          //                       const SizedBox(
                          //                         height: 2,
                          //                       ),
                          //                       CommonProximaNovaTextWidget(
                          //                         text: categories[index]
                          //                             .description,
                          //                         color: ApplicationColours
                          //                             .blackColor,
                          //                         fontSize: 12,
                          //                         fontWeight:
                          //                             FontWeight.w400,
                          //                       ),
                          //                       const SizedBox(
                          //                         height: 2,
                          //                       ),
                          //                       Container(
                          //                         height: 3,
                          //                         width: 60,
                          //                         decoration: const BoxDecoration(
                          //                             color:
                          //                                 ApplicationColours
                          //                                     .orangeColor),
                          //                       ),
                          //                       Padding(
                          //                         padding:
                          //                             const EdgeInsets.only(
                          //                                 top: 3.0),
                          //                         child: Container(
                          //                           width:
                          //                               MediaQuery.sizeOf(
                          //                                           context)
                          //                                       .width *
                          //                                   0.23,
                          //                           padding:
                          //                               const EdgeInsets
                          //                                   .only(
                          //                                   top: 2,
                          //                                   bottom: 2.0),
                          //                           decoration:
                          //                               const BoxDecoration(
                          //                             image:
                          //                                 DecorationImage(
                          //                               image: AssetImage(
                          //                                   'assets/taxi_user/coming_soon.png'),
                          //                               fit: BoxFit
                          //                                   .cover, // Ensures the image covers the container completely
                          //                             ),
                          //                           ),
                          //                           alignment: Alignment
                          //                               .center, // Aligns the text widget to the center of the container
                          //                           child: const FittedBox(
                          //                             // Makes sure the text fits within the available space
                          //                             fit: BoxFit
                          //                                 .scaleDown, // Scales down the text to fit within the container without losing aspect ratio
                          //                             child:
                          //                                 CommonProximaNovaTextWidget(
                          //                               text: "COMING SOON",
                          //                               fontSize: 8,
                          //                               color: Colors.white,
                          //                             ),
                          //                           ),
                          //                         ),
                          //                       ),
                          //                       Padding(
                          //                         padding:
                          //                             const EdgeInsets.only(
                          //                                 top: 15),
                          //                         child: ConstrainedBox(
                          //                           constraints:
                          //                               BoxConstraints(
                          //                             maxHeight:
                          //                                 135, // Set the maximum height
                          //                             maxWidth:
                          //                                 MediaQuery.sizeOf(
                          //                                         context)
                          //                                     .width,
                          //                           ),
                          //                           child: ClipRRect(
                          //                             borderRadius:
                          //                                 BorderRadius
                          //                                     .circular(11),
                          //                             child: Image.network(
                          //                               categories[index]
                          //                                   .image,
                          //                               fit: BoxFit.fill,
                          //                               width: MediaQuery
                          //                                       .sizeOf(
                          //                                           context)
                          //                                   .width,
                          //                             ),
                          //                           ),
                          //                         ),
                          //                       ),
                          //                     ],
                          //                   ),
                          //                 )),
                          //           ),
                          //         );
                          //       }
                          //     },
                          //   ),
                          // );
                        },
                      ),
                      /* BlocBuilder<OngoingRidesCubit,
                                    OngoingRidesState>(
                                  builder: (context, state) {
                                    if (state.onGoingdataLoading) {
                                      return const SizedBox(
                                          height: 0, width: 0);
                                    } else {
                                      if (state
                                          .ongoingRideDetailsModel.isNotEmpty) {
                                        final onGoingData =
                                            state.ongoingRideDetailsModel;
                                        return SizedBox(
                                          height: 80,
                                          child: ListView.builder(
                                              itemCount: onGoingData.length,
                                              physics:
                                                  const BouncingScrollPhysics(),
                                              scrollDirection: Axis.horizontal,
                                              itemBuilder:
                                                  (BuildContext context,
                                                      int index) {
                                                return Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      vertical: 10.0,
                                                      horizontal: 5.0),
                                                  child: Container(
                                                    color: Colors.white,
                                                    margin: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 5,
                                                        vertical: 5),
                                                    constraints: BoxConstraints(
                                                        maxHeight: 90,
                                                        maxWidth: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .width *
                                                            0.9),
                                                    child: Row(
                                                      children: [
                                                        Image.asset(
                                                          'assets/pick_and_drop/vTGU2D3nhV.gif',
                                                          height: 50,
                                                          width: 80,
                                                        ),
                                                        Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            CommonProximaNovaTextWidget(
                                                              text:
                                                                  'BookingId :${onGoingData[index].bookingId}',
                                                              fontSize: 12,
                                                              color:
                                                                  Colors.black,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                            ),
                                                            CommonProximaNovaTextWidget(
                                                              text:
                                                                  'Grand Total:₹${onGoingData[index].grandTotal}',
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                            ),
                                                          ],
                                                        ),
                                                        const Spacer(),
                                                        GestureDetector(
                                                          onTap:
                                                              viewClicked ==
                                                                      false
                                                                  ? () {
                                                                      setState(
                                                                          () {
                                                                        viewClicked =
                                                                            true;
                                                                      });
                                                                      context
                                                                          .read<
                                                                              RideConfirmCubit>()
                                                                          .fetchRideStatus(
                                                                              onGoingData[index].id.toString(),
                                                                              payChange: '')
                                                                          .then((value) {
                                                                        Navigator.push(
                                                                            context,
                                                                            MaterialPageRoute(
                                                                                builder: (context) => RideWaitScreen(
                                                                                      isHome: true,
                                                                                      rideId: onGoingData[index].id.toString(),
                                                                                    )));
                                                                        setState(
                                                                            () {
                                                                          viewClicked =
                                                                              false;
                                                                        });
                                                                      });
                                                                    }
                                                                  : null,
                                                          child: Container(
                                                            margin:
                                                                const EdgeInsets
                                                                    .only(
                                                                    right: 10),
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        10,
                                                                    vertical:
                                                                        5),
                                                            decoration:
                                                                BoxDecoration(
                                                              color:
                                                                  ApplicationColours
                                                                      .blackColor,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          5),
                                                            ),
                                                            child:
                                                                const CommonProximaNovaTextWidget(
                                                              text: 'View',
                                                              color:
                                                                  ApplicationColours
                                                                      .whiteColor,
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                );
                                              }),
                                        );
                                      } else {
                                        return const SizedBox(
                                            height: 0, width: 0);
                                      }
                                    }
                                  },
                                ),*/
                      BlocBuilder<OngoingRidesCubit, OngoingRidesState>(
                          builder: (context, ongoingRidesDataState) {
                        return ongoingRidesDataState
                                .ongoingRideDetailsModel.isNotEmpty
                            ? Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 8.0),
                                    child: Center(
                                      child: RichText(
                                        text: TextSpan(
                                            text: 'ONGOING ',
                                            style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 15,
                                                fontFamily: ApplicationFont
                                                    .proximaNovaFontFamily,
                                                fontWeight: FontWeight.w600),
                                            children: [
                                              WidgetSpan(
                                                  child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 5,
                                                        vertical: 2),
                                                decoration: BoxDecoration(
                                                    color: Colors.black,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5)),
                                                child:
                                                    const CommonProximaNovaTextWidget(
                                                  text: "RIDES",
                                                  color: Color(0xffF9CB06),
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ))
                                            ]),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8),
                                    width: MediaQuery.sizeOf(context).width,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ...List.generate(
                                            ongoingRidesDataState
                                                .ongoingRideDetailsModel
                                                .length, (index) {
                                          final data = ongoingRidesDataState
                                              .ongoingRideDetailsModel[index];
                                          return InkWell(
                                            onTap: viewClicked == false
                                                ? () {
                                                    setState(() {
                                                      viewClicked = true;
                                                    });
                                                    if (data.type !=
                                                        "pickup_and_drop") {
                                                      context
                                                          .read<
                                                              RideConfirmCubit>()
                                                          .fetchRideStatus(
                                                              data.id
                                                                  .toString(),
                                                              payChange: '')
                                                          .then((value) async {
                                                        await Navigator.push(
                                                            context,
                                                            MaterialPageRoute(
                                                                builder:
                                                                    (context) =>
                                                                        RideWaitScreen(
                                                                          isHome:
                                                                              true,
                                                                          rideId: data
                                                                              .id
                                                                              .toString(),
                                                                        )));
                                                        if (mounted) {
                                                          context
                                                              .read<
                                                                  OngoingRidesCubit>()
                                                              .fetchHomeOngoingRides(
                                                                  type: '');
                                                        }
                                                      });
                                                    } else {
                                                      context
                                                          .read<
                                                              RideConfirmCubit>()
                                                          .fetchRideStatus(
                                                              data.id
                                                                  .toString(),
                                                              payChange: '')
                                                          .then((value) {
                                                        Navigator.push(
                                                            context,
                                                            MaterialPageRoute(
                                                                builder:
                                                                    (context) =>
                                                                        PickUpWaitingForDriverScreen(
                                                                          isHome:
                                                                              true,
                                                                          rideId:
                                                                              int.parse(data.id),
                                                                        )));
                                                        if (mounted) {
                                                          context
                                                              .read<
                                                                  OngoingRidesCubit>()
                                                              .fetchHomeOngoingRides(
                                                                  type: '');
                                                        }
                                                      });
                                                    }
                                                    setState(() {
                                                      viewClicked = false;
                                                    });
                                                  }
                                                : null,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  border: Border.all(
                                                      color: const Color(
                                                          0xffF9CB06)),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10)),
                                              padding:
                                                  const EdgeInsets.all(10.0),
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 5.0),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                      "Ride Id: ${data.bookingId}",
                                                      style: const TextStyle(
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w600)),
                                                  // Text(
                                                  //   "Status : ${data.status}",
                                                  //   style: TextStyle(
                                                  //       fontSize: 12,
                                                  //       fontWeight:
                                                  //           FontWeight
                                                  //               .w600),
                                                  // ),
                                                  Row(
                                                    children: [
                                                      const Text("PIN : ",
                                                          style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              color: Colors
                                                                  .black)),
                                                      Text(data.pin,
                                                          style:
                                                              const TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          )),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      const Text("Status : ",
                                                          style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              color: Colors
                                                                  .black)),
                                                      Text(data.status,
                                                          style: const TextStyle(
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              color: const Color
                                                                  .fromARGB(
                                                                  255,
                                                                  12,
                                                                  134,
                                                                  16))),
                                                    ],
                                                  ),

                                                  Text(
                                                    "Date & Time : ${data.createdAt}",
                                                    style: const TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w600),
                                                  ),
                                                  Text(
                                                    "Grand Total : ${data.grandTotal}",
                                                    style: const TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w600),
                                                  ),
                                                  Text(
                                                    "From : ${data.fromLocation}",
                                                    style: const TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w600),
                                                  ),
                                                  Text(
                                                    "To : ${data.destinationLatLngAr.last.address}",
                                                    style: const TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w600),
                                                  )
                                                  // Text(data.),
                                                ],
                                              ),
                                            ),
                                          );
                                        })
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            : Container();
                      }),
                      // BlocListener<RideMapCubit, RideMapState>(
                      //   listener: (context, rideMapState) {
                      //     // TODO: implement listener
                      //     print("from home ${!isNavigating}");
                      //     if (!isNavigating &&
                      //         rideMapState.hitRideProceedSucess == true) {
                      //       if (mounted) {
                      //         setState(() {
                      //           isNavigating = true;
                      //         }); // Set flag to true before navigation
                      //       }
                      //       if (rideMapState.rideMapTrips!.errCode ==
                      //           'invalid') {
                      //         // Show modal

                      //         showModalBottomSheet<void>(
                      //           context: context,
                      //           builder: (BuildContext context) {
                      //             return NoTripsWidget(
                      //                 message: rideMapState
                      //                     .rideMapTrips!.message);
                      //           },
                      //         ).then((_) {
                      //           // Reset flag when modal is dismissed.
                      //           if (mounted) {
                      //             setState(() {
                      //               isNavigating = false;
                      //             });
                      //           }
                      //         });
                      //       } else {
                      //         print(rideMapState.rideMapTrips!.errCode);
                      //         Navigator.push(
                      //                 context,
                      //                 MaterialPageRoute(
                      //                     builder: (context) =>
                      //                         const RideMapScreen()))
                      //             .then((_) {
                      //           // Reset flag when navigation is complete
                      //           if (mounted) {
                      //             setState(() {
                      //               isNavigating = false;
                      //             });
                      //           }
                      //         });
                      //       }
                      //     }
                      //   },
                      // child:
                      const AddressListWidget(),
                      // ),
                      Center(
                        child: BlocBuilder<RideAddressListCubit,
                            RideAddressListState>(
                          builder: (context, addressState) {
                            return InkWell(
                              onTap: () {
                                if (addressState.rideAddreseslist.length < 3) {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const RideAddAddressScreen(
                                                  type: 'Home')));
                                } else {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) =>
                                          const AddressBookDataScreen(
                                            type: 'trimmit_main',
                                          )));
                                }
                              },
                              child: Container(
                                margin:
                                    const EdgeInsets.symmetric(vertical: 15),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 5, vertical: 3),
                                decoration: BoxDecoration(
                                    color: const Color(0xffe5e5e5),
                                    borderRadius: BorderRadius.circular(3)),
                                child: CommonProximaNovaTextWidget(
                                  text: addressState.rideAddreseslist.length < 3
                                      ? 'ADD MORE SAVED PLACES'
                                      : "VIEW ALL",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      Image.asset('assets/taxi_user/home_banner.png'),
                      Padding(
                        padding: const EdgeInsets.only(top: 15.0),
                        child: Stack(
                          children: [
                            Image.asset(
                              'assets/taxi_user/home_footer.png',
                              height: 180,
                              fit: BoxFit.contain,
                            ),
                            RichText(
                              text: const TextSpan(
                                text: 'Get Instant Ride\n',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontFamily:
                                      ApplicationFont.proximaNovaFontFamily,
                                  fontWeight: FontWeight.w700,
                                ),
                                children: [
                                  TextSpan(
                                    text: 'Bookings\n',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 18,
                                      fontFamily:
                                          ApplicationFont.proximaNovaFontFamily,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  WidgetSpan(
                                    child: CommonProximaNovaTextWidget(
                                      text: "Only at ",
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  WidgetSpan(
                                    child: Icon(
                                      Icons.favorite,
                                      color: Colors.red,
                                      size: 18,
                                    ),
                                  ),
                                  WidgetSpan(
                                    child: CommonProximaNovaTextWidget(
                                      text: " Riders Chalo Bayya",
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      // const SizedBox(height: 100, width: 0)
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

  Future versionControl(context, titel, url, forceUpdate) {
    return showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return PopScope(
            canPop: forceUpdate == 'yes' ? false : true,
            child: AlertDialog(
              title: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('New Version Available!'),
                  10.ph,
                  CommonProximaNovaTextWidget(
                    text: titel,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  const SizedBox(
                    height: 14,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (forceUpdate == 'no')
                        Center(
                          child: TextButton(
                              style: TextButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5)),
                                backgroundColor:
                                    const Color.fromARGB(255, 197, 197, 197),
                                minimumSize: const Size(90, 35),
                              ),
                              onPressed: () async {
                                authPref.storeData(
                                    key: SharedPreferenceKeys.ifInitial,
                                    data: "false");

                                Navigator.pop(context);
                              },
                              child: const CommonProximaNovaTextWidget(
                                text: 'Skip',
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              )),
                        ),
                      if (forceUpdate == 'no') 20.pw,
                      Center(
                        child: TextButton(
                            style: TextButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5)),
                              backgroundColor: Colors.black,
                              minimumSize: const Size(90, 35),
                            ),
                            onPressed: () async {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                removeAndRecreateNotificationChannels(
                                    context, 'init');
                              });
                              authPref.storeData(
                                  key: SharedPreferenceKeys.ifInitial,
                                  data: "false");

                              _launched = _launchInBrowser(Uri.parse(url));
                            },
                            child: CommonProximaNovaTextWidget(
                                text: "Update", color: Colors.white)),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        });
  }
}
