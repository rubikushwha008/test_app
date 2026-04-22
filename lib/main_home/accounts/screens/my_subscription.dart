import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

import '../../../utility/constant/application_colours.dart';
import '../../../widgets/common_text_widget.dart';
import '../../../widgets/theme_spinner.dart';
import '../../food_module/common_food/Widgets/network_image.dart';
import '../../food_module/food_home/logic/cubit/subscription_cubit.dart';
import '../logic/cubit/featch_profile_data_cubit.dart';

class MySubscriptionScreen extends StatefulWidget {
  const MySubscriptionScreen({super.key});

  @override
  State<MySubscriptionScreen> createState() => _MySubscriptionScreenState();
}

class _MySubscriptionScreenState extends State<MySubscriptionScreen> {
  @override
  void initState() {
    context.read<SubscriptionCubit>().myMembership();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            titleSpacing: 0,
            backgroundColor: ApplicationColours.backgroundColor,
            elevation: 0,
            automaticallyImplyLeading: false,
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              child: InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xffECECEC),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Icon(
                    Icons.chevron_left,
                    color: ApplicationColours.darkColor,
                  ),
                ),
              ),
            ),
            title: Text(
              'My Subscription',
              style: TextStyle(
                color: ApplicationColours.headingColor,
                fontSize: 16,
                fontFamily: ApplicationFont.manropeFontFamily,
                fontWeight: FontWeight.w700,
              ),
            )),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              BlocBuilder<FeatchProfileDataCubit, FeatchProfileDataState>(
                builder: (context, featchProfileDataState) {
                  final profileData = featchProfileDataState.profileDataModel;

                  String formattedName = '';
                  if (profileData.customerName.isNotEmpty) {
                    final nameParts = profileData.customerName.split(' ');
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
                  return BlocBuilder<SubscriptionCubit, SubscriptionState>(
                    builder: (context, subState) {
                      return subState.membershipLoad == true
                          ? const Expanded(
                              child: Center(
                                child:
                                    ThemeSpinner(), // 👈 Spinner now vertically & horizontally centered
                              ),
                            )
                          : subState.membersipError != ''
                              ? Center(
                                  child: CommonProximaNovaTextWidget(
                                      text: subState.membersipError!))
                              : subState.myMemberhsip != null
                                  ? Card(
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      elevation: 4,
                                      margin: const EdgeInsets.only(bottom: 10),
                                      child: Column(
                                        children: [
                                          // Orange Section (Plan Name, Price)
                                          Container(
                                            decoration: const BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.vertical(
                                                      top: Radius.circular(10)),
                                              gradient: LinearGradient(
                                                colors: [
                                                  Color(0xffff9400),
                                                  Color(0xffff9400)
                                                ],
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                              ),
                                            ),
                                            padding: const EdgeInsets.all(12),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      CommonProximaNovaTextWidget(
                                                          text: subState
                                                              .myMemberhsip!
                                                              .data
                                                              .membershipdetails
                                                              .title,
                                                          fontSize: 16,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.white),
                                                      const SizedBox(height: 4),
                                                      CommonProximaNovaTextWidget(
                                                          text:
                                                              "₹ ${subState.myMemberhsip!.data.membershipdetails.price}",
                                                          fontSize: 16,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.white),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(top: 5.0),
                                                        child: Row(
                                                          children: [
                                                            const CommonProximaNovaTextWidget(
                                                                text:
                                                                    "Plan Status: ",
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: Colors
                                                                    .white),
                                                            CommonProximaNovaTextWidget(
                                                                text: subState
                                                                    .myMemberhsip!
                                                                    .data
                                                                    .isMembership,
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .white),
                                                          ],
                                                        ),
                                                      ),
                                                      // if (subState
                                                      //         .myMemberhsip!
                                                      //         .data
                                                      //         .isMembership !=
                                                      //     "Active")
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(top: 5.0),
                                                        child: Row(
                                                          children: [
                                                            const CommonProximaNovaTextWidget(
                                                                text:
                                                                    "Expiry At: ",
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: Colors
                                                                    .white),
                                                            CommonProximaNovaTextWidget(
                                                                text:
                                                                    '${subState.myMemberhsip!.data.expiryDate}',
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .white),
                                                          ],
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(top: 5.0),
                                                        child: Row(
                                                          children: [
                                                            const CommonProximaNovaTextWidget(
                                                                text:
                                                                    "Free Deliveries: ",
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: Colors
                                                                    .white),
                                                            CommonProximaNovaTextWidget(
                                                                text:
                                                                    '${subState.myMemberhsip!.data.membershipdetails.freeDeliveries}',
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .white),
                                                          ],
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(top: 5.0),
                                                        child: HtmlWidget(
                                                          subState
                                                              .myMemberhsip!
                                                              .data
                                                              .membershipdetails
                                                              .description,
                                                          textStyle:
                                                              const TextStyle(
                                                                  color: Colors
                                                                      .white),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Container(
                                                  margin: const EdgeInsets.only(
                                                      left: 10),
                                                  height: 60,
                                                  width: 60,
                                                  decoration: BoxDecoration(
                                                    color: featchProfileDataState
                                                                .profileDataModel
                                                                .image !=
                                                            ''
                                                        ? Colors.transparent
                                                        : Colors.black,
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: Center(
                                                    child: featchProfileDataState
                                                                .profileDataModel
                                                                .image !=
                                                            ''
                                                        ? ClipRRect(
                                                            borderRadius:
                                                                const BorderRadius
                                                                    .all(Radius
                                                                        .circular(
                                                                            50)),
                                                            child: NetworkImageWidget(
                                                                height: 60,
                                                                width: 60,
                                                                image: featchProfileDataState
                                                                    .profileDataModel
                                                                    .image,
                                                                fit: BoxFit
                                                                    .cover),
                                                          )
                                                        : CommonProximaNovaTextWidget(
                                                            text: formattedName,
                                                            color:
                                                                ApplicationColours
                                                                    .whiteColor,
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                          // Blue Section (Validity & Button)
                                          Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  const BorderRadius.vertical(
                                                      bottom:
                                                          Radius.circular(10)),
                                              gradient: LinearGradient(
                                                colors: [
                                                  ApplicationColours.mainColor,
                                                  const Color.fromARGB(
                                                      255, 243, 78, 84)
                                                ],
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                              ),
                                            ),
                                            padding: const EdgeInsets.all(12),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    const CommonProximaNovaTextWidget(
                                                        text: "Validity: ",
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                                    CommonProximaNovaTextWidget(
                                                        text:
                                                            '${subState.myMemberhsip!.data.membershipdetails.validity} ${subState.myMemberhsip!.data.type}',
                                                        fontSize: 14,
                                                        color: Colors.white70),
                                                  ],
                                                ),
                                                5.ph,
                                                CommonProximaNovaTextWidget(
                                                  text: subState
                                                      .myMemberhsip!
                                                      .data
                                                      .membershipdetails
                                                      .specialTitle,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.white,
                                                  fontSize: 16,
                                                ),
                                                5.ph,
                                                HtmlWidget(
                                                  subState
                                                      .myMemberhsip!
                                                      .data
                                                      .membershipdetails
                                                      .specialDescription,
                                                  textStyle: const TextStyle(
                                                      color: Colors.white),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                      .animate()
                                      .flipH(duration: 700.ms)
                                      .fadeIn(duration: 400.ms)
                                  : const Center(
                                      child: CommonProximaNovaTextWidget(
                                          text: "No subscription found"));
                    },
                  );
                },
              ),
            ],
          ),
        ));
  }
}
