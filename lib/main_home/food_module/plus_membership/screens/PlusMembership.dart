import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:willcartfood/main_home/food_module/plus_membership/logic/plusmembership_bloc.dart';
import 'package:willcartfood/main_home/food_module/plus_membership/repository/plusmembership_repository.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

class PlusMembershipScreen extends StatefulWidget {
  const PlusMembershipScreen({super.key});

  @override
  State<PlusMembershipScreen> createState() => _PlusMembershipScreenState();
}

class _PlusMembershipScreenState extends State<PlusMembershipScreen> {
  late PlusmembershipBloc plusmembershipBloc;

  @override
  void initState() {
    plusmembershipBloc =
        PlusmembershipBloc(plusMembershipRepository: PlusMembershipRepository())
          ..add(getMemberShipDetailsEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Container(
            decoration: BoxDecoration(
                color: const Color(0xffECECEC),
                borderRadius: BorderRadius.circular(6)),
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            height: 30,
            width: 30,
            child: const Icon(
              Icons.chevron_left,
              color: ApplicationColours.darkColor,
            ),
          ),
        ),
        backgroundColor: const Color(0xffCC2B5E),
        elevation: 0,
      ),
      body: MultiBlocProvider(
        providers: [BlocProvider.value(value: plusmembershipBloc)],
        child: RefreshIndicator(
          onRefresh: () async {
            plusmembershipBloc.add(getMemberShipDetailsEvent());
          },
          child: BlocListener<PlusmembershipBloc, PlusmembershipState>(
            listener: (context, state) {
              if (state is MembershipConfirmedSuccess) {
                showAlertDialog(context, "Success",
                    'Plus Membership payment was successfull!!');
              }
              if (state is MembershipOrderCreatedSuccess) {
                print(state.createMemberData.paymentGatewayAccessKey);
                Razorpay razorpay = Razorpay();
                var options = {
                  'key':
                      state.createMemberData.paymentGatewayAccessKey.toString(),
                  'amount': int.parse(state.createMemberData.planAmount) * 100,
                  'name': 'Willcart Services',
                  'description': 'Plus Membership Purchase',
                  'retry': {'enabled': true, 'max_count': 1},
                  'send_sms_hash': true,
                  'prefill': {
                    'contact': state.createMemberData.customerMobile.toString(),
                    'email': state.createMemberData.customerEmail.toString()
                  },
                  'external': {
                    'wallets': ['paytm']
                  }
                };
                razorpay.on(
                    Razorpay.EVENT_PAYMENT_ERROR, handlePaymentErrorResponse);
                razorpay.on(
                  Razorpay.EVENT_PAYMENT_SUCCESS,
                  (response) {
                    plusmembershipBloc.add(confirmMembershipOrderEvent(
                        razorpayOrderId: state.createMemberData.razorpayOrderId,
                        paymentRefId: response.paymentId.toString()));
                  },
                );
                razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET,
                    handleExternalWalletSelected);
                razorpay.open(options);
              }
            },
            child: BlocBuilder<PlusmembershipBloc, PlusmembershipState>(
              bloc: plusmembershipBloc,
              builder: (context, state) {
                if (state is PlusMembershipDetailsLoadedSuccess) {
                  return SingleChildScrollView(
                    child: Container(
                      height: MediaQuery.of(context).size.height,
                      width: MediaQuery.of(context).size.width,
                      decoration: const BoxDecoration(
                          gradient: LinearGradient(colors: [
                        Color(0xffCC2B5E),
                        Color(0xff753A88),
                      ], transform: GradientRotation(1.5))),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            state.status == 0
                                ? const Center(
                                    child: Text(
                                      'INVEST IN',
                                      style: TextStyle(
                                          color: ApplicationColours.whiteColor,
                                          fontSize: 13),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            Image.asset(
                              'assets/home_page/Plusmembership.png',
                              width: 262.54,
                              height: 57,
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: SizedBox(
                                height: 134,
                                width: double.infinity,
                                child: Stack(
                                  children: [
                                    Align(
                                      alignment: Alignment.bottomCenter,
                                      child: Container(
                                        height: 123,
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(6),
                                            border: Border.all(
                                              color:
                                                  ApplicationColours.whiteColor,
                                              width: 1,
                                            )),
                                        child: Column(
                                          children: [
                                            const SizedBox(
                                              height: 5,
                                            ),
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  state
                                                      .plusMembershipData.amount
                                                      .toString(),
                                                  style: const TextStyle(
                                                      fontSize: 32,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: Color(0xffffffff),
                                                      height: 1.5),
                                                ),
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      state.plusMembershipData
                                                          .cutoffAmount
                                                          .toString(),
                                                      style: const TextStyle(
                                                          fontSize: 16,
                                                          color:
                                                              Color(0xffffffff),
                                                          decoration:
                                                              TextDecoration
                                                                  .lineThrough,
                                                          height: 1.5),
                                                    ),
                                                    Text(
                                                      'for ${state.plusMembershipData.durationMonths.toString()} Months',
                                                      style: const TextStyle(
                                                          fontSize: 10,
                                                          color:
                                                              Color(0xffffffff),
                                                          height: 1.5),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            state.status == 1
                                                ? Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: Center(
                                                      child: Column(
                                                        children: [
                                                          const Text(
                                                              'Plus membership is Active',
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .white,
                                                                  fontSize: 14,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500)),
                                                          const SizedBox(
                                                            height: 8,
                                                          ),
                                                          Text(
                                                              'Membership validity: ${state.subscribe_end_date}',
                                                              style: const TextStyle(
                                                                  color: Colors
                                                                      .white,
                                                                  fontSize: 14,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500))
                                                        ],
                                                      ),
                                                    ),
                                                  )
                                                : Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        vertical: 5,
                                                        horizontal: 10),
                                                    child: MaterialButton(
                                                      onPressed: () {
                                                        BlocProvider.of<
                                                                    PlusmembershipBloc>(
                                                                context)
                                                            .add(CreateMemberShipOrderEvent(
                                                                plan_amount: state
                                                                    .plusMembershipData
                                                                    .amount));
                                                      },
                                                      minWidth: double.infinity,
                                                      color: ApplicationColours
                                                          .whiteColor,
                                                      shape: OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(8),
                                                          borderSide:
                                                              BorderSide.none),
                                                      child: const Text(
                                                        'Join Plus',
                                                        style: TextStyle(
                                                            color: Color(
                                                                0xffBE2D65)),
                                                      ),
                                                    ),
                                                  )
                                          ],
                                        ),
                                      ),
                                    ),
                                    Align(
                                      alignment: Alignment.topCenter,
                                      child: Container(
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(18),
                                            color:
                                                ApplicationColours.whiteColor),
                                        height: 22,
                                        width: 146,
                                        child: const Center(
                                          child: Text(
                                            'SPECIAL OFFER FOR YOU',
                                            style: TextStyle(
                                                color: Color(0xffBE2D65),
                                                fontSize: 10,
                                                fontWeight: FontWeight.w500),
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            const Text(
                              'PLUS BENEFITS',
                              style: TextStyle(
                                  color: ApplicationColours.whiteColor),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 15),
                              child: Container(
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: ApplicationColours.whiteColor,
                                        width: 1.5),
                                    borderRadius: BorderRadius.circular(6),
                                    color: const Color(0x4affffff)),
                                child: Column(
                                  children: [
                                    for (int i = 0;
                                        i < state.plusMembershipBenefits.length;
                                        i++) ...[
                                      ListTile(
                                        leading: CircleAvatar(
                                          backgroundImage: NetworkImage(
                                            state.plusMembershipBenefits[i]
                                                .image,
                                          ),
                                          backgroundColor:
                                              const Color(0xffBE2D65),
                                        ),
                                        title: Text(
                                          state.plusMembershipBenefits[i].title,
                                          style: const TextStyle(
                                              color:
                                                  ApplicationColours.whiteColor,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500),
                                        ),
                                        subtitle: HtmlWidget(state
                                            .plusMembershipBenefits[i]
                                            .description),
                                        // Text(
                                        //   state.plusMembershipBenefits[i].description,
                                        //   style: const TextStyle(
                                        //       color: ApplicationColours.whiteColor,
                                        //       fontSize: 10,
                                        //       fontWeight: FontWeight.w400),
                                        // ),
                                      ),
                                    ]
                                  ],
                                ),
                              ),
                            ),
                            // Padding(
                            //   padding: const EdgeInsets.symmetric(
                            //       horizontal: 12, vertical: 15),
                            //   child: Container(
                            //     padding: const EdgeInsets.symmetric(vertical: 8),
                            //     decoration: BoxDecoration(
                            //         border: Border.all(
                            //             color: ApplicationColours.whiteColor,
                            //             width: 1.5),
                            //         borderRadius: BorderRadius.circular(6),
                            //         color: const Color(0x4affffff)),
                            //     child: ListTile(
                            //       leading: Image.asset(
                            //         'assets/home_page/gift 1.png',
                            //         height: 30,
                            //         width: 30,
                            //       ),
                            //       minLeadingWidth: 8,
                            //       title: const Text(
                            //         'Most Customers like you save over ₹400 per month with the Flamingo Membership Plan',
                            //         style: TextStyle(
                            //             color: ApplicationColours.whiteColor,
                            //             fontSize: 12,
                            //             fontWeight: FontWeight.w400),
                            //       ),
                            //     ),
                            //   ),
                            // ),
                            const SizedBox(
                              height: 10,
                            ),
                            // const Text(
                            //   'PLUS BENEFITS',
                            //   style: TextStyle(color: ApplicationColours.whiteColor),
                            // ),
                            state.status == 2
                                ? Padding(
                                    padding: const EdgeInsets.only(
                                        left: 25, right: 25),
                                    child: Text(
                                        'Your plus membership was expired on ${state.subscribe_end_date}. Please do the renewal/select plan',
                                        style: const TextStyle(
                                            color: Colors.yellow,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500)),
                                  )
                                : const SizedBox.shrink(),
                            state.status == 1
                                ? const SizedBox.shrink()
                                : Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 25),
                                    child: MaterialButton(
                                      onPressed: () {
                                        // BlocProvider(
                                        //   create: PlusmembershipBloc(plusMembershipRepository:
                                        //   PlusMembershipRepository()
                                        //   )));
                                        BlocProvider.of<PlusmembershipBloc>(
                                                context)
                                            .add(CreateMemberShipOrderEvent(
                                                plan_amount: state
                                                    .plusMembershipData
                                                    .amount));
                                      },
                                      // Navigator.pushNamed(context, '/Booking4'),
                                      color: ApplicationColours.whiteColor,
                                      height: 59,
                                      minWidth: double.infinity,
                                      shape: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          borderSide: BorderSide.none),
                                      child: Column(
                                        children: [
                                          const Text(
                                            'SELECT A PLAN',
                                            style: TextStyle(
                                                color: Color(0xffBC2E66)),
                                          ),
                                          const SizedBox(
                                            height: 3,
                                          ),
                                          Text(
                                            'Start at ₹${state.plusMembershipData.amount} for ${state.plusMembershipData.durationMonths} Months',
                                            style: const TextStyle(
                                                color: Color(0xff000000),
                                                fontSize: 12),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                          ],
                        ),
                      ),
                    ),
                  );
                }
                return const Center(child: ThemeSpinner());
              },
            ),
          ),
        ),
      ),
    );
  }

  void handlePaymentErrorResponse(PaymentFailureResponse response) {
    /*
    * PaymentFailureResponse contains three values:
    * 1. Error Code
    * 2. Error Description
    * 3. Metadata
    * */
    showAlertDialog(context, "Payment Failed",
        "Code: ${response.code}\nDescription: ${response.message}\nMetadata:${response.message.toString()}");
  }

  void handlePaymentSuccessResponse(
      PaymentSuccessResponse response, String razorpayOrderId) {
    /*
    * Payment Success Response contains three values:
    * 1. Order ID
    * 2. Payment ID
    * 3. Signature
    * */
    print(razorpayOrderId);
    plusmembershipBloc.add(confirmMembershipOrderEvent(
        razorpayOrderId: razorpayOrderId.toString(),
        paymentRefId: response.paymentId.toString()));
  }

  void handleExternalWalletSelected(ExternalWalletResponse response) {
    showAlertDialog(
        context, "External Wallet Selected", "${response.walletName}");
  }

  void showAlertDialog(BuildContext context, String title, String message) {
    // set up the buttons
    Widget continueButton = ElevatedButton(
      child: const Text("Ok"),
      onPressed: () {
        Navigator.pop(context);
        plusmembershipBloc.add(getMemberShipDetailsEvent());
      },
    );
    // set up the AlertDialog
    AlertDialog alert = AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        continueButton,
      ],
    );
    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }
}
