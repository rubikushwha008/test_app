// import 'dart:convert';

// import 'package:crypto/crypto.dart';
// import 'package:flutter/material.dart';
// import 'package:phonepe_payment_sdk/phonepe_payment_sdk.dart';

// class PhonePeSdkScreen extends StatefulWidget {
//   const PhonePeSdkScreen({super.key});

//   @override
//   State<PhonePeSdkScreen> createState() => _PhonePeSdkScreenState();
// }

// class _PhonePeSdkScreenState extends State<PhonePeSdkScreen> {
//   String environmentValue = "SANDBOX";
//   String appId = "";
//   String merchantId = "PGTESTPAYUAT";
//   bool enableLogging = true;

//   String saltKey = "099eb0cd-02cf-4e2a-8aca-3e6c6aff0399";

//   String saltIndex = "1";

//   Object? result;

//   String body = "";
//   //String callback = "http://webhook.site/77e26269-ec6c-4ca4-b0c5-689e32ff085c";
//   String callback = 'https://trihayahealthcare.com/phonephe/webhook';
//   String checksum = "";
//   String packageName = "com.phone_pay.app";

//   String apiEndPoint = "/pg/v1/pay";

//   @override
//   void initState() {
//     initPayment();
//    body = getCheckSum().toString();
//     super.initState();
//   }

//   void initPayment() {
//     PhonePePaymentSdk.init(environmentValue, appId, merchantId, enableLogging)
//         .then((val) => {
//               setState(() {
//                 result = 'PhonePe SDK Initialized - $val';
//               })
//             })
//         .catchError((error) {
//       handleError(error);
//       return <dynamic>{};
//     });
//   }

//   void startTransaction() {
//     PhonePePaymentSdk.startTransaction(body, callback, checksum, packageName)
//         .then((response) => {
//               setState(() {
//                 if (response != null) {
//                   String status = response['status'].toString();
//                   String error = response['error'].toString();
//                   if (status == 'SUCCESS') {
//                     result = "Flow Completed - Status: Success!";
//                   } else {
//                     result =
//                         "Flow Completed - Status: $status and Error: $error";
//                   }
//                 } else {
//                   result = "Flow Incomplete";
//                 }
//               })
//             })
//         .catchError((error) {
//       // handleError(error)
//       return <dynamic>{};
//     });
//   }

//   void handleError(error) {
//     result = error;
//   }

//   getCheckSum() {
//     final rqsData = {
//       "merchantId": merchantId,
//       "merchantTransactionId": "t_52554",
//       "merchantUserId": "MUID123",
//       "amount": 10000,
//       "callbackUrl": callback,
//       "mobileNumber": "9999999999",
//       "paymentInstrument": {"type": "PAY_PAGE"}
//     };

//     String base64body = base64.encode(utf8.encode(json.encode(rqsData)));

//     checksum = "${sha256.convert(utf8.encode(base64body+apiEndPoint+saltKey))}###$saltIndex";

//     return base64body;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(
//           title: const Text('PhonePe Gatway Test'),
//         ),
//         body: Column(
//           children: [ 
//             ElevatedButton(onPressed: (){
//               startTransaction();
//             }, child: Text('TAP')),
//             Text('Hello PhonePe $result')
//           ],
//         ));
//   }
// }
