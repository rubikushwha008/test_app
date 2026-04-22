// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/back_button_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

import '../logic/my_rewards_cubit.dart';
import '../logic/my_rewards_state.dart';

class RewardCoins extends StatefulWidget {
  const RewardCoins({super.key});

  @override
  State<RewardCoins> createState() => _RewardCoinsState();
}

class _RewardCoinsState extends State<RewardCoins> {
  List data = ['36', '89', '46', '21', '45', '65', '265'];

  late MyRewardsCubit rewardsBloc;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    rewardsBloc = MyRewardsCubit(page: '1');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: Padding(
            padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 13),
            child: BackBtn.backButton(context),
          ),
          titleSpacing: 5,
          elevation: 0,
          backgroundColor: const Color(0xffffffff),
          title: const Text(
            'Reward Coins',
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: ApplicationColours.darkColor),
          ),
        ),
        backgroundColor: ApplicationColours.backgroundColor,
        body: SingleChildScrollView(
            child: BlocBuilder<MyRewardsCubit, MyRewardsState>(
                bloc: rewardsBloc,
                builder: (context, state) {
                  if (state is MyRewardsLoadedState) {
                    return RefreshIndicator(
                      onRefresh: () async {
                        MyRewardsCubit(page: '1');
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 15),
                            child: Text(
                              'Reward Coins Balance',
                              style: TextStyle(fontSize: 10),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 15),
                            child: Row(
                              children: [
                                Image.asset(
                                  'assets/home_page/Group 1067.png',
                                  height: 36,
                                  width: 40.08,
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                Text(
                                  state.MyRewardsData.wallet,
                                  style: TextStyle(
                                      fontSize: 40,
                                      color: ApplicationColours.mainColor,
                                      fontWeight: FontWeight.bold),
                                ),
                                const Spacer(),
                                int.parse(state.MyRewardsData.wallet) > 0
                                    ? MaterialButton(
                                        onPressed: () {
                                          // Hello

                                          showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return BlocBuilder<
                                                        MyRewardsCubit,
                                                        MyRewardsState>(
                                                    bloc: rewardsBloc,
                                                    builder: (context, state) {
                                                      return AlertDialog(
                                                        title: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            const Text(
                                                              "Are you sure you want to claim your reward coins?",
                                                              style: TextStyle(
                                                                color: ApplicationColours
                                                                    .darkColor,
                                                                fontSize: 14,
                                                                fontFamily:
                                                                    ApplicationFont
                                                                        .manropeFontFamily,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                              height: 14,
                                                            ),
                                                            Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              children: [
                                                                TextButton(
                                                                    style: TextButton
                                                                        .styleFrom(
                                                                      shape: RoundedRectangleBorder(
                                                                          borderRadius:
                                                                              BorderRadius.circular(5)),
                                                                      backgroundColor:
                                                                          Colors
                                                                              .grey,
                                                                      minimumSize:
                                                                          const Size(
                                                                              50,
                                                                              30),
                                                                    ),
                                                                    onPressed:
                                                                        () {
                                                                      Navigator.pop(
                                                                          context);
                                                                    },
                                                                    child:
                                                                        const Text(
                                                                      "Cancel",
                                                                      style:
                                                                          TextStyle(
                                                                        color: ApplicationColours
                                                                            .whiteColor,
                                                                        fontSize:
                                                                            14,
                                                                        fontFamily:
                                                                            ApplicationFont.manropeFontFamily,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                    )),
                                                                const SizedBox(
                                                                  width: 50,
                                                                ),
                                                                TextButton(
                                                                    style: TextButton
                                                                        .styleFrom(
                                                                      shape: RoundedRectangleBorder(
                                                                          borderRadius:
                                                                              BorderRadius.circular(5)),
                                                                      backgroundColor:
                                                                          ApplicationColours
                                                                              .mainColor,
                                                                      minimumSize:
                                                                          const Size(
                                                                              90,
                                                                              35),
                                                                    ),
                                                                    onPressed:
                                                                        () async {
                                                                      rewardsBloc
                                                                          .claimRepository(
                                                                              context);
                                                                      Navigator.pop(
                                                                          context);
                                                                    },
                                                                    child:
                                                                        const Text(
                                                                      "Confirm",
                                                                      style:
                                                                          TextStyle(
                                                                        color: ApplicationColours
                                                                            .whiteColor,
                                                                        fontSize:
                                                                            14,
                                                                        fontFamily:
                                                                            ApplicationFont.manropeFontFamily,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                    )),
                                                              ],
                                                            )
                                                          ],
                                                        ),
                                                      );
                                                    });
                                              });
                                        },
                                        color: ApplicationColours.mainColor,
                                        shape: OutlineInputBorder(
                                            borderSide: BorderSide.none,
                                            borderRadius:
                                                BorderRadius.circular(5)),
                                        child: const Text(
                                          'Claim',
                                          style: TextStyle(
                                              color: ApplicationColours
                                                  .whiteColor),
                                        ),
                                      )
                                    : 0.ph
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 10),
                            child: Container(
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: ApplicationColours.mainColor,
                                      width: 2),
                                  borderRadius: BorderRadius.circular(4),
                                  gradient: LinearGradient(colors: [
                                    const Color(0xffFFFFFF),
                                    const Color(0xffB4E989).withOpacity(.3)
                                  ], stops: const [
                                    0.4,
                                    1
                                  ])),
                              height: 123,
                              width: double.infinity,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                    left: 10, right: 10, top: 10),
                                child: Row(
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          'You Earned Reward Coins',
                                          style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color:
                                                  ApplicationColours.mainColor),
                                        ),
                                        const Text(
                                          'You Can transfer the Reward Coins to the Money.',
                                          style: TextStyle(
                                              color: Color(0xFF3A3A3A),
                                              fontSize: 8,
                                              fontFamily: ApplicationFont
                                                  .manropeFontFamily,
                                              fontWeight: FontWeight.w400,
                                              height: 2),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 9),
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                'assets/home_page/Frame.png',
                                                height: 20,
                                                width: 25.22,
                                              ),
                                              const SizedBox(
                                                width: 5,
                                              ),
                                              Text.rich(
                                                TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text:
                                                          '${state.MyRewardsData.minValue} Reward Coins',
                                                      style: TextStyle(
                                                        color:
                                                            ApplicationColours
                                                                .mainColor,
                                                        fontSize: 10,
                                                        fontFamily: ApplicationFont
                                                            .manropeFontFamily,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                    ),
                                                    const TextSpan(
                                                      text: ' ',
                                                      style: TextStyle(
                                                        color:
                                                            Color(0xFF3A3A3A),
                                                        fontSize: 10,
                                                        fontFamily: ApplicationFont
                                                            .manropeFontFamily,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                    const TextSpan(
                                                      text: 'on min order',
                                                      style: TextStyle(
                                                        color:
                                                            Color(0xFF3A3A3A),
                                                        fontSize: 8,
                                                        fontFamily: ApplicationFont
                                                            .manropeFontFamily,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                        const Spacer(),
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            const Text(
                                              'Max.',
                                              style: TextStyle(
                                                color: Color(0xFF3A3A3A),
                                                fontSize: 6,
                                                fontFamily: ApplicationFont
                                                    .manropeFontFamily,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            Image.asset(
                                              'assets/home_page/Group 1067.png',
                                              height: 12,
                                              width: 12,
                                            ),
                                            const SizedBox(
                                              width: 3,
                                            ),
                                            Text(
                                              '${state.MyRewardsData.minValue} per order',
                                              style: const TextStyle(
                                                color: Color(0xFF3A3A3A),
                                                fontSize: 8,
                                                fontFamily: ApplicationFont
                                                    .manropeFontFamily,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 15,
                                        )
                                      ],
                                    ),
                                    ConstrainedBox(
                                        constraints: const BoxConstraints(
                                          minHeight: 114.02,
                                          maxHeight: 114.02,
                                          minWidth: 107,
                                          maxWidth: 107,
                                        ),
                                        child: Image.asset(
                                          'assets/home_page/Group 1411.png',
                                          height: 114.02,
                                          width: 120,
                                          fit: BoxFit.fill,
                                        )),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Container(
                            color: const Color(0xffD9D9D9),
                            height: 3,
                          ),
                          SizedBox(
                            height: 55,
                            child: ListTile(
                              title: Text(
                                'Transaction History',
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: ApplicationColours.headingColor),
                              ),
                              // subtitle: Text(
                              //   'Reward Coin Validity :1 Year from the date of Credit',
                              //   style: TextStyle(
                              //       fontSize: 8, color: Color(0xff444444)),
                              // ),
                            ),
                          ),
                          state.MyRewardsData.data.results.isEmpty
                              ? Center(
                                  child: Text(
                                    ' No Data Found',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: ApplicationColours.headingColor),
                                  ),
                                )
                              : ListView.builder(
                                  itemCount:
                                      state.MyRewardsData.data.results.length,
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder: (context, i) {
                                    return Column(
                                      children: [
                                        SizedBox(
                                          height: 50,
                                          child: ListTile(
                                            title: Text(
                                              'Reference Id: ${state.MyRewardsData.data.results[i].refId}',
                                              style: const TextStyle(
                                                color: Color(0xFF3A3A3A),
                                                fontSize: 12,
                                                fontFamily: ApplicationFont
                                                    .manropeFontFamily,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            subtitle: Text(
                                              '${state.MyRewardsData.data.results[i].type}ed on ${state.MyRewardsData.data.results[i].createdDate}',
                                              style: const TextStyle(
                                                color: Color(0xFF959595),
                                                fontSize: 8,
                                                fontFamily: ApplicationFont
                                                    .manropeFontFamily,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            trailing: Chip(
                                              label: Text(
                                                state.MyRewardsData.data
                                                    .results[i].amount,
                                                style: TextStyle(
                                                  color: state
                                                              .MyRewardsData
                                                              .data
                                                              .results[i]
                                                              .type ==
                                                          'credit'
                                                      ? ApplicationColours
                                                          .mainColor
                                                      : Colors.red,
                                                  fontSize: 12,
                                                  fontFamily: ApplicationFont
                                                      .manropeFontFamily,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              backgroundColor:
                                                  ApplicationColours
                                                      .backgroundColor,
                                              avatar: Icon(
                                                state.MyRewardsData.data
                                                            .results[i].type ==
                                                        'credit'
                                                    ? Icons.add
                                                    : Icons.remove,
                                                color: state.MyRewardsData.data
                                                            .results[i].type ==
                                                        'credit'
                                                    ? ApplicationColours
                                                        .mainColor
                                                    : Colors.red,
                                                size: 16,
                                              ),
                                            ),
                                          ),
                                        ),
                                        12.ph,
                                        const Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 18,
                                          ),
                                          child: CustomDivider(),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                        ],
                      ),
                    );
                  }

                  return const Center(
                    child: ThemeSpinner(),
                  );
                })));
  }

  Future rewardconfirm(context) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Are you sure you want to claim your reward coins?",
                  style: TextStyle(
                    color: ApplicationColours.darkColor,
                    fontSize: 14,
                    fontFamily: ApplicationFont.manropeFontFamily,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(
                  height: 14,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                        style: TextButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5)),
                          backgroundColor: Colors.grey,
                          minimumSize: const Size(50, 30),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Cancel",
                          style: TextStyle(
                            color: ApplicationColours.whiteColor,
                            fontSize: 14,
                            fontFamily: ApplicationFont.manropeFontFamily,
                            fontWeight: FontWeight.w600,
                          ),
                        )),
                    const SizedBox(
                      width: 50,
                    ),
                    TextButton(
                        style: TextButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5)),
                          backgroundColor: ApplicationColours.mainColor,
                          minimumSize: const Size(90, 35),
                        ),
                        onPressed: () async {
                          Navigator.pop(context);
                          final bloc = BlocProvider.of<MyRewardsCubit>(context);

                          bloc.claimRepository(context);
                        },
                        child: const Text(
                          "Confirm",
                          style: TextStyle(
                            color: ApplicationColours.whiteColor,
                            fontSize: 14,
                            fontFamily: ApplicationFont.manropeFontFamily,
                            fontWeight: FontWeight.w600,
                          ),
                        )),
                  ],
                )
              ],
            ),
          );
        });
  }
}

class CustomDivider extends StatelessWidget {
  const CustomDivider({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFDADADA),
      height: 1,
    );
  }
}
