// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/authentication/screens/login_screen.dart';
import 'package:willcartfood/internet/logic/cubit/internet_check_cubit.dart';
import 'package:willcartfood/internet/screens/no_internet.dart';
import 'package:willcartfood/location/screens/address_book_screen.dart';
import 'package:willcartfood/main_home/Support/screens/Support.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';
import 'package:willcartfood/main_home/notifications/screens/norifications_screen.dart';
import 'package:willcartfood/main_home/offers_for_you/logic/cubit/offers_for_you_cubit.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/utility/constant/common_app_bar.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/liner_load_widget.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

import '../../../widgets/theme_toaste.dart';
import '../../food_module/food_bottom_bar/bottom_bar/food_bottom_sscreen.dart';
import '../../food_module/food_categories/restaurant_view/screen/restaurant_view.dart';

class OffersForYouScreen extends StatefulWidget {
  const OffersForYouScreen({super.key});
  static const routeName = 'offersforyou';

  @override
  State<OffersForYouScreen> createState() => _OffersForYouScreenState();
}

class _OffersForYouScreenState extends State<OffersForYouScreen> {
  final offersListScrollController = ScrollController();
  DateTime? previousEventTime;
  double previousScrollOffset = 0;
  String _addressType = '';

  String? _address;
  final authPref = AuthenticationTokenSharedPref();

  Future<void> _loadAddress() async {
    final address = await authPref.getAddress();
    final addressType = await authPref.getAddressType();
    if (mounted) {
      setState(() {
        _address = address ?? "";
        _addressType = addressType ?? "";
      });
    }
  }

  void _fetchHomeData() async {
    if (mounted) {
      context.read<OffersForYouCubit>().featchOffersBanner();
    }
  }

  @override
  void initState() {
    super.initState();
    _loadAddress();
    _fetchHomeData();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      offersListScrollController.addListener(() {
        offersListScrollController.position.isScrollingNotifier.addListener(() {
          if (offersListScrollController.position.maxScrollExtent ==
              offersListScrollController.offset) {
            context
                .read<OffersForYouCubit>()
                .featchOffersBanner(loadMoreData: true);
          }
          //Find the scrolling speed
          final currentScrollOffset =
              offersListScrollController.position.pixels;
          final currentTime = DateTime.now();
          previousEventTime = currentTime;
          previousScrollOffset = currentScrollOffset;
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final mqSize = MediaQuery.sizeOf(context);
    return WillPopScope(
      onWillPop: () async {
        Navigator.of(context).popUntil((route) => route.isFirst);
        return true;
      },
      child: BlocBuilder<InternetCheckCubit, InternetCheckState>(
        builder: (context, internetCheckState) {
          if (internetCheckState.disconnected) {
            return const NoInterNetScreen();
          } else {
            return Scaffold(
              backgroundColor: ApplicationColours.whiteColor,
              appBar: CommonAppBar(
                elevation: 0,
                backgroundColor: Colors.white,
                showBackButton: false,
                titleSpacing: 10,
                ontapOnNotifications: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const Notifications()));
                },
                supportTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SupportScreen()));
                },
                title: Row(
                  children: [
                    SvgPicture.asset(SVGAssetsImages.pinIcon,
                        colorFilter: ColorFilter.mode(
                            ApplicationColours.mainColor, BlendMode.srcIn)),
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
                                builder: (context) => const LoginScreen()));
                            // GoRouter.of(context).pushNamed(LoginScreen.routeName);
                          } else {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) =>
                                    const AddressBookDataScreen(
                                      type: 'trimmit_main',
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
                                CommonProximaNovaTextWidget(
                                  text: '$_addressType ',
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
                                : const CommonProximaNovaTextWidget(
                                    text: "Select Address",
                                    color: ApplicationColours.blackColor,
                                    fontWeight: FontWeight.w400,
                                    textOverflow: TextOverflow.ellipsis,
                                    fontSize: 10,
                                  ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              body: BlocBuilder<OffersForYouCubit, OffersForYouState>(
                builder: (context, offersForYouState) {
                  if (offersForYouState.error != null) {
                    return Center(
                        child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          PNGAssetsImages.noOffers,
                          width: 195,
                          height: 180,
                        ),
                        10.ph,
                        CommonProximaNovaTextWidget(
                            text: offersForYouState.error!,
                            fontWeight: FontWeight.bold,
                            color: ApplicationColours.headingColor),
                      ],
                    ));
                  } else if (offersForYouState.dataLoading ||
                      offersForYouState.offerBannersDataNewResponseModel ==
                          null) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        controller: offersForYouState.dataLoading
                            ? null
                            : offersListScrollController,
                        shrinkWrap: true,
                        itemCount: 10, // Replace with your actual data
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            child: buildSimmer1(
                              height: 150,
                              width: double.infinity,
                            ),
                          );
                        },
                      ),
                    );
                  } else {
                    final logs =
                        offersForYouState.offerBannersDataNewResponseModel;
                    return logs!.results.isEmpty
                        ? Center(
                            child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(SVGAssetsImages.noOrders),
                              const CommonProximaNovaTextWidget(
                                  text: 'No Offers Found'),
                            ],
                          ))
                        : RefreshIndicator(
                            color: ApplicationColours.blackColor,
                            onRefresh: () async {
                              context
                                  .read<OffersForYouCubit>()
                                  .featchOffersBanner();
                            },
                            child: ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              controller: offersForYouState.dataLoading
                                  ? null
                                  : offersListScrollController,
                              itemCount: logs.results.length +
                                  (logs.paginationTestModel.isLastPage
                                      ? 0
                                      : 1), // Replace with your actual data
                              itemBuilder: (context, index) {
                                if (index < logs.results.length) {
                                  final resto = logs.results[index];
                                  return InkWell(
                                    onTap: () {
                                      if (logs.results[index].seoUrl != '') {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    RestaurantViewScreen(
                                                        arguments: logs
                                                            .results[index]
                                                            .seoUrl)));
                                      } else {
                                        ThemeToast.errorToast(
                                            'No details found');
                                      }

                                      // Navigator.push(
                                      //     context,
                                      //     MaterialPageRoute(
                                      //         builder: (context) => OfferDetails(
                                      //             args: logs.results[index].id)));
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 2, horizontal: 10),
                                      child: Card(
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                        ),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                          child: NetworkImageWidget(
                                            image: resto.image,
                                            height: mqSize.height * 0.17,
                                            width: double.infinity,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                } else if (logs
                                    .paginationTestModel.isLastPage) {
                                  return const SizedBox.shrink();
                                } else {
                                  return const LinerLoadWidget();
                                }
                              },
                            ),
                          );
                  }
                },
              ),
            );
          }
        },
      ),
    );
  }
}
