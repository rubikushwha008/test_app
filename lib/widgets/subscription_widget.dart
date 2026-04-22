import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phonepe_payment_sdk/phonepe_payment_sdk.dart';
import 'package:willcartfood/main_home/food_module/food_home/logic/cubit/subscription_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_home/screens/membership_list_screen.dart';
import 'package:willcartfood/main_home/food_module/get_cart/cart_hold_values.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';

import '../main_home/food_module/food_categories/logic/cart_count/bloc/cart_count_bloc.dart';
import '../main_home/food_module/get_cart/get_cart_test/logic/get_cart_test/get_cart_test_cubit.dart';
import '../utility/constant/application_colours.dart';
import 'theme_toaste.dart';

class MembershipBottomSheet extends StatefulWidget {
  final String fromSelected;
  const MembershipBottomSheet({super.key, required this.fromSelected});

  @override
  State<MembershipBottomSheet> createState() => _MembershipBottomSheetState();
}

class _MembershipBottomSheetState extends State<MembershipBottomSheet> {
  String jsonString = "";
  Object? result;
  String packageName = "com.phone_pay.app";
  bool enableLog = true;
  String appSchema = '';

  phonepeInit(environmentValue, appId, merchantId, enableLog, callBackUrl,
      orderId, amount, customerId, context, token) {
    print('environmentValue $merchantId');
    PhonePePaymentSdk.init(environmentValue, appId, merchantId, enableLog)
        .then((val) {
      print('val:$val');
      result = 'PhonePe SDK Initialized - $val';
      startTransaction(callBackUrl, packageName, orderId, amount,
          environmentValue, appId, merchantId, customerId, context, token);
      // updateUI();
    }).catchError((error) {
      print('interror$error');
      handleError(error);
    });
  }

  String generateSha256Hash(String input) {
    var bytes = utf8.encode(input);
    var digest = sha256.convert(bytes);
    return digest.toString();
  }

  startTransaction(callbackUrl, packageName, orderId, amount, environmentValue,
      appId, merchantId, customerId, context, token) async {
    final data = {
      "orderId": orderId,
      "merchantId": merchantId,
      "token": token,
      "paymentMode": {"type": "PAY_PAGE"}
    };
    jsonString = jsonEncode(data);
    var saltkey = appId;
    const apiEndPoint = "/pg/v2/pay";
    const saltIndex = "1";
    String base64Data = base64Encode(utf8.encode(jsonString));
    String dataToHash = base64Data + apiEndPoint + saltkey;
    String sHA256 = generateSha256Hash(dataToHash);

    debugPrint(base64Data);
    debugPrint("SHA256>>>>>>>>$sHA256");
    debugPrint("$sHA256###$saltIndex");
    String body = base64Data;
    String checksum = "$sHA256###$saltIndex";

    debugPrint("body>>>>>$body");
    debugPrint("checksum>>>>>$checksum");

    try {
      PhonePePaymentSdk.startTransaction(jsonString, appSchema)
          .then((response) {
        print('response:$response');
        if (response != null) {
          if (response['status'] == 'SUCCESS') {
            print('Status: Success');

            checkPaymentStatus(orderId);
            // payment_success_Api(order_id);
            print(response['message']);
          } else {
            print('Status: fail');
            //  payment_success_Api(order_id);

            print(response['message']);
          }
        } else {
          result = "Flow Incomplete";
          //  updateUI();
        }
      }).catchError((error) {
        print('error:${error}');
        handleError(error);
      });
    } catch (error) {
      print('erxcror:${error}');
      handleError(error);
    }
  }

  void handleError(error) {
    if (error is Exception) {
      result = error.toString();
      // updateUI();
    } else {
      result = {"error": error};
      //updateUI();
    }
  }

  checkPaymentStatus(orderId) async {
    context.read<SubscriptionCubit>().moneyUpdate(orderId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SubscriptionCubit, SubscriptionState>(
      listener: (context, subscriptionState) {
        if (subscriptionState.subInitiateSuccess == true) {
          phonepeInit(
            subscriptionState.subscriptionPhonepeData!.enviroment,
            'saltkey',
            subscriptionState.subscriptionPhonepeData!.merchantId,
            enableLog,
            subscriptionState.subscriptionPhonepeData!.callBackUrl,
            subscriptionState.subscriptionPhonepeData!.refId,
            subscriptionState.subscriptionPhonepeData!.amount,
            subscriptionState.subscriptionPhonepeData!.customersId,
            context,
            subscriptionState.subscriptionPhonepeData!.token,
          );
        }
      },
      builder: (context, subscriptionState) {
        return SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.65,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Stack(
                    children: [
                      // Background Gradient + White split
                      Column(
                        children: [
                          // Top red gradient
                          SizedBox(
                            height: 120, // Choose suitable height
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 20),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20),
                                ),
                                gradient: LinearGradient(
                                  colors: [
                                    ApplicationColours.mainColor,
                                    ApplicationColours.mainColor
                                        .withOpacity(0.4),
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                              ),
                            ),
                          ),

                          // Bottom white
                          SizedBox(
                            height: 200, // Choose appropriate height
                            child: Container(color: Colors.white),
                          ),
                        ],
                      ),

                      // Main content over the background
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Back button and header
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: const SizedBox(
                                      width: 50,
                                      child: Icon(Icons.arrow_back,
                                          color: Colors.white)),
                                ),
                                const Spacer(),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/food_restaurant/willcart logo.png",
                                      width: 80,
                                      fit: BoxFit.contain,
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    const CommonProximaNovaTextWidget(
                                      text: 'MEMBERSHIP',
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 23,
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                const SizedBox(width: 50),
                              ],
                            ),
                            const SizedBox(height: 10),

                            // White membership card
                            if (subscriptionState.subscriptionListModel != null)
                              Container(
                                padding: const EdgeInsets.only(
                                    left: 16, right: 16, top: 16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: const [
                                    BoxShadow(
                                        color: Colors.black12, blurRadius: 6)
                                  ],
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CommonProximaNovaTextWidget(
                                      text: subscriptionState
                                          .subscriptionListModel!
                                          .data
                                          .first
                                          .title,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                    SizedBox(height: 8),
                                    CommonProximaNovaTextWidget(
                                      text:
                                          '₹${subscriptionState.subscriptionListModel!.data.first.price}',
                                      fontSize: 28,
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    CommonProximaNovaTextWidget(
                                      text:
                                          'Free Deliveries: ${subscriptionState.subscriptionListModel!.data.first.freeDeliveries}',
                                      fontSize: 14,
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    SizedBox(height: 2),
                                    CommonProximaNovaTextWidget(
                                      text:
                                          'Validity: ${subscriptionState.subscriptionListModel!.data.first.validityInMonths}',
                                      fontSize: 14,
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    SizedBox(height: 4),
                                    CommonProximaNovaTextWidget(
                                      text: subscriptionState
                                          .subscriptionListModel!
                                          .data
                                          .first
                                          .description,
                                      color: Colors.black54,
                                    ),
                                  ],
                                ),
                              ),

                            SizedBox(height: 16),

                            // Special Coupons section
                            if (subscriptionState.subscriptionListModel != null)
                              Container(
                                padding: const EdgeInsets.only(
                                    left: 16, right: 16, top: 16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                        color: Colors.black12, blurRadius: 6)
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      'assets/food_restaurant/offer.png',
                                      width: 40,
                                    ),
                                    SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CommonProximaNovaTextWidget(
                                            text: subscriptionState
                                                .subscriptionListModel!
                                                .data
                                                .first
                                                .specialTitle,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.red,
                                          ),
                                          SizedBox(height: 4),
                                          CommonProximaNovaTextWidget(
                                            text: subscriptionState
                                                .subscriptionListModel!
                                                .data
                                                .first
                                                .specialDescription,
                                            color: Colors.black54,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            const SizedBox(height: 5),
                            GestureDetector(
                              onTap: () {
                                // Navigator.pop(context);
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            MembershipListScreen(
                                                fromSelected:
                                                    widget.fromSelected)));
                              },
                              child: const Align(
                                  alignment: Alignment.centerRight,
                                  child: CommonProximaNovaTextWidget(
                                    text: "See All",
                                    color: Colors.red,
                                    fontWeight: FontWeight.w700,
                                  )),
                            ),
                            const SizedBox(height: 10),

                            // Join Membership button
                            SizedBox(
                              height: 55,
                              width: 250,
                              child: ElevatedButton(
                                  onPressed: () {
                                    if (widget.fromSelected == 'home') {
                                      if (subscriptionState.subInitiateLoad ==
                                          false) {
                                        if (CartTempHoldValues
                                                .membershipPlanId ==
                                            '0') {
                                          context
                                              .read<SubscriptionCubit>()
                                              .subscriptionInitiate(
                                                  subscriptionState
                                                      .subscriptionListModel!
                                                      .data
                                                      .first
                                                      .price,
                                                  subscriptionState
                                                      .subscriptionListModel!
                                                      .data
                                                      .first
                                                      .id);
                                        } else {
                                          Navigator.pop(context);
                                          ThemeToast.errorToast(
                                              "You have already added the subscription in cart page");
                                        }
                                      }
                                    } else {
                                      Navigator.pop(context);
                                      setState(() {
                                        CartTempHoldValues.membershipPlanId =
                                            subscriptionState
                                                .subscriptionListModel!
                                                .data
                                                .first
                                                .id;
                                      });
                                      context
                                          .read<GetCartTestCubit>()
                                          .fetchCartTestData(
                                              smile: CartTempHoldValues
                                                  .appliedSmileAmount,
                                              cookingRequests:
                                                  CartTempHoldValues
                                                      .cookingRequests,
                                              customerAddressId:
                                                  CartTempHoldValues
                                                      .appliedCustomerAddressId,
                                              addressChanged: false,
                                              donation: CartTempHoldValues
                                                  .appliedDonationAmount);
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        ApplicationColours.mainColor,
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 40, vertical: 14),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: subscriptionState.subInitiateLoad ==
                                          false
                                      ? const Text(
                                          'Join Membership',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )
                                      : const SizedBox(
                                          height: 24, // Your desired height
                                          width: 24, // Your desired width
                                          child: CircularProgressIndicator(
                                            strokeWidth:
                                                3, // Optional: adjust thickness
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                    Colors.white),
                                          ),
                                        )),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
