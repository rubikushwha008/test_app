// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/authentication/logic/authentication_bloc/authentication_bloc.dart';
import 'package:willcartfood/authentication/screens/login_screen.dart';
import 'package:willcartfood/internet/logic/cubit/internet_check_cubit.dart';
import 'package:willcartfood/internet/screens/no_internet.dart';
import 'package:willcartfood/location/screens/address_book_screen.dart';
import 'package:willcartfood/main_home/Support/screens/Support.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/cms_data_cubit.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/featch_profile_data_cubit.dart';
import 'package:willcartfood/main_home/accounts/screens/about_us_screen.dart';
import 'package:willcartfood/main_home/accounts/screens/eddit_profile.dart';
import 'package:willcartfood/main_home/accounts/screens/faqs_screen.dart';
import 'package:willcartfood/main_home/accounts/screens/my_subscription.dart';
import 'package:willcartfood/main_home/accounts/screens/previcy_policy_screen.dart';
import 'package:willcartfood/main_home/accounts/screens/terms_and_condictions.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';
import 'package:willcartfood/main_home/food_module/my_wallet/screens/wallet_data_screen.dart';
import 'package:willcartfood/main_home/notifications/screens/norifications_screen.dart';
import 'package:willcartfood/main_home/refer_a_friend/screens/refer_your_friend.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/utility/constant/common_app_bar.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

import '../../food_module/food_bottom_bar/bottom_bar/food_bottom_sscreen.dart';
import 'cancel_policy_screen.dart';

class MyAccountsScrren extends StatefulWidget {
  const MyAccountsScrren({super.key});

  static const routeName = 'myaccounts';

  @override
  State<MyAccountsScrren> createState() => _MyAccountsScrrenState();
}

class _MyAccountsScrrenState extends State<MyAccountsScrren> {
  String? _address;
  String _addressType = '';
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

  @override
  void initState() {
    _loadAddress();
    context.read<FeatchProfileDataCubit>().featchProfileDataNew();
    context.read<CmsDataCubit>().fetchFaqsInfo();
    context.read<CmsDataCubit>().fetchCmsInfo();
    context.read<CmsDataCubit>().fetchTermsAndCondiInfo();
    context.read<CmsDataCubit>().fetchPrevicyPolicyInfo();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.of(context).popUntil((route) => route.isFirst);
        return true;
      },
      child: BlocConsumer<InternetCheckCubit, InternetCheckState>(
        listener: (context, internetCheckState) {
          if (internetCheckState.disconnected) {
            Navigator.popUntil(context, (route) => route.isFirst);
          }
        },
        builder: (context, state) {
          return BlocBuilder<InternetCheckCubit, InternetCheckState>(
            builder: (context, internetCheckState) {
              if (internetCheckState.disconnected) {
                return const NoInterNetScreen();
              } else {
                return Scaffold(
                  backgroundColor: Colors.white,
                  appBar: CommonAppBar(
                    elevation: 0,
                    backgroundColor: Colors.white,
                    showBackButton: false,
                    titleSpacing: 10,
                    supportTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const SupportScreen()));
                    },
                    ontapOnNotifications: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Notifications()));
                    },
                    title: Row(
                      children: [
                        SvgPicture.asset(
                          SVGAssetsImages.pinIcon,
                          colorFilter: ColorFilter.mode(
                              ApplicationColours.mainColor, BlendMode.srcIn),
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: () async {
                              String? accessToken =
                                  await authPref.getAccessToken();
                              print("This$accessToken");
                              if (accessToken == 'null' ||
                                  accessToken.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text('Please Login')));
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => const LoginScreen()));
                                // GoRouter.of(context)
                                //     .pushNamed(LoginScreen.routeName);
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

                  /*  appBar: AppBar(
                    backgroundColor: Colors.white,
                    elevation: 0,
                    automaticallyImplyLeading: false,
                    leadingWidth: 0.0,
                    actions: [
                      Container(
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
                      Container(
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
                      BlocBuilder<FeatchProfileDataCubit, FeatchProfileDataState>(
                        builder: (context, featchProfileDataState) {
                          if(featchProfileDataState.dataLoading){
                            return ThemeSpinner(color: ApplicationColours.lightGrey);
                          }else if(featchProfileDataState.error != null){
                           return Container(
                                margin: const EdgeInsets.only(right: 10),
                                height: 30,
                                width: 30,
                                decoration: const BoxDecoration(
                                  color: Colors.black,
                                  shape: BoxShape.circle,
                                ),
                                child:  const Center(
                                    child: CommonProximaNovaTextWidget(
                                  text: 'NA',
                                  color: ApplicationColours.whiteColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                )));
                          }else{
                           final profileData = featchProfileDataState.profileDataModel;
                  
                            String formattedName = '';
                            if (profileData != null &&
                                profileData.customerDetails.customerName.isNotEmpty) {
                              final nameParts =
                                  profileData.customerDetails.customerName.split(' ');
                              if (nameParts.length == 1) {
                                // If only one word, take the first letter
                                formattedName = nameParts[0][0].toUpperCase();
                              } else {
                                // If multiple words, take the first letter of each word
                                formattedName =
                                    nameParts.map((part) => part[0].toUpperCase()).join('');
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
                        SvgPicture.asset(SVGAssetsImages.pinIcon),
                        const SizedBox(
                          width: 5,
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              GoRouter.of(context).pushNamed(
                                AddressBookDataScreen.routeName,
                                extra: 'trimmit_main',
                              );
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
                  ), */
                  body: SafeArea(
                    child: BlocBuilder<FeatchProfileDataCubit,
                        FeatchProfileDataState>(
                      builder: (context, featchProfileDataState) {
                        return SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          padding: const EdgeInsets.only(bottom: 120),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              profileCard(featchProfileDataState),
                              sectionCard(
                                title: 'ACCOUNT DETAILS',
                                children: [
                                  buildSizedBox(
                                    image: PNGAssetsImages.addressBook,
                                    title: 'My Address Book',
                                    subtitle: '',
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              const AddressBookDataScreen(
                                            type: 'trimmit_main',
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  if (featchProfileDataState
                                          .profileDataModel.isMembershipTaken ==
                                      'yes')
                                    buildSizedBox(
                                        image: PNGAssetsImages.aboutUs,
                                        title: 'My Subscription',
                                        subtitle: '',
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      const MySubscriptionScreen()));
                                        }),
                                ],
                              ),
                              sectionCard(
                                title: 'COMMUNITY',
                                children: [
                                  buildSizedBox(
                                    image: PNGAssetsImages.aboutUs,
                                    title: 'About Us',
                                    subtitle: '',
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) =>
                                                const AboutUsScreen()),
                                      );
                                    },
                                  ),
                                  buildSizedBox(
                                    image: PNGAssetsImages.refer,
                                    title: 'Refer a Friend',
                                    subtitle: '',
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) =>
                                                const ReferYourFriend()),
                                      );
                                    },
                                  ),
                                ],
                              ),
                              sectionCard(
                                title: 'SUPPORT',
                                children: [
                                  buildSizedBox(
                                    image: PNGAssetsImages.customerService,
                                    title: 'Customer Service',
                                    subtitle: '',
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) =>
                                                const SupportScreen()),
                                      );
                                    },
                                  ),
                                  buildSizedBox(
                                    image: PNGAssetsImages.faq,
                                    title: 'FAQ',
                                    subtitle: '',
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) =>
                                                const FaqsDataScreen()),
                                      );
                                    },
                                  ),
                                ],
                              ),
                              sectionCard(
                                title: 'POLICIES',
                                children: [
                                  buildSizedBox(
                                    image: PNGAssetsImages.terms,
                                    title: 'Terms and Conditions',
                                    subtitle: '',
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) =>
                                                const TermsAndConditionsScreen()),
                                      );
                                    },
                                  ),
                                  buildSizedBox(
                                    image: PNGAssetsImages.privacy,
                                    title: 'Privacy Policy',
                                    subtitle: '',
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) =>
                                                const PravicyPolicyScreen()),
                                      );
                                    },
                                  ),
                                  buildSizedBox(
                                    image: PNGAssetsImages.customerService,
                                    title: 'Shipping & Delivery Policy',
                                    subtitle: '',
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) =>
                                                const CancelPolicyScreen(
                                                    type: 'shipping')),
                                      );
                                    },
                                  ),
                                  buildSizedBox(
                                    image: PNGAssetsImages.customerService,
                                    title: 'Cancellation & Refund Policy',
                                    subtitle: '',
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) =>
                                                const CancelPolicyScreen(
                                                    type: 'cancel')),
                                      );
                                    },
                                  ),
                                  InkWell(
                                    onTap: () => _showAlertDialog(context),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12),
                                      child: ListTile(
                                        leading: const Icon(
                                          Icons.logout,
                                          color: Colors.red,
                                          size: 20,
                                        ),
                                        minLeadingWidth: 10,
                                        title: const Text(
                                          'Logout',
                                          style: TextStyle(
                                            color: Colors.red,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        trailing: const Icon(
                                          Icons.keyboard_arrow_right,
                                          color: Colors.red,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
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

  Widget profileCard(FeatchProfileDataState featchProfileDataState) {
    if (featchProfileDataState.dataLoading) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: ThemeSpinner(color: ApplicationColours.lightGrey),
      );
    }
    if (featchProfileDataState.error != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: InkWell(
          onTap: () {
            ThemeToast.errorToast('Somthing Went wrong');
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
                  child: Icon(
                Icons.error,
                color: Colors.white,
              ))),
        ),
      );
    }

    final profileData = featchProfileDataState.profileDataModel;
    String formattedName = '';
    if (profileData.customerName.isNotEmpty) {
      final nameParts = profileData.customerName.split(' ');
      if (nameParts.length == 1) {
        formattedName = nameParts[0][0].toUpperCase();
      } else {
        formattedName = nameParts.map((part) => part[0].toUpperCase()).join('');
      }
      if (formattedName.length > 1) {
        formattedName = formattedName.substring(0, 2);
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  color: profileData.image != ''
                      ? Colors.transparent
                      : ApplicationColours.mainColor,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: profileData.image != ''
                      ? ClipRRect(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(50)),
                          child: NetworkImageWidget(
                              height: 60,
                              width: 60,
                              image: profileData.image,
                              fit: BoxFit.cover),
                        )
                      : CommonProximaNovaTextWidget(
                          text: formattedName,
                          color: ApplicationColours.whiteColor,
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                        ),
                ),
              ),
              title: Text(
                profileData.customerName,
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: ApplicationColours.headingColor),
              ),
              subtitle: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    5.ph,
                    Text(profileData.email,
                        style: const TextStyle(
                            color: ApplicationColours.blackColor)),
                    3.ph,
                    Text(
                      profileData.mobile,
                      style: const TextStyle(
                          color: ApplicationColours.blackColor),
                    )
                  ]),
              trailing: InkWell(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => EditProfileScreen(
                              userName: profileData.customerName,
                              phoneNumber: profileData.mobile,
                              emailAddress: profileData.email)));
                },
                child: const Icon(Icons.edit,
                    color: ApplicationColours.blackColor),
              ),
            ),
            const Divider(height: 1),
            InkWell(
              focusColor: Colors.transparent,
              highlightColor: Colors.transparent,
              hoverColor: Colors.transparent,
              splashColor: Colors.transparent,
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const WalletDataScreen()));
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: ListTile(
                  leading: Image.asset(
                    PNGAssetsImages.wallet,
                    height: 18,
                    width: 18,
                  ),
                  minLeadingWidth: 10,
                  title: CommonProximaNovaTextWidget(
                    text: 'My Wallet',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: ApplicationColours.headingColor,
                  ),
                  trailing: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: ApplicationColours.mainColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: CommonProximaNovaTextWidget(
                      text: '\u20B9 ${profileData.currentWalletAmount}',
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget sectionCard({required String title, required List<Widget> children}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 6),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
                letterSpacing: 1,
              ),
            ),
          ),
          Material(
            elevation: 6,
            shadowColor: Colors.black.withOpacity(0.15),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(children: children),
            ),
          ),
        ],
      ),
    );
  }

  Padding buildDivider() => Padding(
        padding: const EdgeInsets.only(left: 16, right: 20, top: 14),
        child: Container(
          decoration: const BoxDecoration(color: Color(0xFFE2E2E2)),
          height: 1,
        ),
      );

  Future<void> _showAlertDialog(
    context,
  ) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          content: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 15),
              child: ListBody(
                children: <Widget>[
                  const SizedBox(
                    width: 264,
                    child: Text(
                      'Are you sure you want to Logout from this Account',
                      style: TextStyle(
                        color: ApplicationColours.darkColor,
                        fontSize: 16,
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  14.ph,
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          child: Container(
                            alignment: Alignment.center,
                            width: 133,
                            height: 37,
                            decoration: ShapeDecoration(
                              color: ApplicationColours.mainColor,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(3)),
                            ),
                            child: const Text(
                              'No, Continue',
                              style: TextStyle(
                                color: ApplicationColours.whiteColor,
                                fontSize: 14,
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                        ),
                      ),
                      9.pw,
                      BlocBuilder<AuthenticationBloc, AuthenticationState>(
                        builder: (context, authenticationState) {
                          return Expanded(
                            child: InkWell(
                              onTap: authenticationState ==
                                      AuthenticationLoading()
                                  ? () {}
                                  : () {
                                      if (mounted) {
                                        // context
                                        //     .read<AuthenticationBloc>()
                                        //     .add(const LoggedOut());

                                        Navigator.of(context)
                                            .popUntil((route) => route.isFirst);
                                        context
                                            .read<AuthenticationBloc>()
                                            .add(const LoggedOut());
                                        Navigator.of(context).push(
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    const LoginScreen()));
                                        // GoRouter.of(context)
                                        //     .pushNamed(LoginScreen.routeName);
                                      }
                                      // SharedPreferencesData.logoutAndClearData();
                                      // Navigator.pushNamedAndRemoveUntil(
                                      //     context, "/SignIn", (route) => false);
                                    },
                              child: Container(
                                alignment: Alignment.center,
                                width: 123,
                                height: 37,
                                decoration: ShapeDecoration(
                                  shape: RoundedRectangleBorder(
                                    side: BorderSide(
                                        width: 0.50,
                                        color: ApplicationColours.mainColor),
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                ),
                                child: Text(
                                  authenticationState == AuthenticationLoading()
                                      ? 'wait..'
                                      : 'Yes',
                                  style: TextStyle(
                                    color: ApplicationColours.mainColor,
                                    fontSize: 14,
                                    fontFamily: 'Roboto',
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
          insetPadding: EdgeInsets.zero,
          contentPadding: EdgeInsets.zero,
          actions: const <Widget>[],
        );
      },
    );
  }

  InkWell buildSizedBox(
      {required String image,
      required String title,
      required String subtitle,
      required VoidCallback onTap}) {
    return InkWell(
      focusColor: Colors.transparent,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: onTap,
      child: SizedBox(
          height: 50,
          child: ListTile(
            leading: Image.asset(
              image,
              height: 18,
              width: 18,
            ),
            minLeadingWidth: 10,
            title: CommonProximaNovaTextWidget(
              text: title,
              color: ApplicationColours.headingColor,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            // subtitle: Text(
            //   subtitle,
            //   style: const TextStyle(
            //     color: Color(0xFF3A3A3A),
            //     fontSize: 10,
            //     fontFamily: ApplicationFont.manropeFontFamily,
            //     fontWeight: FontWeight.w400,
            //   ),
            // ),
            trailing: const Icon(
              Icons.keyboard_arrow_right,
              color: ApplicationColours.blackColor,
            ),
          )),
    );
  }
}
