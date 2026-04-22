// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/authentication/screens/login_screen.dart';
import 'package:willcartfood/internet/logic/cubit/internet_check_cubit.dart';
import 'package:willcartfood/internet/screens/no_internet.dart';
import 'package:willcartfood/location/screens/address_book_screen.dart';
import 'package:willcartfood/main_home/Support/screens/Support.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/featch_profile_data_cubit.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';
import 'package:willcartfood/main_home/food_module/food_bottom_bar/bottom_bar/food_bottom_sscreen.dart';
import 'package:willcartfood/main_home/food_module/food_common_widgets/banners_slider_widget.dart';
import 'package:willcartfood/main_home/food_module/food_home/logic/cubit/food_categories_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_home/logic/home_banners/cubit/food_home_banners_cubit.dart';
import 'package:willcartfood/main_home/main_home_logic/cubit/main_home_dashboard_cubit.dart';
import 'package:willcartfood/main_home/notifications/screens/norifications_screen.dart';
import 'package:willcartfood/main_home/widgets/main_home_shimmer_widget.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/utility/constant/common_app_bar.dart';
import 'package:willcartfood/version_control/cubit/version_control_cubit.dart';
import 'package:willcartfood/widgets/coming_soon_widget.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/screens/load_more_search_screen.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/screens/load_more_search_screen.dart';
import 'package:willcartfood/main_home/accounts/screens/eddit_profile.dart';

import '../../pick_and_drop_bottom_bar/bottom_bar/pick_drop_bottom_bar.dart';

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  static const routeName = 'mainhome';

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  Future<void>? _launched;
  Future<void> _launchInBrowser(Uri url) async {
    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }

  String getProfileInitial(String name) {
    if (name.trim().isEmpty) return 'U';

    final parts = name.trim().split(' ');
    String result = '';

    if (parts.length == 1) {
      result = parts[0][0].toUpperCase();
    } else {
      result = parts.map((e) => e[0].toUpperCase()).join();
    }

    return result.length > 2 ? result.substring(0, 2) : result;
  }

  Widget _buildHeaderWithoutSearch() {
    return Material(
      // 🔥 VERY IMPORTANT
      color: ApplicationColours.mainColor,
      child: Container(
        padding: const EdgeInsets.fromLTRB(19, 40, 15, 20),
        decoration: BoxDecoration(
          color: ApplicationColours.mainColor,
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(28),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔝 TOP ROW
            Row(
              children: [
                Image.asset('assets/images/willcart logo.png', height: 40),
                const Spacer(),

                /// 🔔 Notifications
                IconButton(
                  icon: const Icon(Icons.notifications, color: Colors.white),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const Notifications(), // ✅ FIXED
                      ),
                    );
                  },
                ),

                /// 👤 Profile
                _profileAvatar(),
              ],
            ),

            const SizedBox(height: 8),

            /// 📍 LOCATION (CLICKABLE)
            InkWell(
              borderRadius: BorderRadius.circular(8),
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
                      builder: (_) =>
                          const AddressBookDataScreen(type: 'trimmit_main'),
                    ),
                  );
                }
              },
              child: Row(
                children: [
                  const Icon(Icons.location_on, color: Colors.orange, size: 20),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      "$_addressType - ${_address ?? "Select Address"}",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  const Icon(Icons.keyboard_arrow_down, color: Colors.white70),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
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
        child: Row(
          children: const [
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

  Widget _buildBannerSection(List banners) {
    if (banners.isEmpty) return const SizedBox.shrink();

    final banner = banners[_currentIndex];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: AspectRatio(
          aspectRatio: 2.1, // premium wide banner
          child: NetworkImageWidget(
            image: banner.image, // ✅ BACKEND IMAGE ONLY
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _buildCategories(List categories) {
    if (categories.isEmpty) return const SizedBox.shrink();

    return ListView.builder(
      itemCount: categories.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemBuilder: (context, index) {
        final cat = categories[index];

        if ((cat.showStatus ?? '').toLowerCase() != 'yes') {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 16),

          /// 🔥 FULL CARD CLICKABLE
          child: InkWell(
            borderRadius: BorderRadius.circular(28),
            onTap: () {
              if (index == 0) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const FoodBottomBar(),
                  ),
                );
              } else if (index == 1) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PickDropBottomBar(),
                  ),
                );
              } else {
                Fluttertoast.showToast(msg: "Coming Soon");
              }
            },
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 20),
                ],
              ),
              child: Row(
                children: [
                  /// LEFT CONTENT
                  Expanded(
                    flex: 55,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        /// TITLE LINE 1
                        Text(
                          cat.title
                              .split(' ')
                              .first
                              .toUpperCase(), // FOOD / SEND
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                            height: 1,
                          ),
                        ),

                        /// TITLE LINE 2
                        Text(
                          cat.title
                              .split(' ')
                              .skip(1)
                              .join(' ')
                              .toUpperCase(), // DELIVERY / PARCEL
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                            height: 1,
                          ),
                        ),

                        const SizedBox(height: 8),

                        /// SUBTITLE
                        Text(
                          (cat.description ?? '').toUpperCase(),
                          style: const TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// RIGHT IMAGE
                  Expanded(
                    flex: 45,
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: NetworkImageWidget(
                          image: cat.image,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBottomPromo() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 30),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/home_bottom.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Speed Deliveries with us",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          SizedBox(height: 6),
          Text("Only at ❤️ Willcart"),
        ],
      ),
    );
  }

  // launchURL(String url) async {
  //   if (await canLaunch(url)) {
  //     await launch(url);
  //   } else {
  //     throw 'Could not launch $url';
  //   }
  // }
  // final authPref = AuthenticationTokenSharedPref();

  // @override
  // void didChangeDependencies() async  {
  //    final address = await authPref.getAddress();
  //   print('Gelliiiiiii$address');

  //  // ignore: use_build_context_synchronously
  //  context.read<MainHomeDashboardCubit>().fetchHomeDashboardData();

  //   super.didChangeDependencies();
  // }
  String? _address;
  String _addressType = '';
  void _fetchHomeData() async {
    //foodCategoriesCubit.fetchHomeCategories();
    await Future.delayed(
        const Duration(milliseconds: 100)); // Delay for 500 milliseconds
    if (mounted) {
      context.read<FeatchProfileDataCubit>().featchProfileDataNew();
      context.read<FoodHomeBannersCubit>().fetchFirstHomeBanners();
    }
    await Future.delayed(
        const Duration(milliseconds: 100)); // Delay for 600 milliseconds
    if (mounted) {
      context.read<FoodHomeBannersCubit>().fetchSecondHomeBanners();
    }
    await Future.delayed(const Duration(milliseconds: 200));
    if (mounted) {
      context
          .read<MainHomeDashboardCubit>()
          .fetchHomeDashboardData(showLoading: false);
      context.read<FoodCategoriesCubit>().fetchHomeCategories();
    }
    // context.read<OffersForYouCubit>().featchOffersBanner();
  }

  @override
  void initState() {
    super.initState();
    context.read<VersionControlCubit>().fetchRepository();
    _loadAddress();

    _fetchHomeData();
    //context.read<MainHomeDashboardCubit>().fetchHomeDashboardData();
  }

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

  int _currentIndex = 0;
  final TextEditingController _searchController = TextEditingController();

  Widget _profileAvatar() {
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
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        }

        final profile = state.profileDataModel;
        final initial = getProfileInitial(profile.customerName);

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
                    userName: profile.customerName,
                    phoneNumber: profile.mobile,
                    emailAddress: profile.email,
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

  @override
  Widget build(BuildContext context) {
    DateTime lastExitTime = DateTime.now();
    return WillPopScope(
      onWillPop: () async {
        if (DateTime.now().difference(lastExitTime) >=
            const Duration(seconds: 1)) {
          const snack = SnackBar(
            content: Text("Press the back button again to exist the app"),
            duration: Duration(seconds: 2),
          );

          ScaffoldMessenger.of(context).showSnackBar(snack);

          lastExitTime = DateTime.now();

          return false; // disable back press
        } else {
          return true; //  exit the app
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<InternetCheckCubit, InternetCheckState>(
          listener: (context, internetCheckState) {
            if (internetCheckState.disconnected) {
              Navigator.popUntil(context, (route) => route.isFirst);
            }
          },
          builder: (context, internetCheckState) {
            return BlocConsumer<VersionControlCubit, VersionControlState>(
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
                            versionState.versionControlData!.userAndroidAppLink,
                            versionState.versionControlData!.forceUpdate);
                      });
                    }
                  }
                }
              },
              builder: (context, versionState) {
                return BlocBuilder<MainHomeDashboardCubit,
                    MainHomeDashboardState>(
                  builder: (context, state) {
                    if (state.dataLoading) {
                      return const MainHomeShimmerWidget();
                    }

                    final banners = state.mainHomeResponseModel.banners;
                    final categories =
                        state.mainHomeResponseModel.welcomePageCategories;

                    return CustomScrollView(
                      slivers: [
                        /// 1️⃣ COLLAPSING HEADER
                        SliverAppBar(
                          backgroundColor: ApplicationColours.mainColor,
                          expandedHeight: 160,
                          pinned: true, // 🔥 MUST
                          floating: false,
                          automaticallyImplyLeading: false,

                          flexibleSpace: FlexibleSpaceBar(
                            collapseMode: CollapseMode.pin,
                            background: _buildHeaderWithoutSearch(),
                          ),

                          /// 👇 EXISTING SEARCH BAR HERE
                          bottom: PreferredSize(
                            preferredSize: const Size.fromHeight(40),
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: _buildSearchBar(), // ✅ SAME SEARCH BAR
                            ),
                          ),
                        ),

                        SliverList(
                          delegate: SliverChildListDelegate([
                            const SizedBox(height: 16),
                            _buildBannerSection(banners),
                            const SizedBox(height: 16),
                            _buildCategories(categories),
                            const SizedBox(height: 16),
                            _buildBottomPromo(),
                            const SizedBox(height: 80),
                          ]),
                        ),
                      ],
                    );
                  },
                );
              },
            );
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

class SearchBarDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;

  SearchBarDelegate({required this.child});

  static const double _height = 72;

  @override
  double get minExtent => _height;

  @override
  double get maxExtent => _height;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox(
      height: _height, // 🔥 VERY IMPORTANT
      child: Container(
        color: Colors.white,
        alignment: Alignment.center,
        child: child,
      ),
    );
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
