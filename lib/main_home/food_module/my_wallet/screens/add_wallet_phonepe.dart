// import 'dart:convert';
// import 'dart:io';
// import 'dart:math';

// import 'package:crypto/crypto.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:intl/intl.dart';
// import 'package:phonepe_payment_sdk/phonepe_payment_sdk.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import '../../../../authentication/auth_shared_preference/authentication_token_shared_pref.dart';
// import '../../../../utility/constant/application_colours.dart';

// class PhonePeCheckout extends StatefulWidget {
//   final double total;
//   final double min_balance;
//   final double cash_bonus_per;
//   final double enteredAmount;
//   final double taxAmount;
//   final double bonusAmount;
//   final double bonusPercent;
//   final double PayableAmount;
//   const PhonePeCheckout(
//       {super.key,
//       required this.total,
//       required this.min_balance,
//       required this.cash_bonus_per,
//       required this.enteredAmount,
//       required this.taxAmount,
//       required this.bonusAmount,
//       required this.bonusPercent,
//       required this.PayableAmount});

//   @override
//   _PhonePeCheckoutState createState() => _PhonePeCheckoutState();
// }

// class _PhonePeCheckoutState extends State<PhonePeCheckout> {
//   @override
//   void initState() {
//     super.initState();

//     //getPackageSignatureForAndroid();
//     isPhonePeInstalled();
//     isGpayInstalled();
//     isPaytmInstalled();
//   }

//   bool showMore = false;
//   String errorMsg = '';
//   String txnId = '';
//   bool installedPhonepay = false;
//   bool installedGooglepay = false;
//   bool installedPaytm = false;
//   //String type="CARD";
//   //String mode="CARD";

//   String environmentValue = 'PRODUCTION';
//   String merchantId = "M1LKZK4M06OY";
//   String apiKey = "1a5aaa53-f487-47b3-86e9-1f52c5f3ff70";
//   String callbackUrl = '';
//   String packageName = "com.phonepe.app";

//   String appId = "7957b21ba8014f66938e5a5dd7de8d3c";
//   String merchantUserId = "9910794025";
//   bool enableLogs = true;
//   Object? result;
//   String body = "";
//   String callback = "11Khiladi";
//   String checksum = "";
//   Map<String, String> headers = {};
//   Map<String, String> pgHeaders = {"Content-Type": "application/json"};
//   String apiEndPoint = "/pg/v1/pay";
//   String apiEndPointStatus = "/pg/v1/pay";

//   final authPref = AuthenticationTokenSharedPref();

//   // String environmentValue = 'UAT_SIM'; //'UAT', 'UAT_SIM', 'PRODUCTION'
//   // String merchantId = "PGTESTPAYUAT";
//   // String apiKey= "099eb0cd-02cf-4e2a-8aca-3e6c6aff0399";
//   // String callbackUrl= AppConstants.phonepayCallBack;
//   // String packageName = "com.phonepe.simulator";

//   void isPhonePeInstalled() {
//     initPhonePeSdk();
//     PhonePePaymentSdk.isPhonePeInstalled()
//         .then((isPhonePeInstalled) => {
//               setState(() {
//                 result = 'PhonePe Installed - $isPhonePeInstalled';
//                 installedPhonepay = isPhonePeInstalled;
//               })
//             })
//         .catchError((error) {
//       handleError(error);
//       return <dynamic>{};
//     });
//   }

//   void isGpayInstalled() {
//     initPhonePeSdk();
//     PhonePePaymentSdk.isGPayAppInstalled()
//         .then((isGpayInstalled) => {
//               setState(() {
//                 result = 'GPay Installed - $isGpayInstalled';
//                 installedGooglepay = isGpayInstalled;
//               })
//             })
//         .catchError((error) {
//       handleError(error);
//       return <dynamic>{};
//     });
//   }

//   // void isPaytmInstalled() {
//   //   initPhonePeSdk();
//   //   PhonePePaymentSdk.isPaytmAppInstalled()
//   //       .then((isPaytmInstalled) => {
//   //             setState(() {
//   //               result = 'Paytm Installed - $isPaytmInstalled';
//   //               installedPaytm = isPaytmInstalled;
//   //             })
//   //           })
//   //       .catchError((error) {
//   //     handleError(error);
//   //     return <dynamic>{};
//   //   });
//   // }

//   void initiatedPayment(type, mode) async {
//     try {
//       if (double.parse(widget.enteredAmount
//               .toStringAsFixed(2)
//               .toString()
//               .replaceAll(',', '')) <
//           double.parse(widget.min_balance
//               .toStringAsFixed(2)
//               .toString()
//               .replaceAll(',', ''))) {
//         setState(() {
//           errorMsg = "Payment should be greater than ${widget.min_balance}";
//         });
//         return;
//       }
//       print('Payment started');
//       SharedPreferences preferences = await SharedPreferences.getInstance();

//       final accesstoken = await authPref.getAccessToken();
//       Random random = Random();
//       int randomNumber = random.nextInt(100000);
//       setState(() {
//         txnId =
//             "TX$mode${DateFormat('yyyyMMddHHmm').format(DateTime.now())}$randomNumber";
//       });

//       final url = Uri.parse('');

//       // Log the auth token
//       print('Auth Token: $accesstoken');

//       // Create the request body as a JSON string
//       final Map<String, dynamic> requestBody = {
//         "amount": widget.enteredAmount,
//         "taxAmount": widget.taxAmount,
//         "bonusAmount": widget.bonusAmount,
//         "bonusPercent": widget.cash_bonus_per,
//         "orderId": txnId,
//         "type": type,
//         "mode": mode
//       };

//       // Log the request URL, headers, and body
//       print('Request URL: $url');
//       print('Request Body: $requestBody');

//       // Send a POST request with JSON body
//       final response = await http.post(
//         url,
//         body: json.encode(requestBody), // Convert request body to JSON
//       );

//       if (response.statusCode == 200) {
//         print('responseresponse ${response.toString()}');
//         // final Map<String, dynamic> responseData =
//         // json.decode(response.body) as Map<String, dynamic>;
//         //
//         // Check if the response contains a 'data' key
//         startPGTransaction(type, txnId);
//       } else {
//         // Handle API request failure
//         print(
//             'Upcoming Matches API Request failed with status code: ${response.statusCode}');
//         print('Response body: ${response.body}');
//       }
//     } catch (error) {
//       print("Error : $error");
//     }
//   }

//   Future<void> updatePayment(status) async {
//     print('Fetching score data...');
//     final accesstoken = await authPref.getAccessToken();

//     var url = Uri.parse('');
//     if (environmentValue == 'UAT_SIM') {
//       url = Uri.parse('');
//     }

//     final Map<String, dynamic> requestBody = {
//       "marchentID": merchantId,
//       "marchentTrxId": txnId,
//     };
// //WT123452715
//     print('requestBody ${requestBody.toString()}');

//     try {
//       final response = await http.post(
//         url,
//         headers: headers,
//         body: jsonEncode(requestBody),
//       );

//       print('getContest API Response:');

//       if (response.statusCode == 200) {
//         print('response.body ${response.body}');
//         final Map<String, dynamic> responseData =
//             json.decode(response.body) as Map<String, dynamic>;
//         if (status == 'SUCCESS') Navigator.pop(context);
//       } else {
//         print('API Request failed with status code: ${response.statusCode}');
//         print('Response body: ${response.body}');
//       }
//     } catch (error) {
//       print("Error : $error");
//     }
//   }

//   void initPhonePeSdk() {
//     PhonePePaymentSdk.init(environmentValue, appId, merchantId, enableLogs)
//         .then((isInitialized) => {
//               setState(() {
//                 result = 'PhonePe SDK Initialized - $isInitialized';
//               })
//               //print('PhonePe SDK Initialized - $isInitialized')
//               //
//             })
//         .catchError((error) {
//       handleError(error);
//       return <dynamic>{};
//     });
//   }

//   // void getPackageSignatureForAndroid() {
//   //   if (Platform.isAndroid) {
//   //     PhonePePaymentSdk.getPackageSignatureForAndroid()
//   //         .then((packageSignature) =>
//   //             {print('getPackageSignatureForAndroid - $packageSignature')})
//   //         .catchError((error) {
//   //       handleError(error);
//   //       return <dynamic>{};
//   //     });
//   //   }
//   // }

//   void handleError(error) {
//     setState(() {
//       if (error is Exception) {
//         result = error.toString();
//       } else {
//         result = {"error": error};
//       }
//     });
//   }

//   void startPGTransaction(type, txnId) async {
//     try {
//       initPhonePeSdk();
//       getPackageSignatureForAndroid();

//       // Map<String, Object> mydataUpiCollect = {
//       //   "merchantId": merchantId,
//       //   "merchantTransactionId": txnId,
//       //   "merchantUserId": merchantUserId,
//       //   "amount": 10000,
//       //   "callbackUrl": callbackUrl,
//       //   "mobileNumber": "7570000600",
//       //   "paymentInstrument": {
//       //     "type": "UPI_COLLECT",
//       //     "vpa": "test-vpa@ybl"
//       //   }
//       // };

//       // Map<String,Object> payNetBanking ={
//       //   "merchantId": merchantId,
//       //   "merchantTransactionId": txnId,
//       //   "merchantUserId": merchantUserId,
//       //   "amount": 10000,
//       //   "redirectUrl": ApiUrl,
//       //   "redirectMode": "REDIRECT",
//       //   "callbackUrl": callbackUrl,
//       //   "mobileNumber": "7570000600",
//       //   "paymentInstrument": {
//       //     "type": "NET_BANKING",
//       //     "bankId": "SBIN"
//       //   }
//       // };

//       String jsonData = "";
//       String amt = (widget.PayableAmount * 100).toString();
//       List<String> amtList = amt.split(".");
//       print('amt = $amt');
//       //String type="PHONEPAY";

//       switch (type) {
//         case "PHONEPAY":
//           Map<String, Object> mydataUpi = {
//             "merchantId": merchantId,
//             "merchantTransactionId": txnId,
//             "merchantUserId": merchantUserId,
//             "amount": amtList[0],
//             "callbackUrl": callbackUrl,
//             "mobileNumber": "7570000600",
//             "deviceContext": {"deviceOS": "ANDROID"},
//             "paymentInstrument": {
//               "type": "UPI_INTENT",
//               "targetApp": "com.phonepe.app"
//             }
//           };
//           packageName = "com.phonepe.app";
//           //packageName = "com.phonepe.simulator";

//           jsonData = jsonEncode(mydataUpi);
//           break;
//         case "GOOGLEPAY":
//           Map<String, Object> mydataUpi = {
//             "merchantId": merchantId,
//             "merchantTransactionId": txnId,
//             "merchantUserId": merchantUserId,
//             "amount": amtList[0],
//             "callbackUrl": callbackUrl,
//             "mobileNumber": "7570000600",
//             "deviceContext": {"deviceOS": "ANDROID"},
//             "paymentInstrument": {
//               "type": "UPI_INTENT",
//               "targetApp": "com.google.android.apps.nbu.paisa.user"
//             }
//           };
//           packageName = "com.google.android.apps.nbu.paisa.user";
//           //packageName = "com.phonepe.simulator";
//           jsonData = jsonEncode(mydataUpi);
//           // Do something for apples
//           break;
//         case "PAYTM":
//           Map<String, Object> mydataUpi = {
//             "merchantId": merchantId,
//             "merchantTransactionId": txnId,
//             "merchantUserId": merchantUserId,
//             "amount": amtList[0],
//             "callbackUrl": callbackUrl,
//             "mobileNumber": "7570000600",
//             "deviceContext": {"deviceOS": "ANDROID"},
//             "paymentInstrument": {
//               "type": "UPI_INTENT",
//               "targetApp": "net.one97.paytm"
//             }
//           };
//           packageName = "net.one97.paytm";
//           //packageName = "com.phonepe.simulator";
//           jsonData = jsonEncode(mydataUpi);
//           // Do something for apples
//           break;
//         case "CARD":
//           Map<String, Object> mydataCard = {
//             "merchantId": merchantId,
//             "merchantTransactionId": txnId,
//             "merchantUserId": merchantUserId,
//             "amount": amtList[0],
//             "redirectMode": "REDIRECT",
//             "callbackUrl": callbackUrl,
//             "mobileNumber": "7570000600",
//             "paymentInstrument": {"type": "PAY_PAGE"}
//           };
//           jsonData = jsonEncode(mydataCard);
//           break;
//         default:
//         // Do something for other fruits
//       }

//       //String jsonData = jsonEncode(mydataCard);
//       //String jsonData = jsonEncode(mydataUpi);
//       //String jsonData = jsonEncode(mydataUpiCollect);
//       //String jsonData = jsonEncode(payNetBanking);

//       body = base64Encode(utf8.encode(jsonData));
//       checksum =
//           sha256.convert(utf8.encode(body + apiEndPoint + apiKey)).toString();
//       checksum = "$checksum###1";
//       checksum = checksum;
//       print('before checksum $jsonData');
//       print('before base64 $body');
//       //print('before checksum ${body + apiEndPoint + apiKey}');
//       print('checksum $checksum');

//       PhonePePaymentSdk.startTransaction(body, callback, checksum, packageName)
//           .then((response) async {
//         print('Received Response');
//         print(jsonEncode(response));
//         setState(() {
//           if (response != null) {
//             //print("response ${response}");
//             String status = response['status'].toString();
//             String error = response['error'].toString();
//             if (status == 'SUCCESS') {
//               updatePayment(status);
//               result = "Flow Completed - Status: Success!";
//               print("Flow Completed - Status: Success!");
//             } else {
//               updatePayment(status);
//               result = "Flow Completed - Status: $status and Error: $error";
//               print("Flow Completed - Status: $status and Error: $error");
//               // showCustomSnackBar(
//               //     'Flow Completed - Status: $status and Error: $error',
//               //     isError: true);
//             }
//           } else {
//             result = "Flow Incomplete";
//           }
//         });
//       }).catchError((error) {
//         print('Error: ${error.toString()}');
//         handleError(error);
//         return <dynamic>{};
//       });
//     } catch (error) {
//       print('ErrorM: ${error.toString()}');
//       handleError(error);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, size: 23, color: Colors.white),
//           onPressed: () {
//             // Navigate back to the previous page
//             Navigator.of(context).pop();
//           },
//         ),
//         title: const Text(
//           "Payment Options",
//           style: TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.bold,
//               color: ApplicationColours.headingColor),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               width: 100,
//               color: Colors.white,
//               child: Padding(
//                 padding: const EdgeInsets.only(left: 13.0, top: 9, bottom: 9),
//                 child: Text(
//                   "Add ₹${widget.enteredAmount}",
//                   style: const TextStyle(
//                       fontSize: 13,
//                       fontWeight: FontWeight.bold,
//                       color: ApplicationColours.headingColor),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 15),
//             Padding(
//               padding: const EdgeInsets.only(left: 15.0, right: 15),
//               child: Container(
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(4),
//                 ),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Padding(
//                       padding: EdgeInsets.only(left: 10.0, top: 13),
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.star,
//                             color: Colors.black,
//                             size: 15,
//                           ),
//                           SizedBox(
//                             width: 8,
//                           ),
//                           Text(
//                             "PREFERRED PAYMENT",
//                             style: TextStyle(
//                                 fontSize: 12, fontWeight: FontWeight.w800),
//                           )
//                         ],
//                       ),
//                     ),
//                     installedPhonepay == true
//                         ? Row(
//                             children: [
//                               Padding(
//                                 padding:
//                                     const EdgeInsets.only(top: 18.0, left: 13),
//                                 child: Container(
//                                   height: 33,
//                                   width: 33,
//                                   decoration: BoxDecoration(
//                                     border: Border.all(
//                                       color: Colors.grey,
//                                       width: 0.3,
//                                     ),
//                                     borderRadius: BorderRadius.circular(4),
//                                   ),
//                                   child: const Padding(
//                                     padding: EdgeInsets.all(4.0),
//                                     child: Text('PPay'),
//                                   ),
//                                 ),
//                               ),
//                               const Padding(
//                                 padding: EdgeInsets.only(left: 12.0, top: 12),
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       "UPI",
//                                       style: TextStyle(
//                                           fontSize: 11,
//                                           color: Colors.grey,
//                                           fontWeight: FontWeight.bold),
//                                     ),
//                                     SizedBox(
//                                       height: 2,
//                                     ),
//                                     Text(
//                                       "PhonePe",
//                                       style: TextStyle(
//                                           fontSize: 13,
//                                           color:
//                                               ApplicationColours.headingColor,
//                                           fontWeight: FontWeight.bold),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               const Spacer(),
//                               Padding(
//                                 padding:
//                                     const EdgeInsets.only(right: 13.0, top: 3),
//                                 child: InkWell(
//                                   onTap: () {
//                                     initiatedPayment('PHONEPAY', 'UPI');
//                                   },
//                                   child: Container(
//                                     decoration: BoxDecoration(
//                                       color: Colors.green, // Background color
//                                       borderRadius: BorderRadius.circular(
//                                           4), // Rounded corners
//                                     ),
//                                     child: Padding(
//                                       padding: const EdgeInsets.only(
//                                           left: 12.0,
//                                           right: 12,
//                                           top: 7,
//                                           bottom: 7),
//                                       child: Center(
//                                         child: Text(
//                                           "ADD ₹${widget.PayableAmount}",
//                                           style: const TextStyle(
//                                               fontSize: 13,
//                                               color: Colors.white),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           )
//                         : const SizedBox(
//                             height: 0,
//                           ),
//                     installedPhonepay == true
//                         ? const Padding(
//                             padding:
//                                 EdgeInsets.only(left: 13.0, right: 13, top: 6),
//                             child: Divider(
//                               thickness: 0.5,
//                               color: Colors.black12,
//                             ),
//                           )
//                         : const SizedBox(
//                             height: 0,
//                           ),
//                     installedPaytm == true
//                         ? Row(
//                             children: [
//                               Padding(
//                                 padding:
//                                     const EdgeInsets.only(top: 18.0, left: 13),
//                                 child: Container(
//                                   height: 33,
//                                   width: 33,
//                                   decoration: BoxDecoration(
//                                     border: Border.all(
//                                       color: Colors.grey,
//                                       width: 0.3,
//                                     ),
//                                     borderRadius: BorderRadius.circular(4),
//                                   ),
//                                   child: const Padding(
//                                     padding: EdgeInsets.all(4.0),
//                                     child: Text('WEB'),
//                                   ),
//                                 ),
//                               ),
//                               const Padding(
//                                 padding: EdgeInsets.only(left: 12.0, top: 12),
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       "UPI",
//                                       style: TextStyle(
//                                           fontSize: 11,
//                                           color: Colors.grey,
//                                           fontWeight: FontWeight.bold),
//                                     ),
//                                     SizedBox(
//                                       height: 2,
//                                     ),
//                                     Text(
//                                       "PayTM UPI",
//                                       style: TextStyle(
//                                           fontSize: 13,
//                                           color: Colors.black,
//                                           fontWeight: FontWeight.bold),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               const Spacer(),
//                               Padding(
//                                 padding:
//                                     const EdgeInsets.only(right: 13.0, top: 3),
//                                 child: InkWell(
//                                   onTap: () {
//                                     initiatedPayment('PAYTM', 'UPI');
//                                   },
//                                   child: Container(
//                                     decoration: BoxDecoration(
//                                       border: Border.all(
//                                         color: Colors.grey,
//                                         width: 0.3,
//                                       ),
//                                       // Background color
//                                       borderRadius: BorderRadius.circular(
//                                           4), // Rounded corners
//                                     ),
//                                     child: Padding(
//                                       padding: const EdgeInsets.only(
//                                           left: 12.0,
//                                           right: 12,
//                                           top: 7,
//                                           bottom: 7),
//                                       child: Center(
//                                         child: Text(
//                                           "ADD ₹${widget.PayableAmount}",
//                                           style: const TextStyle(
//                                               fontSize: 13,
//                                               color: Colors.black),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           )
//                         : const SizedBox(
//                             height: 0,
//                           ),
//                     installedPaytm == true
//                         ? const Padding(
//                             padding:
//                                 EdgeInsets.only(left: 13.0, right: 13, top: 6),
//                             child: Divider(
//                               thickness: 0.5,
//                               color: Colors.black12,
//                             ),
//                           )
//                         : const SizedBox(
//                             height: 0,
//                           ),
//                     installedGooglepay == true
//                         ? Row(
//                             children: [
//                               Padding(
//                                 padding:
//                                     const EdgeInsets.only(top: 18.0, left: 13),
//                                 child: Container(
//                                   height: 33,
//                                   width: 33,
//                                   decoration: BoxDecoration(
//                                     border: Border.all(
//                                       color: Colors.grey,
//                                       width: 0.3,
//                                     ),
//                                     borderRadius: BorderRadius.circular(4),
//                                   ),
//                                   child: const SizedBox(
//                                       width: 38,
//                                       height: 28,
//                                       child: Text('GPay')),
//                                 ),
//                               ),
//                               const Padding(
//                                 padding: EdgeInsets.only(left: 12.0, top: 12),
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       "UPI",
//                                       style: TextStyle(
//                                           fontSize: 11,
//                                           color: Colors.grey,
//                                           fontWeight: FontWeight.bold),
//                                     ),
//                                     SizedBox(
//                                       height: 2,
//                                     ),
//                                     Text(
//                                       "Google Pay",
//                                       style: TextStyle(
//                                           fontSize: 13,
//                                           color:
//                                               ApplicationColours.headingColor,
//                                           fontWeight: FontWeight.bold),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               const Spacer(),
//                               Padding(
//                                 padding:
//                                     const EdgeInsets.only(right: 13.0, top: 3),
//                                 child: InkWell(
//                                   onTap: () {
//                                     initiatedPayment('GOOGLEPAY', 'UPI');
//                                   },
//                                   child: Container(
//                                     decoration: BoxDecoration(
//                                       border: Border.all(
//                                         color: Colors.grey,
//                                         width: 0.3,
//                                       ),
//                                       // Background color
//                                       borderRadius: BorderRadius.circular(
//                                           4), // Rounded corners
//                                     ),
//                                     child: Padding(
//                                       padding: const EdgeInsets.only(
//                                           left: 12.0,
//                                           right: 12,
//                                           top: 7,
//                                           bottom: 7),
//                                       child: Center(
//                                         child: Text(
//                                           "ADD ₹${widget.PayableAmount}",
//                                           style: const TextStyle(
//                                               fontSize: 13,
//                                               color: Colors.black),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           )
//                         : const SizedBox(
//                             height: 0,
//                           ),
//                     installedGooglepay == true
//                         ? const Padding(
//                             padding:
//                                 EdgeInsets.only(left: 13.0, right: 13, top: 6),
//                             child: Divider(
//                               thickness: 0.5,
//                               color: Colors.black12,
//                             ),
//                           )
//                         : const SizedBox(
//                             height: 0,
//                           ),
//                     Row(
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.only(top: 18.0, left: 13),
//                           child: Container(
//                             height: 33,
//                             width: 33,
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                 color: Colors.grey,
//                                 width: 0.3,
//                               ),
//                               borderRadius: BorderRadius.circular(4),
//                             ),
//                             child: const SizedBox(
//                                 width: 38,
//                                 height: 28,
//                                 child: Icon(
//                                   Icons.credit_card,
//                                   size: 30,
//                                   color: Colors.black,
//                                 )),
//                           ),
//                         ),
//                         const Padding(
//                           padding: EdgeInsets.only(left: 12.0, top: 12),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "Card",
//                                 style: TextStyle(
//                                     fontSize: 11,
//                                     color: Colors.grey,
//                                     fontWeight: FontWeight.bold),
//                               ),
//                               SizedBox(
//                                 height: 2,
//                               ),
//                               Text(
//                                 "Debit/Credit",
//                                 style: TextStyle(
//                                     fontSize: 13,
//                                     color: ApplicationColours.headingColor,
//                                     fontWeight: FontWeight.bold),
//                               ),
//                             ],
//                           ),
//                         ),
//                         const Spacer(),
//                         Padding(
//                           padding: const EdgeInsets.only(right: 13.0, top: 3),
//                           child: InkWell(
//                             onTap: () {
//                               initiatedPayment('CARD', 'CARD');
//                             },
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 border: Border.all(
//                                   color: Colors.grey,
//                                   width: 0.3,
//                                 ),
//                                 // Background color
//                                 borderRadius:
//                                     BorderRadius.circular(4), // Rounded corners
//                               ),
//                               child: Padding(
//                                 padding: const EdgeInsets.only(
//                                     left: 12.0, right: 12, top: 7, bottom: 7),
//                                 child: Center(
//                                   child: Text(
//                                     "ADD ₹${widget.PayableAmount}",
//                                     style: const TextStyle(
//                                         fontSize: 13, color: Colors.black),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(
//               height: 30,
//             ),
//             const Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(
//                   Icons.wine_bar_outlined,
//                   size: 20,
//                   color: Colors.grey,
//                 ),
//                 SizedBox(
//                   width: 2,
//                 ),
//                 Text(
//                   "11KHILADI",
//                   style: TextStyle(
//                     fontSize: 15,
//                     color: Colors.grey,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(
//               height: 4,
//             ),
//             const Center(
//               child: Text(
//                 "100% Secure Transactions",
//                 style: TextStyle(
//                   fontSize: 12,
//                   color: Colors.grey,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//             const SizedBox(
//               height: 40,
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
