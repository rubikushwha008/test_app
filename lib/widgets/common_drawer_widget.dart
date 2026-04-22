// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import '../authentication/logic/authentication_bloc/authentication_bloc.dart';
// import '../authentication/screens/login_screen.dart';
// import '../location/screens/address_book_screen.dart';
// import '../main_home/Support/screens/Support.dart';
// import '../main_home/accounts/logic/cubit/featch_profile_data_cubit.dart';
// import '../main_home/accounts/screens/about_us_screen.dart';
// import '../main_home/accounts/screens/cancel_policy_screen.dart';
// import '../main_home/accounts/screens/eddit_profile.dart';
// import '../main_home/accounts/screens/faqs_screen.dart';
// import '../main_home/accounts/screens/previcy_policy_screen.dart';
// import '../main_home/accounts/screens/terms_and_condictions.dart';
// import '../main_home/my_orders/screens/my_orders_screen.dart';
// import '../main_home/refer_a_friend/screens/refer_your_friend.dart';
// import '../pick_and_drop_bottom_bar/bottom_bar/pick_drop_bottom_bar.dart';
// import '../utility/constant/application_colours.dart';
// import 'common_text_widget.dart';
// import 'theme_spinner.dart';
// import 'theme_toaste.dart';

// class DrawerIcon extends StatelessWidget {
//   const DrawerIcon({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         Scaffold.of(context).openEndDrawer();
//       },
//       child: Container(
//           padding: const EdgeInsets.all(10),
//           margin: const EdgeInsets.only(right: 10.0, top: 13.0),
//           height: 40,
//           width: 40,
//           decoration: BoxDecoration(
//               color: const Color(0xffE7E7E7),
//               borderRadius: BorderRadius.circular(5)),
//           child: Image.asset('assets/taxi_user/side_icon.png')),
//     );
//   }
// }

// class CommonDrawerWidget extends StatelessWidget {
//   const CommonDrawerWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ListView(
//       padding: EdgeInsets.zero,
//       children: <Widget>[
//         SizedBox(
//           height: 280,
//           child: Container(
//             color: ApplicationColours.whiteColor,
//             child: Padding(
//               padding: const EdgeInsets.only(top: 40, left: 10, right: 10),
//               child: Column(
//                 children: [
//                   BlocBuilder<FeatchProfileDataCubit, FeatchProfileDataState>(
//                     builder: (context, featchProfileDataState) {
//                       if (featchProfileDataState.dataLoading) {
//                         return ThemeSpinner(
//                             color: ApplicationColours.lightGrey);
//                       } else if (featchProfileDataState.error != null) {
//                         return InkWell(
//                           onTap: () {
//                             ThemeToast.errorToast('Somthing Went wrong');
//                           },
//                           child: Container(
//                               margin: const EdgeInsets.only(right: 10),
//                               height: 30,
//                               width: 30,
//                               decoration: const BoxDecoration(
//                                 color: Colors.black,
//                                 shape: BoxShape.circle,
//                               ),
//                               child: const Center(
//                                   child: Icon(
//                                 Icons.error,
//                                 color: Colors.white,
//                               ))),
//                         );
//                       } else {
//                         final profileData =
//                             featchProfileDataState.profileDataModel;

//                         String formattedName = '';
//                         if (profileData.customerName.isNotEmpty) {
//                           final nameParts = profileData.customerName.split(' ');
//                           if (nameParts.length == 1) {
//                             // If only one word, take the first letter
//                             formattedName = nameParts[0][0].toUpperCase();
//                           } else {
//                             // If multiple words, take the first letter of each word
//                             formattedName = nameParts
//                                 .where((part) =>
//                                     part.isNotEmpty) // Ensure non-empty parts
//                                 .map((part) => part[0].toUpperCase())
//                                 .join('');
//                           }
//                           // Take only the first two characters
//                           if (formattedName.length > 1) {
//                             formattedName = formattedName.substring(0, 2);
//                           }
//                         }

//                         return Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             Container(
//                               margin: const EdgeInsets.only(left: 10),
//                               height: 60,
//                               width: 60,
//                               decoration: BoxDecoration(
//                                 color: featchProfileDataState
//                                             .profileDataModel.image !=
//                                         ''
//                                     ? Colors.transparent
//                                     : ApplicationColours.mainColor,
//                                 shape: BoxShape.circle,
//                               ),
//                               child: Center(
//                                 child: featchProfileDataState
//                                             .profileDataModel.image !=
//                                         ''
//                                     ? ClipRRect(
//                                         borderRadius: const BorderRadius.all(
//                                             Radius.circular(50)),
//                                         child: NetworkImageWidget(
//                                             height: 60,
//                                             width: 60,
//                                             image: featchProfileDataState
//                                                 .profileDataModel.image,
//                                             fit: BoxFit.cover),
//                                       )
//                                     : CommonProximaNovaTextWidget(
//                                         text: formattedName,
//                                         color: ApplicationColours.whiteColor,
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                               ),
//                             ),
//                             5.ph,
//                             CommonProximaNovaTextWidget(
//                               text: featchProfileDataState
//                                   .profileDataModel.customerName,
//                               fontWeight: FontWeight.bold,
//                               fontSize: 22,
//                             ),
//                             5.ph,
//                             InkWell(
//                               onTap: () {
//                                 Scaffold.of(context).closeEndDrawer();
//                                 Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                         builder: (context) => EditProfileScreen(
//                                               userName: featchProfileDataState
//                                                   .profileDataModel
//                                                   .customerName,
//                                               phoneNumber:
//                                                   featchProfileDataState
//                                                       .profileDataModel.mobile,
//                                               emailAddress:
//                                                   featchProfileDataState
//                                                       .profileDataModel.email,
//                                               emergencyNumber:
//                                                   featchProfileDataState
//                                                       .profileDataModel
//                                                       .emergencyNumber,
//                                             )));
//                               },
//                               child: const CommonProximaNovaTextWidget(
//                                   text: 'View Profile', color: Colors.blue),
//                             ),
//                             const Divider(
//                               thickness: 2,
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 0, vertical: 10),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       Scaffold.of(context).closeEndDrawer();
//                                       Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                               builder: (context) =>
//                                                   const WalletDataScreen()));
//                                     },
//                                     child: Container(
//                                       width: 80,
//                                       height: 75,
//                                       padding: EdgeInsets.all(10),
//                                       decoration: BoxDecoration(
//                                           color: ApplicationColours.mainColor,
//                                           borderRadius:
//                                               BorderRadius.circular(10)),
//                                       child: Column(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.center,
//                                         children: [
//                                           SvgPicture.asset(
//                                             'assets/taxi_user/wallet.svg',
//                                             width: 25,
//                                             colorFilter: const ColorFilter.mode(
//                                               Colors.white,
//                                               BlendMode.srcIn,
//                                             ),
//                                           ),
//                                           const SizedBox(
//                                             height: 6,
//                                           ),
//                                           const CommonProximaNovaTextWidget(
//                                             text: "Wallet",
//                                             color:
//                                                 ApplicationColours.whiteColor,
//                                             fontSize: 14,
//                                             fontWeight: FontWeight.w500,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                   const SizedBox(width: 10),
//                                   InkWell(
//                                     onTap: () {
//                                       Scaffold.of(context).closeEndDrawer();
//                                       Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                               builder: (context) =>
//                                                   const MyOrdersScreen()));
//                                     },
//                                     child: Container(
//                                       width: 90,
//                                       height: 75,
//                                       padding: EdgeInsets.all(10),
//                                       decoration: BoxDecoration(
//                                           color: ApplicationColours.mainColor,
//                                           borderRadius:
//                                               BorderRadius.circular(10)),
//                                       child: Column(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.center,
//                                         children: [
//                                           SvgPicture.asset(
//                                             'assets/taxi_user/rides.svg',
//                                             width: 25,
//                                             colorFilter: const ColorFilter.mode(
//                                               Colors.white,
//                                               BlendMode.srcIn,
//                                             ),
//                                           ),
//                                           const SizedBox(
//                                             height: 6,
//                                           ),
//                                           const CommonProximaNovaTextWidget(
//                                             text: "My Rides",
//                                             color:
//                                                 ApplicationColours.whiteColor,
//                                             fontSize: 14,
//                                             fontWeight: FontWeight.w500,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                   const SizedBox(
//                                     width: 10,
//                                   ),
//                                   InkWell(
//                                     onTap: () {
//                                       Scaffold.of(context).closeEndDrawer();
//                                       Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                               builder: (context) =>
//                                                   const ContactSupportScreen()));
//                                     },
//                                     child: Container(
//                                       width: 80,
//                                       height: 75,
//                                       padding: const EdgeInsets.all(10),
//                                       decoration: BoxDecoration(
//                                           color: ApplicationColours.mainColor,
//                                           borderRadius:
//                                               BorderRadius.circular(10)),
//                                       child: Column(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.center,
//                                         children: [
//                                           SvgPicture.asset(
//                                             'assets/taxi_user/help.svg',
//                                             width: 25,
//                                             colorFilter: const ColorFilter.mode(
//                                               Colors.white,
//                                               BlendMode.srcIn,
//                                             ),
//                                           ),
//                                           const SizedBox(
//                                             height: 6,
//                                           ),
//                                           const CommonProximaNovaTextWidget(
//                                             text: "Help",
//                                             color:
//                                                 ApplicationColours.whiteColor,
//                                             fontSize: 14,
//                                             fontWeight: FontWeight.w500,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         );
//                       }
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//         ListTile(
//           leading: const Icon(
//             Icons.list_alt,
//             color: Colors.black,
//             size: 30,
//           ),
//           title: const CommonProximaNovaTextWidget(
//             text: 'My Address Book',
//             color: ApplicationColours.blackColor,
//             fontSize: 14,
//           ),
//           onTap: () {
//             Scaffold.of(context).closeEndDrawer();
//             Navigator.of(context).push(MaterialPageRoute(
//                 builder: (context) => const AddressBookDataScreen(
//                       type: 'trimmit_main',
//                     )));
//           },
//         ),
//         ListTile(
//           leading: Image.asset(
//             'assets/taxi_user/check.png',
//             width: 25,
//           ),
//           title: const CommonProximaNovaTextWidget(
//             text: 'About Us',
//             color: ApplicationColours.blackColor,
//             fontSize: 14,
//           ),
//           onTap: () {
//             Scaffold.of(context).closeEndDrawer();
//             // Handle navigation to Home
//             Navigator.push(context,
//                 MaterialPageRoute(builder: (context) => const AboutUsScreen()));
//           },
//         ),
//         ListTile(
//           leading: Image.asset(
//             'assets/taxi_user/refer.png',
//             width: 30,
//           ),
//           title: const CommonProximaNovaTextWidget(
//             text: 'Refer a Friend',
//             color: ApplicationColours.blackColor,
//             fontSize: 14,
//           ),
//           onTap: () {
//             // Handle navigation to Home
//             Scaffold.of(context).closeEndDrawer();
//             Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                     builder: (context) => const ReferYourFriend()));
//           },
//         ),
//         ListTile(
//           leading: Image.asset(
//             'assets/taxi_user/help.png',
//             width: 28,
//           ),
//           title: const CommonProximaNovaTextWidget(
//             text: 'Customer Service',
//             color: ApplicationColours.blackColor,
//             fontSize: 14,
//           ),
//           onTap: () {
//             Scaffold.of(context).closeEndDrawer();
//             // Handle navigation to Home
//             Navigator.push(context,
//                 MaterialPageRoute(builder: (context) => const SupportScreen()));
//           },
//         ),
//         ListTile(
//           leading: Image.asset(
//             'assets/taxi_user/faq.png',
//             width: 25,
//           ),
//           title: const CommonProximaNovaTextWidget(
//             text: 'FAQ',
//             color: ApplicationColours.blackColor,
//             fontSize: 14,
//           ),
//           onTap: () {
//             // Handle navigation to Home
//             Scaffold.of(context).closeEndDrawer();
//             Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                     builder: (context) => const FaqsDataScreen()));
//           },
//         ),
//         ListTile(
//           leading: Image.asset(
//             'assets/taxi_user/terms.png',
//             width: 25,
//           ),
//           title: const CommonProximaNovaTextWidget(
//             text: 'Terms and Conditions',
//             color: ApplicationColours.blackColor,
//             fontSize: 14,
//           ),
//           onTap: () {
//             // Handle navigation to Home
//             Scaffold.of(context).closeEndDrawer();
//             Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                     builder: (context) => const TermsAndConditionsScreen()));
//           },
//         ),
//         ListTile(
//           leading: Image.asset(
//             'assets/taxi_user/privacy.png',
//             width: 25,
//           ),
//           title: const CommonProximaNovaTextWidget(
//             text: 'Privacy Policy',
//             color: ApplicationColours.blackColor,
//             fontSize: 14,
//           ),
//           onTap: () {
//             // Handle navigation to Home
//             Scaffold.of(context).closeEndDrawer();
//             Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                     builder: (context) => const PravicyPolicyScreen()));
//           },
//         ),
//         ListTile(
//           leading: Image.asset(
//             'assets/taxi_user/terms.png',
//             width: 25,
//           ),
//           title: const CommonProximaNovaTextWidget(
//             text: 'Refund Policy',
//             color: ApplicationColours.blackColor,
//             fontSize: 14,
//           ),
//           onTap: () {
//             // Handle navigation to Home
//             Scaffold.of(context).closeEndDrawer();
//             Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                     builder: (context) => const CmsDataScreen(
//                           title: 'Refund Policy',
//                           type: 'refund_policy',
//                         )));
//           },
//         ),
//         ListTile(
//           leading: Image.asset(
//             'assets/taxi_user/logout.png',
//             width: 23,
//           ),
//           title: const CommonProximaNovaTextWidget(
//             text: 'Logout',
//             color: ApplicationColours.blackColor,
//             fontSize: 14,
//           ),
//           onTap: () {
//             Scaffold.of(context).closeEndDrawer();
//             // Handle navigation to Home
//             _showAlertDialog(context);
//           },
//         ),
//       ],
//     );
//   }

//   Future<void> _showAlertDialog(
//     context,
//   ) async {
//     return showDialog<void>(
//       context: context,
//       barrierDismissible: false, // user must tap button!
//       builder: (BuildContext context) {
//         return AlertDialog(
//           content: SingleChildScrollView(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 15),
//               child: ListBody(
//                 children: <Widget>[
//                   const SizedBox(
//                     width: 264,
//                     child: Text(
//                       'Are you sure you want to Logout from this Account',
//                       style: TextStyle(
//                         color: ApplicationColours.darkColor,
//                         fontSize: 16,
//                         fontFamily: ApplicationFont.proximaNovaFontFamily,
//                         fontWeight: FontWeight.w400,
//                       ),
//                     ),
//                   ),
//                   14.ph,
//                   Row(
//                     children: [
//                       Expanded(
//                         child: InkWell(
//                           child: Container(
//                             alignment: Alignment.center,
//                             width: 133,
//                             height: 37,
//                             decoration: ShapeDecoration(
//                               color: ApplicationColours.mainColor,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(3)),
//                             ),
//                             child: const Text(
//                               'No, Continue',
//                               style: TextStyle(
//                                 color: ApplicationColours.whiteColor,
//                                 fontSize: 14,
//                                 fontFamily:
//                                     ApplicationFont.proximaNovaFontFamily,
//                                 fontWeight: FontWeight.w400,
//                               ),
//                             ),
//                           ),
//                           onTap: () {
//                             Navigator.of(context).pop();
//                           },
//                         ),
//                       ),
//                       9.pw,
//                       BlocBuilder<AuthenticationBloc, AuthenticationState>(
//                         builder: (context, authenticationState) {
//                           return Expanded(
//                             child: InkWell(
//                               onTap: authenticationState ==
//                                       AuthenticationLoading()
//                                   ? () {}
//                                   : () {
//                                       // context
//                                       //     .read<AuthenticationBloc>()
//                                       //     .add(const LoggedOut());

//                                       Navigator.of(context)
//                                           .popUntil((route) => route.isFirst);
//                                       context
//                                           .read<AuthenticationBloc>()
//                                           .add(const LoggedOut());
//                                       Navigator.of(context).push(
//                                           MaterialPageRoute(
//                                               builder: (context) =>
//                                                   LoginScreen()));
//                                       // GoRouter.of(context)
//                                       //     .pushNamed(LoginScreen.routeName);

//                                       // SharedPreferencesData.logoutAndClearData();
//                                       // Navigator.pushNamedAndRemoveUntil(
//                                       //     context, "/SignIn", (route) => false);
//                                     },
//                               child: Container(
//                                 alignment: Alignment.center,
//                                 width: 123,
//                                 height: 37,
//                                 decoration: ShapeDecoration(
//                                   shape: RoundedRectangleBorder(
//                                     side: const BorderSide(
//                                         width: 0.50,
//                                         color: ApplicationColours.mainColor),
//                                     borderRadius: BorderRadius.circular(3),
//                                   ),
//                                 ),
//                                 child: Text(
//                                   authenticationState == AuthenticationLoading()
//                                       ? 'wait..'
//                                       : 'Yes',
//                                   style: const TextStyle(
//                                     color: ApplicationColours.mainColor,
//                                     fontSize: 14,
//                                     fontFamily:
//                                         ApplicationFont.proximaNovaFontFamily,
//                                     fontWeight: FontWeight.w400,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           );
//                         },
//                       )
//                     ],
//                   )
//                 ],
//               ),
//             ),
//           ),
//           insetPadding: EdgeInsets.zero,
//           contentPadding: EdgeInsets.zero,
//           actions: const <Widget>[],
//         );
//       },
//     );
//   }
// }
