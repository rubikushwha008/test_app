// ignore_for_file: use_build_context_synchronously

import 'dart:math';
import 'dart:io';
import 'package:flutter/services.dart';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/authentication/screens/login_screen.dart';
import 'package:willcartfood/authentication/screens/sign_up_screen.dart';
import 'package:willcartfood/internet/logic/cubit/internet_check_cubit.dart';
import 'package:willcartfood/internet/screens/no_internet.dart';
import 'package:willcartfood/location/screens/address_book_screen.dart';
import 'package:willcartfood/main_home/Support/screens/Support.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/featch_profile_data_cubit.dart';
import 'package:willcartfood/main_home/accounts/screens/eddit_profile.dart';
import 'package:willcartfood/main_home/food_module/Categories/screens/Categories.dart';
import 'package:willcartfood/main_home/food_module/Load_more_restaurants/screens/test_resto_screen.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/add_to_cart/AddToCart_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/cart_count/bloc/cart_count_bloc.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/screen/restaurant_view.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/widgets/add_restaurants_widget.dart';
import 'package:willcartfood/main_home/food_module/food_common_widgets/banners_slider_widget.dart';
import 'package:willcartfood/main_home/food_module/food_home/logic/cubit/food_categories_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_home/logic/cubit/subscription_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_home/logic/home_banners/cubit/food_home_banners_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_home/logic/load_more_resto/cubit/load_more_restaurents_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_home/logic/restuarents/cubit/restaurents_and_best_sell_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_home/repository/food_home_repository.dart';
import 'package:willcartfood/main_home/food_module/food_home/widgets/banner_shimer.dart';
import 'package:willcartfood/main_home/food_module/food_home/widgets/categories_widget.dart';
import 'package:willcartfood/main_home/food_module/food_home/widgets/hot_deals_widget.dart';
import 'package:willcartfood/main_home/food_module/load_more_filter_restaurents/screens/load_more_filter_resto_screen.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/screens/load_more_search_screen.dart';
import 'package:willcartfood/main_home/my_orders/logic/cubit/my_all_orders_cubit.dart';
import 'package:willcartfood/main_home/notifications/screens/norifications_screen.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/list_shimmer_widget.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

import '../../../../main.dart';
import '../../../../main_home_bottom_bar/screens/main_home_bottom_bar.dart';
import '../../../../version_control/cubit/version_control_cubit.dart';
import '../../../../widgets/coming_soon_widget.dart';
import '../../../../widgets/subscription_widget.dart';
import '../../../order_details/screen/upcoming_order_view_screen.dart';
import '../../get_cart/get_cart_test/screens/get_cart_test.dart';

class FoodHomeScreen extends StatefulWidget {
  const FoodHomeScreen({super.key});

  static const routeName = 'foodhome';

  @override
  State<FoodHomeScreen> createState() => _FoodHomeScreenState();
}

class _FoodHomeScreenState extends State<FoodHomeScreen> {
  final authPref = AuthenticationTokenSharedPref();
  //late FoodHomeBannersCubit foodHomeBannersCubit;
  //late FoodCategoriesCubit foodCategoriesCubit;
  late RestaurentsAndBestSellCubit restaurentsAndBestSellCubit;
  late LoadMoreRestaurentsCubit loadMoreRestaurentsCubit;
  final restaurentListScrollController = ScrollController();
  // late AddToCartCubit addToCartCubitInstance;
  // late CartCountBloc cartCountBlocInstance;
  DateTime? previousEventTime;
  double previousScrollOffset = 0;
  String? _address;
  String _addressType = '';
  int _firstCurrentIndex = 0;
  int _currentIndex = 0;
  late ConfettiController _confettiController;
  bool _showPopup = false;

  int highestPageLoaded = 1; // Initially loaded page 1
  int highestPageScrolled = 1;

  Future<void>? _launched;
  Future<void> _launchInBrowser(Uri url) async {
    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }

  Future<void> _launchWhatsApp(
      BuildContext context, String whatsappNumber) async {
    if (whatsappNumber.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('WhatsApp number not available')),
      );
      return;
    }

    // Ensure country code starts with no '+' sign
    final normalizedCountryCode = "+91";

    // Remove any non-digit characters from number
    final normalizedNumber = whatsappNumber.replaceAll(RegExp(r'[^0-9]'), '');

    // Combine country code + number
    final fullNumber = '$normalizedCountryCode$normalizedNumber';

    final Uri uriWhatsapp = Uri.parse('whatsapp://send?phone=$fullNumber');
    final Uri uriAndroid = Uri.parse('https://wa.me/$fullNumber');

    if (await canLaunchUrl(uriWhatsapp)) {
      await launchUrl(uriWhatsapp, mode: LaunchMode.externalApplication);
    } else if (await canLaunchUrl(uriAndroid)) {
      await launchUrl(uriAndroid, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open WhatsApp')),
      );
    }
  }
  // Function to make a phone call

  Future<void> _launchPhone(BuildContext context, String phoneNumber) async {
    if (phoneNumber.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Phone number not available')),
      );
      return;
    }

    final Uri uri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open dialer')),
      );
    }
  }

  Future<void> _loadAddress() async {
    final address = await authPref.getAddress();
    final addressType = await authPref.getAddressType();

    if (!mounted) return;

    setState(() {
      _address = address ?? "";
      _addressType = addressType ?? "";
    });
  }

  void _fetchHomeData() async {
    //foodCategoriesCubit.fetchHomeCategories();
    await Future.delayed(
        const Duration(milliseconds: 100)); // Delay for 500 milliseconds
    if (mounted) {
      context.read<FeatchProfileDataCubit>().featchProfileDataNew();
      restaurentsAndBestSellCubit.fetchDealsResto();
    }

    // await Future.delayed(const Duration(milliseconds: 2000)); // Delay for 600 milliseconds
    // restaurentsAndBestSellCubit.featchBestSellingResto();

    await Future.delayed(
        const Duration(milliseconds: 500)); // Delay for 700 milliseconds
    if (mounted) {
      loadMoreRestaurentsCubit.fetchMoreRestaurents(pageToLoad: 1);
      context.read<AddToCartCubit>().setInitialState();
    }

    // cartCountBlocInstance =
    //     CartCountBloc(cartCountRespository: CartCountRespository())
    //       ..add(getCartCount());
    // addToCartCubitInstance = BlocProvider.of<AddToCartCubit>(context);
    // addToCartCubitInstance.setInitialState();
    // context.read<OffersForYouCubit>().featchOffersBanner();
  }

  void _fetchHomeMoreData() async {
    setState(() {
      highestPageScrolled = 1;
      highestPageLoaded = 1;
    });
    context.read<SubscriptionCubit>().fetchSubscriptionList();
    context.read<FoodHomeBannersCubit>().fetchMemberBanner();
    context.read<FoodHomeBannersCubit>().fetchFirstHomeBanners();
    context.read<FoodHomeBannersCubit>().fetchHomePageSupport();
    context.read<FoodHomeBannersCubit>().fetchSecondHomeBanners();
    context.read<MyAllOrdersCubit>().fetchAllOrder(
          type: 'Upcoming',
        );
    await Future.delayed(const Duration(milliseconds: 200));
    restaurentsAndBestSellCubit.fetchDealsResto();
    //  await Future.delayed(const Duration(milliseconds: 2000));
    // restaurentsAndBestSellCubit.featchBestSellingResto();
    await Future.delayed(const Duration(milliseconds: 300));
    loadMoreRestaurentsCubit.fetchMoreRestaurents(pageToLoad: 1);
    context.read<CartCountBloc>().add(getCartCount());
    context.read<AddToCartCubit>().setInitialState();
  }

  @override
  void initState() {
    _loadAddress();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 2),
    );

    context.read<SubscriptionCubit>().fetchSubscriptionList();
    context.read<VersionControlCubit>().fetchRepository();
    context.read<FoodHomeBannersCubit>().fetchMemberBanner();
    context.read<FoodHomeBannersCubit>().fetchFirstHomeBanners();

    context.read<FoodHomeBannersCubit>().fetchSecondHomeBanners();
    // foodCategoriesCubit =
    //     FoodCategoriesCubit(context.read<FoodHomeRepository>());

    context.read<MyAllOrdersCubit>().fetchAllOrder(
          type: 'Upcoming',
        );
    restaurentsAndBestSellCubit =
        RestaurentsAndBestSellCubit(context.read<FoodHomeRepository>());
    loadMoreRestaurentsCubit =
        LoadMoreRestaurentsCubit(context.read<FoodHomeRepository>());
    _fetchHomeData();
    context.read<CartCountBloc>().add(getCartCount());

    context.read<AddToCartCubit>().setInitialState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      restaurentListScrollController.addListener(() {
        if (restaurentListScrollController.position.atEdge) {
          bool isBottom = restaurentListScrollController.position.pixels != 0;

          if (isBottom) {
            // Calculate current page based on scroll offset
            // Assuming each page has a fixed height or item count

            double scrollOffset = restaurentListScrollController.offset;
            double pageHeight = 600; // Example: height per page or approximate
            int currentScrolledPage = (scrollOffset / pageHeight).floor() + 1;

            // Update highest page scrolled if new
            if (currentScrolledPage > highestPageScrolled) {
              highestPageScrolled = currentScrolledPage;
            }

            // Load next page only if user has scrolled past (highestPageLoaded + 2)
            if (highestPageScrolled >= highestPageLoaded + 2) {
              // Load the next page
              highestPageLoaded += 1;

              loadMoreRestaurentsCubit.fetchMoreRestaurents(
                loadMoreData: true,
                pageToLoad: highestPageLoaded,
              );
            }
          }
        }
      });
    });

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _confettiController.dispose();
    restaurentListScrollController.dispose();
  }

  void _showWinnerPopup() {
    setState(() {
      _showPopup = true;
    });
    _confettiController.play();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        //BlocProvider.value(value: foodHomeBannersCubit),
        //BlocProvider.value(value: foodCategoriesCubit),
        BlocProvider.value(value: restaurentsAndBestSellCubit),
        BlocProvider.value(value: loadMoreRestaurentsCubit),
      ],
      child: BlocConsumer<VersionControlCubit, VersionControlState>(
        listener: (context, versionState) {
          print("$versionState");
          if (versionState.dataLoading == true) {
            if (versionState.versionControlData != null) {
              print(versionState.versionControlData!.errCode);
              if (versionState.versionControlData!.errCode == 'invalid') {
                Future.delayed(const Duration(milliseconds: 500), () {
                  versionControl(
                      context,
                      versionState.versionControlData!.message,
                      Platform.isAndroid
                          ? versionState.versionControlData!.userAndroidAppLink
                          : versionState.versionControlData!.userIosAppLink,
                      versionState.versionControlData!.forceUpdate);
                });
              }
            }
          }
        },
        builder: (context, versionState) {
          return BlocBuilder<InternetCheckCubit, InternetCheckState>(
            builder: (context, internetCheckState) {
              if (internetCheckState.disconnected) {
                return const NoInterNetScreen();
              } else {
                return Scaffold(
                  appBar: PreferredSize(
                    preferredSize: const Size.fromHeight(120), // ✅ PERFECT

                    child: _foodHomeHeaderContent(),
                  ),
                  backgroundColor: Colors.white,
                  floatingActionButtonLocation:
                      FloatingActionButtonLocation.endFloat,
                  floatingActionButton: Padding(
                    padding: const EdgeInsets.only(bottom: 80), // 👈 IMPORTANT
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Support action buttons: WhatsApp and Call

                        BlocBuilder<FoodHomeBannersCubit, FoodHomeBannersState>(
                          builder: (context, bannerState) {
                            return bannerState.supportLoad == true ||
                                    bannerState.homePageSupportModel == null ||
                                    bannerState.homePageSupportModel.data
                                            .contactNumber ==
                                        ''
                                ? const SizedBox.shrink()
                                : Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      // WhatsApp button
                                      Container(
                                        margin: const EdgeInsets.only(
                                            bottom: 8.0, right: 4.0),
                                        decoration: const BoxDecoration(
                                            color: Colors.green,
                                            shape: BoxShape.circle),
                                        child: FloatingActionButton(
                                          heroTag: 'whatsapp_fab',
                                          backgroundColor: Colors.green,
                                          onPressed: () => _launchWhatsApp(
                                              context,
                                              bannerState.homePageSupportModel!
                                                  .data.whatsappContactNumber),
                                          child: Image.asset(
                                              'assets/images/whatsapp.png'),
                                        ),
                                      ),
                                      // Call button
                                      Container(
                                        margin: const EdgeInsets.only(
                                            bottom: 8.0, right: 4.0),
                                        child: FloatingActionButton(
                                          heroTag: 'call_fab',
                                          backgroundColor: Colors.pink,
                                          onPressed: () => _launchPhone(
                                              context,
                                              bannerState.homePageSupportModel!
                                                  .data.contactNumber),
                                          child: const Icon(Icons.call),
                                        ),
                                      ),
                                    ],
                                  );
                          },
                        ),

                        BlocBuilder<CartCountBloc, CartCountState>(
                          bloc: context.read<CartCountBloc>(),
                          builder: (context, cartCountState) {
                            if (cartCountState
                                is cartCountDetailsLoadedSuccess) {
                              var cartCountSubtotal =
                                  cartCountState.cartCountModel.subTotal;
                              var cartCountCount =
                                  cartCountState.cartCountModel.count;
                              return Padding(
                                padding: const EdgeInsets.only(left: 30.0),
                                child: ViewCartWidget(
                                    from: "home",
                                    addToCartCubitInstance:
                                        context.read<AddToCartCubit>(),
                                    cartCountCount: cartCountCount,
                                    onTap: () {
                                      print('Hello');
                                      // Navigator.pop(context);
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  const GetCartTestScreeen(
                                                    fromScreen: 'home',
                                                  )));
                                    },
                                    cartCountSubtotal: cartCountSubtotal),
                              );
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                        BlocBuilder<MyAllOrdersCubit, MyAllOrdersState>(
                          builder: (context, state) {
                            if (state.error != null) {
                              return const SizedBox.shrink();
                            } else if (state.dataLoading) {
                              return const SizedBox.shrink();
                            } else if (state.allOrdersResponseModel == null) {
                              return const SizedBox.shrink();
                            } else {
                              final logs = state.allOrdersResponseModel;
                              return logs!.results.isEmpty
                                  ? const SizedBox.shrink()
                                  : SizedBox(
                                      height: 60,
                                      child: ListView.builder(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8),
                                        scrollDirection: Axis.horizontal,
                                        physics: const BouncingScrollPhysics(),
                                        itemCount: logs.results.length,
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                          return AnimatedContainer(
                                            duration: const Duration(
                                                milliseconds: 50),
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.9, // Set the desired width here
                                            child: InkWell(
                                              onTap: () {
                                                Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            UpcomingOrderScreen(
                                                                arguments: logs
                                                                    .results[
                                                                        index]
                                                                    .refId)));
                                              },
                                              child: Card(
                                                color: Colors.white,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                child: Row(
                                                  children: [
                                                    const SizedBox(
                                                      width: 10,
                                                    ),
                                                    Image.asset(
                                                      'assets/food_restaurant/giphy_.gif',
                                                      fit: BoxFit.cover,
                                                    ),
                                                    const SizedBox(
                                                      width: 5,
                                                    ),
                                                    Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        CommonProximaNovaTextWidget(
                                                          text:
                                                              'Order ID :${logs.results[index].refId}',
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 12,
                                                        ),
                                                        CommonProximaNovaTextWidget(
                                                          text: logs
                                                              .results[index]
                                                              .serviceStatus,
                                                          color: Colors.orange,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          fontSize: 13,
                                                        ),
                                                      ],
                                                    ),
                                                    const SizedBox(
                                                      width: 3,
                                                    ),
                                                    Card(
                                                      elevation: 0,
                                                      shape:
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5.0),
                                                      ),
                                                      color: ApplicationColours
                                                          .blackColor,
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 10,
                                                                vertical: 3),
                                                        child:
                                                            CommonProximaNovaTextWidget(
                                                          text:
                                                              'Price\n₹${logs.results[index].grandTotal}',
                                                          color:
                                                              ApplicationColours
                                                                  .whiteColor,
                                                          fontSize: 11,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  /* appBar: AppBar(
                          backgroundColor: Colors.white,
                          elevation: 0,
                          automaticallyImplyLeading: true,
                          leading: IconButton(
                              onPressed: () {
                                GoRouter.of(context)
                                    .pushReplacementNamed(MainHomeBottomBarScreen.routeName);
                              },
                              icon: SvgPicture.asset(SVGAssetsImages.leftArrow)),
                          leadingWidth: 40,
                          titleSpacing: 0.0,
                          actions: [
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => const SupportScreen()));
                              },
                              child: Container(
                                  height: 30,
                                  width: 30,
                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: ApplicationColours.blackColor,
                                          blurRadius: 2.0,
                                        ),
                                      ]),
                                  child: SvgPicture.asset(SVGAssetsImages.supportIcon)),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => const Notifications()));
                              },
                              child: Container(
                                  margin: const EdgeInsets.symmetric(horizontal: 6),
                                  height: 30,
                                  width: 30,
                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: ApplicationColours.blackColor,
                                          blurRadius: 2.0,
                                        ),
                                      ]),
                                  child: SvgPicture.asset(SVGAssetsImages.notificationIcon)),
                            ),
                            BlocBuilder<FeatchProfileDataCubit, FeatchProfileDataState>(
                              builder: (context, featchProfileDataState) {
                                if (featchProfileDataState.dataLoading) {
                                  return ThemeSpinner(color: ApplicationColours.lightGrey);
                                } else if (featchProfileDataState.error != null) {
                                  return InkWell(
                                    onTap: () {
                                      GoRouter.of(context).pushNamed(SignUpScreen.routeName);
                                    },
                                    child: Container(
                                        margin: const EdgeInsets.only(right: 10),
                                        height: 30,
                                        width: 30,
                                        decoration: const BoxDecoration(
                                          color: Colors.black,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Center(
                                            child: CommonProximaNovaTextWidget(
                                          text: 'G',
                                          color: ApplicationColours.whiteColor,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ))),
                                  );
                                } else {
                                  final profileData = featchProfileDataState.profileDataModel;
                        
                                  String formattedName = '';
                                  if (profileData != null &&
                                      profileData.customerName.isNotEmpty) {
                                    final nameParts =
                                        profileData.customerName.split(' ');
                                    if (nameParts.length == 1) {
                                      // If only one word, take the first letter
                                      formattedName = nameParts[0][0].toUpperCase();
                                    } else {
                                      // If multiple words, take the first letter of each word
                                      formattedName = nameParts
                                          .map((part) => part[0].toUpperCase())
                                          .join('');
                                    }
                                    // Take only the first two characters
                                    if (formattedName.length > 1) {
                                      formattedName = formattedName.substring(0, 2);
                                    }
                                  }
                        
                                  return Container(
                                    margin: const EdgeInsets.only(right: 10),
                                    height: 30,
                                    width: 30,
                                    decoration: const BoxDecoration(
                                      color: Colors.black,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: CommonProximaNovaTextWidget(
                                        text: formattedName,
                                        color: ApplicationColours.whiteColor,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  );
                                }
                              },
                            ),
                          ],
                          title: Row(
                            children: [
                              const SizedBox(
                                width: 5,
                              ),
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
                                      GoRouter.of(context).pushNamed(LoginScreen.routeName);
                                    } else {
                                      GoRouter.of(context).pushNamed(
                                        AddressBookDataScreen.routeName,
                                        extra: 'trimmit_main',
                                      );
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
                            child: InkWell(
                              onTap: () {
                                // Navigator.pushNamed(
                                //     context, RoutesConstant.loadMoreSearchScreen);
                              },
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(left: 10.0, right: 10.0, bottom: 5.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.black), // Add black border here
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  child: TextFormField(
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  const LoadMoreSearchScreen()));
                                    },
                                    readOnly: true,
                                    decoration: InputDecoration(
                                      fillColor: Colors.white,
                                      filled: true,
                                      contentPadding: const EdgeInsets.all(12.0),
                                      prefixIcon: IconButton(
                                        icon: const Icon(Icons.search),
                                        onPressed: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      const LoadMoreSearchScreen()));
                                        },
                                      ),
                                      border: UnderlineInputBorder(
                                          borderSide: const BorderSide(
                                              color: ApplicationColours.blackColor),
                                          borderRadius: BorderRadius.circular(8.0)),
                                      hintText: 'Search Food, Resturant many more',
                                      hintStyle: const TextStyle(
                                        color: Color.fromARGB(255, 0, 0, 0),
                                        fontSize: 13,
                                        fontFamily: ApplicationFont.manropeFontFamily,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                         */
                  body: RefreshIndicator(
                    onRefresh: () async => _fetchHomeMoreData(),
                    child: Stack(
                      children: [
                        BlocBuilder<LoadMoreRestaurentsCubit,
                            LoadMoreRestaurentsState>(
                          builder: (context, restaurentsState) {
                            return BlocBuilder<RestaurentsAndBestSellCubit,
                                RestaurentsAndBestSellState>(
                              builder: (context, bestSellstate) {
                                return BlocBuilder<FoodCategoriesCubit,
                                    FoodCategoriesState>(
                                  builder: (context, categoriesState) {
                                    return BlocBuilder<FoodHomeBannersCubit,
                                        FoodHomeBannersState>(
                                      builder: (context, foodHomeBannersState) {
                                        return BlocBuilder<
                                            FeatchProfileDataCubit,
                                            FeatchProfileDataState>(
                                          builder: (context, profileDataState) {
                                            return bestSellstate
                                                        .dealsRestaurentHomeResponseModel ==
                                                    null
                                                ? const ThemeSpinner()
                                                : profileDataState.dataLoading == false &&
                                                        categoriesState.dataLoading ==
                                                            false &&
                                                        bestSellstate
                                                                .dataLoadingBestSell ==
                                                            false &&
                                                        foodHomeBannersState
                                                                .memberBannerLoad ==
                                                            false &&
                                                        bestSellstate
                                                                .dataLoadingDeals ==
                                                            false &&
                                                        foodHomeBannersState
                                                                .dataLoadingFirst ==
                                                            false &&
                                                        foodHomeBannersState
                                                                .dataLoadingSecond ==
                                                            false &&
                                                        restaurentsState
                                                                .dataLoading ==
                                                            false &&
                                                        bestSellstate.dealsRestaurentHomeResponseModel !=
                                                            null &&
                                                        bestSellstate
                                                                .dealsRestaurentHomeResponseModel!
                                                                .errCode ==
                                                            'CITY_INACTIVE'
                                                    ? ComingSoonImageWidget(
                                                        image: bestSellstate
                                                            .dealsRestaurentHomeResponseModel!
                                                            .image,
                                                        title: bestSellstate
                                                            .dealsRestaurentHomeResponseModel!
                                                            .title,
                                                        message: bestSellstate
                                                            .dealsRestaurentHomeResponseModel!
                                                            .message)
                                                    : Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                top: 15.0),
                                                        child:
                                                            SingleChildScrollView(
                                                          controller: profileDataState.dataLoading ||
                                                                  categoriesState
                                                                      .dataLoading ||
                                                                  bestSellstate
                                                                      .dataLoadingBestSell ||
                                                                  foodHomeBannersState
                                                                      .memberBannerLoad ||
                                                                  bestSellstate
                                                                      .dataLoadingDeals ||
                                                                  foodHomeBannersState
                                                                      .dataLoadingFirst ||
                                                                  foodHomeBannersState
                                                                      .dataLoadingSecond ||
                                                                  restaurentsState
                                                                      .dataLoading ||
                                                                  restaurentsState
                                                                          .errorRestaurents !=
                                                                      null ||
                                                                  bestSellstate
                                                                          .errorBestSell !=
                                                                      null ||
                                                                  bestSellstate
                                                                          .errorDeals !=
                                                                      null
                                                              ? null
                                                              : restaurentListScrollController,
                                                          child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Padding(
                                                                  padding: const EdgeInsets
                                                                      .only(
                                                                      left: 8.0,
                                                                      right:
                                                                          8.0),
                                                                  child: BlocBuilder<
                                                                      FoodHomeBannersCubit,
                                                                      FoodHomeBannersState>(
                                                                    builder:
                                                                        (context,
                                                                            foodHomeBannersState) {
                                                                      if (foodHomeBannersState
                                                                          .memberBannerLoad) {
                                                                        return CarouselSlider
                                                                            .builder(
                                                                          itemCount:
                                                                              3,
                                                                          options:
                                                                              CarouselOptions(
                                                                            height:
                                                                                140,
                                                                            viewportFraction:
                                                                                1,
                                                                            aspectRatio:
                                                                                16 / 9,
                                                                            autoPlay:
                                                                                true,
                                                                          ),
                                                                          itemBuilder: (context,
                                                                              index,
                                                                              realIndex) {
                                                                            return Padding(
                                                                              padding: const EdgeInsets.symmetric(horizontal: 5),
                                                                              child: ClipRRect(
                                                                                borderRadius: BorderRadius.circular(15),
                                                                                child: orderShimmer(
                                                                                  height: 100,
                                                                                  width: MediaQuery.of(context).size.width,
                                                                                ),
                                                                              ),
                                                                            );
                                                                          },
                                                                        );
                                                                      } else if (foodHomeBannersState
                                                                              .error !=
                                                                          null) {
                                                                        return const SizedBox
                                                                            .shrink();
                                                                      } else {
                                                                        final banners =
                                                                            foodHomeBannersState.memberBannerModel;

                                                                        return banners ==
                                                                                null
                                                                            ? const SizedBox.shrink()
                                                                            : banners.data.isMembership == true
                                                                                ? const SizedBox.shrink()
                                                                                : BlocListener<SubscriptionCubit, SubscriptionState>(
                                                                                    listener: (context, subscriptionState) {
                                                                                      if (subscriptionState.paymentSucess == true) {
                                                                                        Navigator.pop(context);
                                                                                        _showWinnerPopup();
                                                                                        context.read<FoodHomeBannersCubit>().fetchMemberBanner();
                                                                                      }
                                                                                      // TODO: implement listener
                                                                                    },
                                                                                    child: GestureDetector(
                                                                                      onTap: () {
                                                                                        // _showWinnerPopup();

                                                                                        showModalBottomSheet(
                                                                                          context: context,
                                                                                          isScrollControlled: true,
                                                                                          shape: const RoundedRectangleBorder(
                                                                                            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                                                                                          ),
                                                                                          builder: (context) => const MembershipBottomSheet(
                                                                                            fromSelected: 'home',
                                                                                          ),
                                                                                        );
                                                                                      },
                                                                                      child: SizedBox(
                                                                                        height: 100,
                                                                                        child: ClipRRect(
                                                                                          borderRadius: BorderRadius.circular(10),
                                                                                          child: NetworkImageWidget(
                                                                                            image: banners.data.image,
                                                                                            width: double.infinity,
                                                                                            fit: BoxFit.cover,
                                                                                          ),
                                                                                        ).animate().flipH(duration: 700.ms).fadeIn(duration: 300.ms),
                                                                                      ),
                                                                                    ),
                                                                                  );
                                                                        // FirstBannersWidget(
                                                                        //     foodHomeBannersTopListModel: banners);
                                                                      }
                                                                    },
                                                                  ),
                                                                ),
                                                                Padding(
                                                                  padding: const EdgeInsets
                                                                      .only(
                                                                      top: 15.0,
                                                                      left: 8.0,
                                                                      right:
                                                                          8.0),
                                                                  child: BlocBuilder<
                                                                      FoodHomeBannersCubit,
                                                                      FoodHomeBannersState>(
                                                                    builder:
                                                                        (context,
                                                                            foodHomeBannersState) {
                                                                      if (foodHomeBannersState
                                                                          .dataLoadingFirst) {
                                                                        return CarouselSlider
                                                                            .builder(
                                                                          itemCount:
                                                                              3,
                                                                          options:
                                                                              CarouselOptions(
                                                                            height:
                                                                                140,
                                                                            viewportFraction:
                                                                                1,
                                                                            aspectRatio:
                                                                                16 / 9,
                                                                            autoPlay:
                                                                                true,
                                                                          ),
                                                                          itemBuilder: (context,
                                                                              index,
                                                                              realIndex) {
                                                                            return Padding(
                                                                              padding: const EdgeInsets.symmetric(horizontal: 5),
                                                                              child: ClipRRect(
                                                                                borderRadius: BorderRadius.circular(15),
                                                                                child: orderShimmer(
                                                                                  height: 100,
                                                                                  width: MediaQuery.of(context).size.width,
                                                                                ),
                                                                              ),
                                                                            );
                                                                          },
                                                                        );
                                                                      } else if (foodHomeBannersState
                                                                              .error !=
                                                                          null) {
                                                                        return const SizedBox
                                                                            .shrink();
                                                                      } else {
                                                                        final banners =
                                                                            foodHomeBannersState.foodHomeBannersTopListModel;
                                                                        return banners.topBannersList.isEmpty
                                                                            ? const SizedBox.shrink()
                                                                            : BannerSliderWidget(
                                                                                length: banners.topBannersList.length,
                                                                                onPageChanged: (index, reason) {
                                                                                  if (mounted) {
                                                                                    setState(() {
                                                                                      _firstCurrentIndex = index;
                                                                                    });
                                                                                  }
                                                                                },
                                                                                currentIndex: _firstCurrentIndex,
                                                                                image: banners.topBannersList[_firstCurrentIndex].image,
                                                                              );
                                                                      }
                                                                    },
                                                                  ),
                                                                ),
                                                                Padding(
                                                                  padding: const EdgeInsets
                                                                      .only(
                                                                      left: 8.0,
                                                                      right:
                                                                          8.0),
                                                                  child: Column(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .start,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Padding(
                                                                        padding:
                                                                            EdgeInsets.only(top: 10),
                                                                        child:
                                                                            CommonProximaNovaTextWidget(
                                                                          fontSize:
                                                                              14,
                                                                          text:
                                                                              'Food you are craving for',
                                                                          color:
                                                                              ApplicationColours.headingColor,
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                        ),
                                                                      ),
                                                                      const SizedBox(
                                                                          height:
                                                                              10),
                                                                      BlocBuilder<
                                                                          FoodCategoriesCubit,
                                                                          FoodCategoriesState>(
                                                                        builder:
                                                                            (context,
                                                                                foodCategoriesState) {
                                                                          if (foodCategoriesState.error !=
                                                                              null) {
                                                                            return Text(foodCategoriesState.error!);
                                                                          } else if (foodCategoriesState
                                                                              .dataLoading) {
                                                                            return GridView.builder(
                                                                              physics: const NeverScrollableScrollPhysics(),
                                                                              shrinkWrap: true,
                                                                              itemCount: 8,
                                                                              padding: const EdgeInsets.symmetric(horizontal: 15),
                                                                              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                                                                                crossAxisSpacing: 15,
                                                                                mainAxisSpacing: 12,
                                                                                mainAxisExtent: 90,
                                                                                childAspectRatio: 100,
                                                                                maxCrossAxisExtent: 80,
                                                                              ),
                                                                              itemBuilder: (context, index) {
                                                                                return Column(
                                                                                  mainAxisSize: MainAxisSize.min,
                                                                                  children: [
                                                                                    buildSimmer(
                                                                                        child: const CircleAvatar(
                                                                                      radius: 35,
                                                                                    )),
                                                                                    6.ph,
                                                                                    buildSimmer1(width: 35, height: 7),
                                                                                  ],
                                                                                );
                                                                              },
                                                                            );
                                                                          } else {
                                                                            final categories =
                                                                                foodCategoriesState.foodCategoriesResponseModel;
                                                                            return categories == null
                                                                                ? const SizedBox.shrink()
                                                                                : categories!.categoryData.isEmpty
                                                                                    ? const SizedBox.shrink()
                                                                                    : GridView.builder(
                                                                                        physics: const NeverScrollableScrollPhysics(),
                                                                                        shrinkWrap: true,
                                                                                        itemCount: categories.categoryData.length > 7 ? 8 : categories.categoryData.length, // Update itemCount
                                                                                        padding: const EdgeInsets.all(0),
                                                                                        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                                                                                          crossAxisSpacing: 15,
                                                                                          mainAxisSpacing: 12,
                                                                                          mainAxisExtent: 100,
                                                                                          childAspectRatio: 120,
                                                                                          maxCrossAxisExtent: 80,
                                                                                        ),
                                                                                        itemBuilder: (context, index) {
                                                                                          if (index < 7) {
                                                                                            // Show only the first seven items
                                                                                            return Column(
                                                                                              children: [
                                                                                                HMCategoriesWidget(
                                                                                                  onTapCat: () {
                                                                                                    Navigator.push(context, MaterialPageRoute(builder: (context) => FilterRestoLoadMoreScreen(id: categories.categoryData[index].id, title: categories.categoryData[index].name, image: categories.categoryData[index].image)));
                                                                                                  },
                                                                                                  imageUrl: categories.categoryData[index].image,
                                                                                                  categoriName: categories.categoryData[index].name,
                                                                                                ),
                                                                                                2.ph,
                                                                                                CommonProximaNovaTextWidget(
                                                                                                  text: categories.categoryData[index].name,
                                                                                                  textAlign: TextAlign.center,
                                                                                                  maxLines: 2,
                                                                                                  textOverflow: TextOverflow.ellipsis,
                                                                                                  fontSize: 10,
                                                                                                  fontWeight: FontWeight.w400,
                                                                                                  color: Colors.black,
                                                                                                )
                                                                                              ],
                                                                                            );
                                                                                          } else if (index == 7) {
                                                                                            // Show More button
                                                                                            return Column(
                                                                                              children: [
                                                                                                HMMoreCategoriesWidget(
                                                                                                  onTapMore: () {
                                                                                                    Navigator.push(context, MaterialPageRoute(builder: (context) => const CategoriesScreen()));
                                                                                                  },
                                                                                                ),
                                                                                                2.ph,
                                                                                                const CommonProximaNovaTextWidget(
                                                                                                  text: 'All Categories',
                                                                                                  fontSize: 10,
                                                                                                  color: ApplicationColours.blackColor,
                                                                                                  fontWeight: FontWeight.w400,
                                                                                                ),
                                                                                              ],
                                                                                            );
                                                                                          } else {
                                                                                            return const SizedBox(); // Return empty container for indices beyond 7
                                                                                          }
                                                                                        },
                                                                                      );
                                                                          }
                                                                        },
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                    height: 10),
                                                                Padding(
                                                                  padding: const EdgeInsets
                                                                      .only(
                                                                      left: 8.0,
                                                                      right:
                                                                          8.0),
                                                                  child: BlocBuilder<
                                                                      FoodHomeBannersCubit,
                                                                      FoodHomeBannersState>(
                                                                    builder:
                                                                        (context,
                                                                            foodHomeBannersState) {
                                                                      if (foodHomeBannersState
                                                                              .error !=
                                                                          null) {
                                                                        return const SizedBox
                                                                            .shrink();
                                                                      } else if (foodHomeBannersState
                                                                          .dataLoadingSecond) {
                                                                        return const BannerShimmer();
                                                                      } else {
                                                                        final banners =
                                                                            foodHomeBannersState.foodHomeBannersSecondListModel;
                                                                        return banners.topBannersSecondList.isEmpty
                                                                            ? const SizedBox.shrink()
                                                                            : BannerSliderWidget(
                                                                                length: banners.topBannersSecondList.length,
                                                                                onPageChanged: (index, reason) {
                                                                                  setState(() {
                                                                                    _currentIndex = index;
                                                                                  });
                                                                                },
                                                                                currentIndex: _currentIndex,
                                                                                image: banners.topBannersSecondList[_currentIndex].image,
                                                                              );
                                                                        // SecondBannersWidget(
                                                                        //     foodHomeBannersSecondListModel: banners,
                                                                        //   );
                                                                      }
                                                                    },
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                    height: 10),
                                                                Padding(
                                                                  padding: const EdgeInsets
                                                                      .only(
                                                                      left: 8.0,
                                                                      right:
                                                                          8.0),
                                                                  child: BlocBuilder<
                                                                      RestaurentsAndBestSellCubit,
                                                                      RestaurentsAndBestSellState>(
                                                                    builder:
                                                                        (context,
                                                                            dealsState) {
                                                                      if (dealsState
                                                                          .dataLoadingDeals) {
                                                                        return SizedBox(
                                                                          height:
                                                                              MediaQuery.of(context).size.height * 0.28,
                                                                          child:
                                                                              ListView.builder(
                                                                            scrollDirection:
                                                                                Axis.horizontal,
                                                                            physics:
                                                                                const BouncingScrollPhysics(),
                                                                            shrinkWrap:
                                                                                true,
                                                                            itemCount:
                                                                                3, // Replace with your actual data
                                                                            itemBuilder:
                                                                                (context, index) {
                                                                              return orderShimmer(
                                                                                height: 100,
                                                                                width: MediaQuery.of(context).size.width,
                                                                              );
                                                                            },
                                                                          ),
                                                                        );
                                                                      } else if (dealsState
                                                                              .errorDeals !=
                                                                          null) {
                                                                        return const SizedBox
                                                                            .shrink();
                                                                      } else {
                                                                        final deals =
                                                                            dealsState.dealsRestaurentHomeResponseModel;
                                                                        if (deals !=
                                                                            null) {
                                                                          return deals.results.isEmpty
                                                                              ? const SizedBox.shrink()
                                                                              : Column(
                                                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                                  children: [
                                                                                    Padding(
                                                                                      padding: const EdgeInsets.only(bottom: 5, left: 8, right: 8),
                                                                                      child: CommonProximaNovaTextWidget(
                                                                                        text: 'Hot Deals',
                                                                                        color: ApplicationColours.headingColor,
                                                                                        fontWeight: FontWeight.bold,
                                                                                      ),
                                                                                    ),
                                                                                    SizedBox(
                                                                                      height: MediaQuery.of(context).size.height * 0.31,
                                                                                      child: ListView.builder(
                                                                                        scrollDirection: Axis.horizontal,
                                                                                        physics: const BouncingScrollPhysics(),
                                                                                        shrinkWrap: true,
                                                                                        itemCount: deals.results.length, // Replace with your actual data
                                                                                        itemBuilder: (context, index) {
                                                                                          final resto = deals.results[index];
                                                                                          return HotDealsWidget(
                                                                                              type: 'hot',
                                                                                              note: resto.note,
                                                                                              offAmount: resto.discountOffer,
                                                                                              offAmountUpto: resto.discountAmoutUpto,
                                                                                              displayImage: resto.displayImage,
                                                                                              rating: resto.rating,
                                                                                              showRating: resto.showRating,
                                                                                              restaurantName: resto.restaurantName,
                                                                                              displayAddress: resto.displayAddress,
                                                                                              cuisineTypes: resto.cuisineTypes,
                                                                                              isOpened: resto.isOpened,
                                                                                              isOnline: resto.isOnline,
                                                                                              onTap: () {
                                                                                                Navigator.push(context, MaterialPageRoute(builder: (context) => RestaurantViewScreen(arguments: resto.seoUrl)));
                                                                                              });
                                                                                        },
                                                                                      ),
                                                                                    ),
                                                                                  ],
                                                                                );
                                                                        } else {
                                                                          return const SizedBox
                                                                              .shrink();
                                                                        }
                                                                      }
                                                                    },
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                    height: 10),
                                                                Padding(
                                                                  padding: const EdgeInsets
                                                                      .only(
                                                                      left: 8.0,
                                                                      right:
                                                                          8.0),
                                                                  child: BlocBuilder<
                                                                      RestaurentsAndBestSellCubit,
                                                                      RestaurentsAndBestSellState>(
                                                                    builder:
                                                                        (context,
                                                                            bestSellState) {
                                                                      if (bestSellState
                                                                          .dataLoadingBestSell) {
                                                                        return SizedBox(
                                                                          height:
                                                                              MediaQuery.of(context).size.height * 0.28,
                                                                          child:
                                                                              ListView.builder(
                                                                            scrollDirection:
                                                                                Axis.horizontal,
                                                                            physics:
                                                                                const BouncingScrollPhysics(),
                                                                            shrinkWrap:
                                                                                true,
                                                                            itemCount:
                                                                                3, // Replace with your actual data
                                                                            itemBuilder:
                                                                                (context, index) {
                                                                              return orderShimmer(
                                                                                height: 100,
                                                                                width: MediaQuery.of(context).size.width,
                                                                              );
                                                                            },
                                                                          ),
                                                                        );
                                                                      } else if (bestSellState
                                                                              .errorBestSell !=
                                                                          null) {
                                                                        return const SizedBox
                                                                            .shrink();
                                                                      } else {
                                                                        final bestSellData =
                                                                            bestSellState.bestSellingRestaurentTestResponseModel;

                                                                        if (bestSellData !=
                                                                            null) {
                                                                          return bestSellData.results.isEmpty
                                                                              ? const SizedBox.shrink()
                                                                              : Column(
                                                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                                  children: [
                                                                                    Padding(
                                                                                      padding: const EdgeInsets.only(bottom: 5, left: 8, right: 8),
                                                                                      child: CommonProximaNovaTextWidget(
                                                                                        text: 'Best Selling Today',
                                                                                        color: ApplicationColours.headingColor,
                                                                                        fontWeight: FontWeight.bold,
                                                                                      ),
                                                                                    ),
                                                                                    SizedBox(
                                                                                      height: 290,
                                                                                      child: ListView.builder(
                                                                                        scrollDirection: Axis.horizontal,
                                                                                        physics: const BouncingScrollPhysics(),
                                                                                        shrinkWrap: true,
                                                                                        itemCount: bestSellData.results.length, // Replace with your actual data
                                                                                        itemBuilder: (context, index) {
                                                                                          final resto = bestSellData.results[index];
                                                                                          return HotDealsWidget(
                                                                                              type: "bestSelling",
                                                                                              note: resto.note,
                                                                                              offAmount: resto.discountOffer,
                                                                                              offAmountUpto: resto.discountAmoutUpto,
                                                                                              displayImage: resto.displayImage,
                                                                                              rating: resto.rating,
                                                                                              showRating: resto.showRating,
                                                                                              restaurantName: resto.restaurantName,
                                                                                              displayAddress: resto.displayAddress,
                                                                                              cuisineTypes: resto.cuisineTypes,
                                                                                              isOpened: resto.isOpened,
                                                                                              isOnline: resto.isOnline,
                                                                                              onTap: () {
                                                                                                Navigator.push(context, MaterialPageRoute(builder: (context) => RestaurantViewScreen(arguments: resto.seoUrl)));
                                                                                              });
                                                                                        },
                                                                                      ),
                                                                                    ),
                                                                                  ],
                                                                                );
                                                                        } else {
                                                                          return const SizedBox
                                                                              .shrink();
                                                                        }
                                                                      }
                                                                    },
                                                                  ),
                                                                ),
                                                                Padding(
                                                                  padding: const EdgeInsets
                                                                      .only(
                                                                      left: 8.0,
                                                                      right:
                                                                          8.0),
                                                                  child: BlocBuilder<
                                                                      LoadMoreRestaurentsCubit,
                                                                      LoadMoreRestaurentsState>(
                                                                    builder:
                                                                        (context,
                                                                            restaurentsHomeTestState) {
                                                                      if (restaurentsHomeTestState
                                                                          .dataLoading) {
                                                                        return SizedBox(
                                                                          height:
                                                                              MediaQuery.of(context).size.height * 0.30,
                                                                          child:
                                                                              ListView.builder(
                                                                            scrollDirection:
                                                                                Axis.horizontal,
                                                                            physics:
                                                                                const BouncingScrollPhysics(),
                                                                            shrinkWrap:
                                                                                true,
                                                                            itemCount:
                                                                                3, // Replace with your actual data
                                                                            itemBuilder:
                                                                                (context, index) {
                                                                              return orderShimmer(
                                                                                height: 100,
                                                                                width: MediaQuery.of(context).size.width,
                                                                              );
                                                                            },
                                                                          ),
                                                                        );
                                                                      } else if (restaurentsHomeTestState
                                                                              .errorRestaurents !=
                                                                          null) {
                                                                        return Text(
                                                                            restaurentsHomeTestState.errorRestaurents!);
                                                                      } else {
                                                                        final logs =
                                                                            restaurentsHomeTestState.moreRestaurentResponseModel;
                                                                        if (logs !=
                                                                            null) {
                                                                          return logs.results.isNotEmpty
                                                                              ? Column(
                                                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                                  children: [
                                                                                    Padding(
                                                                                      padding: const EdgeInsets.only(top: 8.0, left: 8.0, right: 8.0),
                                                                                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                                                                        CommonProximaNovaTextWidget(text: 'Nearby Restaurants', color: ApplicationColours.headingColor, fontWeight: FontWeight.bold, fontSize: 15),
                                                                                        InkWell(
                                                                                          onTap: () {
                                                                                            Navigator.push(context, MaterialPageRoute(builder: (context) => const TestRestoScreen()));
                                                                                          },
                                                                                          child: Container(
                                                                                            decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(5)),
                                                                                            child: const Padding(
                                                                                              padding: EdgeInsets.only(right: 8.0, left: 8.0, top: 3.0, bottom: 3.0),
                                                                                              child: CommonProximaNovaTextWidget(
                                                                                                text: 'See All',
                                                                                                color: Colors.white,
                                                                                                fontSize: 15,
                                                                                                fontWeight: FontWeight.bold,
                                                                                              ),
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      ]),
                                                                                    ),
                                                                                    10.ph,
                                                                                    SizedBox(
                                                                                      height: 310,
                                                                                      child: ListView.builder(
                                                                                        scrollDirection: Axis.horizontal,
                                                                                        // physics:
                                                                                        //     const NeverScrollableScrollPhysics(),
                                                                                        shrinkWrap: true,
                                                                                        itemCount: logs.results.length, // Replace with your actual data
                                                                                        itemBuilder: (context, index) {
                                                                                          // if (index < logs.results.length) {
                                                                                          final resto = logs.results[index];
                                                                                          return HotDealsWidget(
                                                                                            type: 'nearby',
                                                                                            note: resto.note,
                                                                                            onTap: () {
                                                                                              Navigator.push(context, MaterialPageRoute(builder: (context) => RestaurantViewScreen(arguments: resto.seoUrl)));
                                                                                            },
                                                                                            displayImage: resto.displayImage,
                                                                                            offAmount: resto.discountOffer,
                                                                                            offAmountUpto: resto.discountAmoutUpto,
                                                                                            restaurantName: resto.restaurantName,
                                                                                            cuisineTypes: resto.cuisineTypes,
                                                                                            rating: resto.rating,
                                                                                            showRating: resto.showRating,
                                                                                            // distance: resto
                                                                                            //     .distance,
                                                                                            // locationName: resto.locationName,
                                                                                            fromTime: resto.fromTime,
                                                                                            toTime: resto.toTime,
                                                                                            displayAddress: resto.displayAddress,
                                                                                            isOpened: resto.isOpened,
                                                                                            isOnline: resto.isOnline,
                                                                                            // minDeliveryTime: resto.minDeliveryTime,
                                                                                            // nextAvailability: resto.nextAvailability,
                                                                                            // ordersCount: resto.ordersCount.toString(),
                                                                                          );
                                                                                          // } else if (logs.paginationTestModel.isLastPage) {
                                                                                          //   return const SizedBox.shrink();
                                                                                          // } else {
                                                                                          //   // return const SizedBox
                                                                                          //   //     .shrink();
                                                                                          //   return const LinearProgressIndicator(
                                                                                          //     color: ApplicationColours.blackColor,
                                                                                          //     backgroundColor: ApplicationColours.orangeColor,
                                                                                          //   );
                                                                                          // }
                                                                                        },
                                                                                      ),
                                                                                    ),
                                                                                  ],
                                                                                )
                                                                              : const SizedBox.shrink();
                                                                        } else {
                                                                          return const ListLoadShimmerWidget();
                                                                        }
                                                                      }
                                                                    },
                                                                  ),
                                                                ),
                                                                10.ph,
                                                                NetworkImageWidget(
                                                                    image: foodHomeBannersState
                                                                        .foodHomeBannersTopListModel
                                                                        .userappHomeScreen),
                                                                70.ph,
                                                              ]),
                                                        ),
                                                      );
                                          },
                                        );
                                      },
                                    );
                                  },
                                );
                              },
                            );
                          },
                        ),
                        if (_showPopup) _buildPopupOverlay(context),
                        Align(
                          alignment: Alignment.topCenter,
                          child: ConfettiWidget(
                            confettiController: _confettiController,
                            blastDirection: pi / 2,
                            emissionFrequency: 0.2,
                            numberOfParticles: 10,
                            blastDirectionality: BlastDirectionality.explosive,
                            shouldLoop: false,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
            },
          );
        },
      ),
    );
  }

  Widget _foodHomeHeaderContent() {
    return Material(
      color: ApplicationColours.mainColor,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 38, 16, 5),
        decoration: BoxDecoration(
          color: ApplicationColours.mainColor,
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(28),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MainHomeBottomBarScreen(),
                      ),
                      (route) => false,
                    );
                  },
                  child: const Icon(Icons.arrow_back, color: Colors.white),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () async {
                      String? token = await authPref.getAccessToken();
                      if (token == null || token.isEmpty) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const SignUpScreen()),
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AddressBookDataScreen(
                              type: 'trimmit_main',
                            ),
                          ),
                        );
                      }
                    },
                    child: Row(
                      children: [
                        const Icon(Icons.location_on,
                            color: Colors.orange, size: 20),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _addressType,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                              2.ph,
                              Text(
                                _address ?? "Select Address",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.keyboard_arrow_down,
                            color: Colors.white70),
                      ],
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.support_agent,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SupportScreen(),
                      ),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.notifications, color: Colors.white),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const Notifications(),
                      ),
                    );
                  },
                ),
                _profileAvatarFoodHome(),
              ],
            ),
            const SizedBox(height: 6),
            _foodHomeSearchBar(),
          ],
        ),
      ),
    );
  }

  Widget _foodHomeSearchBar() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const LoadMoreSearchScreen(),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 8),
          ],
        ),
        child: const Row(
          children: [
            Icon(Icons.search, color: Colors.grey),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                "Search for restaurants, dishes",
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _profileAvatarFoodHome() {
    return BlocBuilder<FeatchProfileDataCubit, FeatchProfileDataState>(
      builder: (context, state) {
        if (state.dataLoading) {
          return const CircleAvatar(
            radius: 18,
            backgroundColor: Colors.white24,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Colors.white,
            ),
          );
        }

        if (state.error != null ||
            state.profileDataModel.customerName.isEmpty) {
          return const CircleAvatar(
            radius: 18,
            backgroundColor: Colors.white24,
            child: Text(
              "U",
              style: TextStyle(color: Colors.white),
            ),
          );
        }

        final name = state.profileDataModel.customerName;
        final initial = name.isNotEmpty ? name[0].toUpperCase() : "U";

        return InkWell(
          onTap: () async {
            String? accessToken = await authPref.getAccessToken();
            if (accessToken == null || accessToken.isEmpty) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditProfileScreen(
                    userName: state.profileDataModel.customerName,
                    phoneNumber: state.profileDataModel.mobile,
                    emailAddress: state.profileDataModel.email,
                  ),
                ),
              );
            }
          },
          child: CircleAvatar(
            radius: 18,
            backgroundColor: Colors.white,
            child: Text(
              initial,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPopupOverlay(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.4),
      child: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 30),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/home_page/Group 867.png',
                height: 90,
                width: 90,
              ),
              const SizedBox(height: 16),
              const Text(
                'Hurray!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: const TextStyle(fontSize: 13, color: Colors.black87),
                  children: [
                    WidgetSpan(
                        child: CommonProximaNovaTextWidget(
                      text: "Subscription Successfully Created",
                      color: ApplicationColours.greenColor,
                      fontWeight: FontWeight.w600,
                    )),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _showPopup = false;
                  });
                },
                child: const Text('Close'),
              ),
            ],
          ),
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
                              print(url);
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                removeAndRecreateNotificationChannels(
                                    context, 'init');
                              });
                              _launched = _launchInBrowser(Uri.parse(url));
                            },
                            child: const CommonProximaNovaTextWidget(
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
