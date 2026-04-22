import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phonepe_payment_sdk/phonepe_payment_sdk.dart';
import 'package:willcartfood/main_home/food_module/food_home/logic/cubit/subscription_cubit.dart';

import '../../../../utility/constant/application_colours.dart';
import '../../../../widgets/common_text_widget.dart';
import '../../../../widgets/theme_elevated_button.dart';
import '../../../../widgets/theme_toaste.dart';
import '../../get_cart/cart_hold_values.dart';
import '../../get_cart/get_cart_test/logic/get_cart_test/get_cart_test_cubit.dart';

class MembershipListScreen extends StatefulWidget {
  final String fromSelected;
  const MembershipListScreen({super.key, required this.fromSelected});

  @override
  State<MembershipListScreen> createState() => _MembershipListScreenState();
}

class _MembershipListScreenState extends State<MembershipListScreen> {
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
              'Membership List',
              style: TextStyle(
                color: ApplicationColours.headingColor,
                fontSize: 16,
                fontFamily: ApplicationFont.manropeFontFamily,
                fontWeight: FontWeight.w700,
              ),
            )),
        body: BlocConsumer<SubscriptionCubit, SubscriptionState>(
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
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.builder(
                  scrollDirection: Axis.vertical,
                  // physics:
                  //     const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: subscriptionState.subscriptionListModel!.data
                      .length, // Replace with your actual data
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 15.0),
                      child: Column(
                        children: [
                          Container(
                            padding:
                                EdgeInsets.only(left: 16, right: 16, top: 16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(color: Colors.black12, blurRadius: 6)
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CommonProximaNovaTextWidget(
                                  text: subscriptionState
                                      .subscriptionListModel!.data[index].title,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                                SizedBox(height: 8),
                                CommonProximaNovaTextWidget(
                                  text:
                                      '₹${subscriptionState.subscriptionListModel!.data[index].price}',
                                  fontSize: 28,
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold,
                                ),
                                CommonProximaNovaTextWidget(
                                  text:
                                      'Free Deliveries: ${subscriptionState.subscriptionListModel!.data[index].freeDeliveries}',
                                  fontSize: 14,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                                SizedBox(height: 2),
                                CommonProximaNovaTextWidget(
                                  text:
                                      'Validity: ${subscriptionState.subscriptionListModel!.data[index].validityInMonths}',
                                  fontSize: 14,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                                SizedBox(height: 4),
                                CommonProximaNovaTextWidget(
                                  text: subscriptionState.subscriptionListModel!
                                      .data[index].description,
                                  color: Colors.black54,
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 16),

                          // Special Coupons section
                          Container(
                            padding:
                                EdgeInsets.only(left: 16, right: 16, top: 16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(color: Colors.black12, blurRadius: 6)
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
                                            .data[index]
                                            .specialTitle,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.red,
                                      ),
                                      SizedBox(height: 4),
                                      CommonProximaNovaTextWidget(
                                        text: subscriptionState
                                            .subscriptionListModel!
                                            .data[index]
                                            .specialDescription,
                                        color: Colors.black54,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: ThemeElevatedButton(
                              key: const Key("Select Plan"),
                              buttonName: "Select Plan",
                              backgroundColor: ApplicationColours.mainColor,
                              textFontSize: 16,
                              width: 150,
                              showLoadingSpinner:
                                  subscriptionState.selectedSubscriptionId ==
                                      subscriptionState.subscriptionListModel!
                                          .data[index].id,
                              onPressed: () {
                                if (widget.fromSelected == 'home') {
                                  if (subscriptionState.subInitiateLoad ==
                                      false) {
                                    if (CartTempHoldValues.membershipPlanId ==
                                        '0') {
                                      context
                                          .read<SubscriptionCubit>()
                                          .subscriptionInitiate(
                                              subscriptionState
                                                  .subscriptionListModel!
                                                  .data[index]
                                                  .price,
                                              subscriptionState
                                                  .subscriptionListModel!
                                                  .data[index]
                                                  .id);
                                    } else {
                                      Navigator.pop(context);
                                      ThemeToast.errorToast(
                                          "You have already added the subscription in cart page");
                                    }
                                  }
                                } else {
                                  Navigator.pop(context);
                                  Navigator.pop(context);
                                  setState(() {
                                    CartTempHoldValues.membershipPlanId =
                                        subscriptionState.subscriptionListModel!
                                            .data[index].id;
                                  });
                                  context
                                      .read<GetCartTestCubit>()
                                      .fetchCartTestData(
                                          smile: CartTempHoldValues
                                              .appliedSmileAmount,
                                          cookingRequests: CartTempHoldValues
                                              .cookingRequests,
                                          customerAddressId: CartTempHoldValues
                                              .appliedCustomerAddressId,
                                          addressChanged: false,
                                          donation: CartTempHoldValues
                                              .appliedDonationAmount);
                                }
                              },
                            ),
                          )
                        ],
                      ),
                    );
                  }),
            );
          },
        ));
  }
}
