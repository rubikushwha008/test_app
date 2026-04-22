// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:razorpay_flutter/razorpay_flutter.dart';
// import 'package:willcartfood/utility/constant/application_colours.dart';
// import 'package:willcartfood/widgets/shimmer_data.dart';

// import '../logic/my_wallet_cubit.dart';
// import '../logic/my_wallet_state.dart';

// class MyWallet extends StatefulWidget {
//   const MyWallet({super.key});

//   @override
//   State<MyWallet> createState() => _MyWalletState();
// }

// class _MyWalletState extends State<MyWallet> {
//   TextEditingController amountController = TextEditingController();
//   final _formKey = GlobalKey<FormState>();
//   bool showAddMoney = false;

//   void handlePaymentErrorResponse(PaymentFailureResponse response) {
//     /*
//     * PaymentFailureResponse contains three values:
//     * 1. Error Code
//     * 2. Error Description
//     * 3. Metadata
//     * */
//     // showAlertDialog(context, "Payment Failed",
//     //     "Code: ${response.code}\nDescription: ${response.message}\nMetadata:${response.error.toString()}");
//   }

//   void handlePaymentSuccessResponse(PaymentSuccessResponse response, context) {
//     /*
//     * Payment Success Response contains three values:
//     * 1. Order ID
//     * 2. Payment ID
//     * 3. Signature
//     * */
//     // Paymentsuccess_api(
//     //     amount, razorpay_order_id, ref_id, response.paymentId.toString());
//   }

//   void handleExternalWalletSelected(ExternalWalletResponse response) {
//     // showAlertDialog(
//     //     context, "External Wallet Selected", "${response.walletName}");
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Theme(
//       data: ThemeData(
//         textTheme: const TextTheme(
//           titleSmall: TextStyle(fontSize: 13, color: Color(0xff000000)),
//           bodyMedium: TextStyle(fontSize: 12, color: Color(0xff383838)),
//         ),
//       ),
//       child: Scaffold(
//         backgroundColor: ApplicationColours.backgroundColor,
//         appBar: AppBar(
//           automaticallyImplyLeading: false,
//           leading: Padding(
//             padding: const EdgeInsets.all(5.0),
//             child: InkWell(
//               onTap: () => Navigator.pop(context),
//               child: Container(
//                 decoration: BoxDecoration(
//                     color: const Color(0xffECECEC),
//                     borderRadius: BorderRadius.circular(6)),
//                 margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//                 height: 30,
//                 width: 30,
//                 child: const Icon(
//                   Icons.chevron_left,
//                   color: ApplicationColours.darkColor,
//                 ),
//               ),
//             ),
//           ),
//           titleSpacing: 0,
//           backgroundColor: ApplicationColours.mainColor,
//           elevation: 0,
//           title: const Text(
//             'My Wallet',
//             style:
//                 TextStyle(color: ApplicationColours.whiteColor, fontSize: 16),
//           ),
//         ),
//         body: SingleChildScrollView(
//             child: BlocProvider<MyWalletCubit>(
//                 create: (context) => MyWalletCubit(page: '1'),
//                 child: BlocConsumer<MyWalletCubit, MyWalletState>(
//                   listener: (context, state) {
                    
//                    },
//                   builder: (context, state) {
//                     return BlocBuilder<MyWalletCubit, MyWalletState>(
//                         builder: (context, state) {
//                       if (state is MyWalletLoadedState) {
//                         return Form(
//                           key: _formKey,
//                           child: RefreshIndicator(
//                             onRefresh: () async {
//                               MyWalletCubit(page: '1');
//                             },
//                             child: Column(
//                               children: [
//                                 Container(
//                                   decoration: const BoxDecoration(
//                                     color: ApplicationColours.blackColor,
//                                     borderRadius: BorderRadius.only(
//                                       bottomLeft: Radius.circular(25),
//                                       bottomRight: Radius.circular(25),
//                                     ),
//                                   ),
//                                   child: Padding(
//                                     padding: const EdgeInsets.only(
//                                         left: 24, right: 24, bottom: 24),
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.start,
//                                       children: [
//                                         const Text(
//                                           'Balance',
//                                           style: TextStyle(
//                                               fontSize: 16,
//                                               color: ApplicationColours
//                                                   .whiteColor),
//                                         ),
//                                         Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             Text(
//                                               '₹ ${state.MyWalletData.walletBalance.toString()}',
//                                               style: const TextStyle(
//                                                   fontSize: 40,
//                                                   color: ApplicationColours
//                                                       .darkGreenColour,
//                                                   fontWeight: FontWeight.bold),
//                                             ),
//                                             if (!showAddMoney)
//                                               InkWell(
//                                                 onTap: () {
//                                                   setState(() {
//                                                     showAddMoney = true;
//                                                   });
//                                                 },
//                                                 child: const CircleAvatar(
//                                                   backgroundColor:
//                                                       ApplicationColours
//                                                           .backColor,
//                                                   radius: 15,
//                                                   child: Icon(
//                                                     Icons.add,
//                                                     color: ApplicationColours
//                                                         .mainColor,
//                                                   ),
//                                                 ),
//                                               ),
//                                           ],
//                                         ),
//                                         if (showAddMoney)
//                                           Column(
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             children: [
//                                               const SizedBox(
//                                                 height: 10,
//                                               ),
//                                               const Text(
//                                                 'Add Money to Wallet',
//                                                 style: TextStyle(
//                                                     color: ApplicationColours
//                                                         .whiteColor,
//                                                     fontSize: 14,
//                                                     fontWeight:
//                                                         FontWeight.w500),
//                                               ),
//                                               const SizedBox(
//                                                 height: 10,
//                                               ),
//                                               TextFormField(
//                                                 style: const TextStyle(
//                                                     fontSize: 20,
//                                                     color: Colors.white,
//                                                     fontWeight:
//                                                         FontWeight.bold),
//                                                 controller: amountController,
//                                                 keyboardType:
//                                                     TextInputType.number,
//                                                 inputFormatters: <TextInputFormatter>[
//                                                   FilteringTextInputFormatter
//                                                       .allow(RegExp("[0-9]")),
//                                                   FilteringTextInputFormatter
//                                                       .deny(RegExp('^0+')),
//                                                   LengthLimitingTextInputFormatter(
//                                                       10),
//                                                   FilteringTextInputFormatter
//                                                       .digitsOnly,
//                                                 ],
//                                                 decoration:
//                                                     const InputDecoration(
//                                                   contentPadding:
//                                                       EdgeInsets.symmetric(
//                                                           horizontal: 10),
//                                                   focusedBorder:
//                                                       OutlineInputBorder(
//                                                     borderRadius:
//                                                         BorderRadius.all(
//                                                             Radius.circular(4)),
//                                                     borderSide: BorderSide(
//                                                         width: 1,
//                                                         color:
//                                                             ApplicationColours
//                                                                 .whiteColor),
//                                                   ),
//                                                   disabledBorder:
//                                                       OutlineInputBorder(
//                                                     borderRadius:
//                                                         BorderRadius.all(
//                                                             Radius.circular(4)),
//                                                     borderSide: BorderSide(
//                                                         width: 1,
//                                                         color:
//                                                             ApplicationColours
//                                                                 .whiteColor),
//                                                   ),
//                                                   enabledBorder:
//                                                       OutlineInputBorder(
//                                                     borderRadius:
//                                                         BorderRadius.all(
//                                                             Radius.circular(4)),
//                                                     borderSide: BorderSide(
//                                                         width: 1,
//                                                         color:
//                                                             ApplicationColours
//                                                                 .whiteColor),
//                                                   ),
//                                                   border: OutlineInputBorder(
//                                                     borderRadius:
//                                                         BorderRadius.all(
//                                                             Radius.circular(4)),
//                                                     borderSide: BorderSide(
//                                                         width: 1,
//                                                         color:
//                                                             ApplicationColours
//                                                                 .whiteColor),
//                                                   ),
//                                                   errorBorder:
//                                                       OutlineInputBorder(
//                                                     borderRadius:
//                                                         BorderRadius.all(
//                                                             Radius.circular(4)),
//                                                     borderSide: BorderSide(
//                                                         width: 1,
//                                                         color:
//                                                             ApplicationColours
//                                                                 .whiteColor),
//                                                   ),
//                                                   hintText: 'Enter Amount',
//                                                   hintStyle: TextStyle(
//                                                       color: ApplicationColours
//                                                           .whiteColor),
//                                                 ),
//                                                 validator: (text) {
//                                                   if (text == null ||
//                                                       text.isEmpty) {
//                                                     return "Amount can't be empty";
//                                                   }
//                                                   return null;
//                                                 },
//                                               ),
//                                               const SizedBox(
//                                                 height: 10,
//                                               ),
//                                               MaterialButton(
//                                                 onPressed: () {
//                                                   FocusManager
//                                                       .instance.primaryFocus
//                                                       ?.unfocus();
//                                                   if (_formKey.currentState!
//                                                       .validate()) {
//                                                     final bloc = BlocProvider
//                                                         .of<MyWalletCubit>(
//                                                             context);
//                                                     // bloc.addcash_api(context,
//                                                     //     amountController.text);
//                                                   }
//                                                 },
//                                                 minWidth: double.infinity,
//                                                 color: ApplicationColours
//                                                     .whiteColor,
//                                                 height: 44,
//                                                 child: const Text(
//                                                   'Proceed to Add',
//                                                   style: TextStyle(
//                                                       color: ApplicationColours
//                                                           .mainColor,
//                                                       fontWeight:
//                                                           FontWeight.w500),
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                                 const Text(
//                                   'Transactions',
//                                   style: TextStyle(
//                                       fontWeight: FontWeight.w500,
//                                       fontSize: 16,
//                                       height: 2,
//                                       color: ApplicationColours.darkColor),
//                                 ),
//                                 const Padding(
//                                   padding: EdgeInsets.only(right: 10, left: 10),
//                                   child: Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Text(
//                                         'Transaction Id',
//                                         style: TextStyle(
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: 14,
//                                             height: 2,
//                                             color:
//                                                 ApplicationColours.darkColor),
//                                       ),
//                                       Text(
//                                         'Status',
//                                         style: TextStyle(
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: 14,
//                                             height: 2,
//                                             color:
//                                                 ApplicationColours.darkColor),
//                                       ),
//                                       Text(
//                                         'Cash',
//                                         style: TextStyle(
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: 14,
//                                             height: 2,
//                                             color:
//                                                 ApplicationColours.darkColor),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 ListView.builder(
//                                   itemCount: state.MyWalletData.data.length,
//                                   shrinkWrap: true,
//                                   itemBuilder: (context, i) {
//                                     return Padding(
//                                       padding: const EdgeInsets.only(
//                                           right: 10, left: 10, bottom: 5),
//                                       child: Row(
//                                         // mainAxisAlignment:
//                                         //     MainAxisAlignment.spaceEvenly,
//                                         children: [
//                                           Expanded(
//                                             flex: 5,
//                                             child: Column(
//                                               children: [
//                                                 Row(
//                                                   mainAxisAlignment:
//                                                       MainAxisAlignment.center,
//                                                   children: [
//                                                     Text(
//                                                       '#${state.MyWalletData.data[i].id}',
//                                                       style: const TextStyle(
//                                                           height: 2),
//                                                     ),
//                                                     InkWell(
//                                                         onTap: () {
//                                                           showDialog(
//                                                               context: context,
//                                                               builder:
//                                                                   (context) {
//                                                                 return AlertDialog(
//                                                                   title: const Text(
//                                                                       "Remarks"),
//                                                                   content: Text(state
//                                                                       .MyWalletData
//                                                                       .data[i]
//                                                                       .comment),
//                                                                 );
//                                                               });

//                                                           // showDialog(
//                                                           //   context: context,
//                                                           //   builder:
//                                                           //       (BuildContext
//                                                           //           context) {
//                                                           //     return
//                                                           //   },
//                                                           // );
//                                                         },
//                                                         child: Padding(
//                                                           padding:
//                                                               const EdgeInsets
//                                                                   .symmetric(
//                                                                   horizontal:
//                                                                       5),
//                                                           child: Icon(
//                                                             Icons.visibility,
//                                                             color: Colors
//                                                                 .grey.shade300,
//                                                             size: 15,
//                                                           ),
//                                                         )),
//                                                   ],
//                                                 ),
//                                                 Text(state.MyWalletData.data[i]
//                                                     .createdAt),
//                                               ],
//                                             ),
//                                           ),
//                                           Expanded(
//                                             flex: 5,
//                                             child: Column(
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.end,
//                                               children: [
//                                                 Text(
//                                                   state.MyWalletData.data[i]
//                                                       .type,
//                                                   textAlign: TextAlign.end,
//                                                   style: TextStyle(
//                                                       color: state
//                                                                   .MyWalletData
//                                                                   .data[i]
//                                                                   .type ==
//                                                               'Credit'
//                                                           ? Colors.green
//                                                           : const Color(
//                                                               0xffC24545)),
//                                                 ),
//                                                 // Text(
//                                                 //   '${state.MyWalletData.data[i].comment}',
//                                                 //   style: TextStyle(height: 2),
//                                                 // ),
//                                               ],
//                                             ),
//                                           ),
//                                           Expanded(
//                                               flex: 5,
//                                               child: state.MyWalletData.data[i]
//                                                           .type ==
//                                                       'Credit'
//                                                   ? Text(
//                                                       "+₹${state.MyWalletData.data[i].amount}",
//                                                       textAlign: TextAlign.end,
//                                                     )
//                                                   : Text(
//                                                       "-₹${state.MyWalletData.data[i].amount}",
//                                                       textAlign: TextAlign.end,
//                                                     ))
//                                         ],
//                                       ),
//                                     );
//                                   },
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       }
//                       return SizedBox(
//                         height: 15 * 30.0,
//                         child: ListView.builder(
//                             physics: const NeverScrollableScrollPhysics(),
//                             itemCount: 15,
//                             scrollDirection: Axis.vertical,
//                             itemBuilder: (context, index) {
//                               return Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: buildSimmer1(
//                                     height: 22, width: double.infinity),
//                               );
//                             }),
//                       );
//                       // Center(
//                       //   child: Padding(
//                       //     padding: const EdgeInsets.all(50.0),
//                       //     child: ThemeSpinner(
//                       //       color: Colors.green,
//                       //     ),
//                       //   ),
//                       // );
//                     });
//                   },
//                 ))),
//       ),
//     );
//   }
// }
