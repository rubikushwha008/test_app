import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phonepe_payment_sdk/phonepe_payment_sdk.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/PaymentMethodNavigatorString/PaymentMethodStringText.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/add_to_cart/AddToCart_cubit.dart';
import 'package:willcartfood/main_home/food_module/get_cart/cart_hold_values.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/logic/get_cart_test/get_cart_test_cubit.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/screens/get_cart_test.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/widgets/saved_widget.dart';
import 'package:willcartfood/main_home/food_module/order_placed/screen/order_placed_screen.dart';
import 'package:willcartfood/main_home/food_module/payment_method/logic/payment_option_config/PaymentOptionsConfig_cubit.dart';
import 'package:willcartfood/main_home/food_module/payment_method/logic/proceed_pay/ProceedtoPay_cubit.dart';
import 'package:willcartfood/main_home/food_module/payment_method/screen/in_app_payment.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/flutter_toast_widget.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';

import '../../../../widgets/no_services_sheet.dart';
import 'dart:convert';
import 'dart:convert' as convert;
import 'package:dio/dio.dart';
import 'package:crypto/crypto.dart';

class PaymentMethodScreen extends StatefulWidget {
  final String deliveryType;
  final String orderTypeType;
  final String timeSlat;
  final String dateSlat;
  final String totalPrice;
  const PaymentMethodScreen(
      {super.key,
      required this.deliveryType,
      required this.orderTypeType,
      required this.timeSlat,
      required this.dateSlat,
      required this.totalPrice});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  bool walletChecked = true;

  String jsonString = "";
  Object? result;
  String packageName = "com.phone_pay.app";
  bool enableLog = true;
  String appSchema = '';
  @override
  void initState() {
    // TODO: implement initState
    setState(() {
      PaymentMethodStringText.deliveryType = widget.deliveryType;
      PaymentMethodStringText.orderTypeType = widget.orderTypeType;
      PaymentMethodStringText.timeSlat = widget.timeSlat;
      PaymentMethodStringText.dateSlat = widget.dateSlat;
      PaymentMethodStringText.totalPrice = widget.totalPrice;
    });
    print("Sellf ${widget.deliveryType}");
    super.initState();
    BlocProvider.of<ProceedPayCubit>(context).setDefaultInitial();
  }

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
            print('Status: ${response}');

            checkPaymentStatus(orderId);
            // payment_success_Api(order_id);
            print(response['message']);
          } else {
            print('Status: fail');
            checkPaymentFail();
            //  payment_success_Api(order_id);

            print(response['message']);
          }
        } else {
          result = "Flow Incomplete";
          checkPaymentFail();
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
      checkPaymentFail();
      // updateUI();
    } else {
      result = {"error": error};
      checkPaymentFail();
      //updateUI();
    }
  }

  checkPaymentStatus(orderId) async {
    BlocProvider.of<ProceedPayCubit>(context)
        .updatePhoneSdkSuccess(refId: orderId, context: context);
    // context.read<WalletDataCubit>().moneyUpdate();
  }

  checkPaymentFail() async {
    BlocProvider.of<ProceedPayCubit>(context).updatePhoneSdkFail();
    // context.read<WalletDataCubit>().moneyUpdate();
  }

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<int> selectedRadio = ValueNotifier<int>(0);
    final TextEditingController paymentMethod = TextEditingController();
    return Scaffold(
      backgroundColor: ApplicationColours.backgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
          child: InkWell(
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
        ),
        title: Text(
          'Payment Method',
          style: TextStyle(
              color: ApplicationColours.headingColor,
              fontSize: 18,
              fontWeight: FontWeight.w500),
        ),
        backgroundColor: ApplicationColours.backgroundColor,
        elevation: 0,
      ),
      body: BlocProvider(create: (context) {
        return PaymentOptionsConfigCubit(widget.deliveryType);
      }, child: BlocBuilder<PaymentOptionsConfigCubit, ApiState>(
        builder: (context, state) {
          if (state is PaymentOptionsConfigLoadedState) {
            //uncomment for wallet
            final roundedAmount = double.parse(state
                    .paymentOptionsConfig.walletAmount
                    .toString()
                    .replaceAll(',', ''))
                .toStringAsFixed(2);
            if (double.parse(roundedAmount) > 0) {
              BlocProvider.of<ProceedPayCubit>(context)
                  .walletUse(status: walletChecked, amount: widget.totalPrice);
            } else {
              walletChecked = false;
            }

            return BlocConsumer<ProceedPayCubit, ProceedPay>(
              listener: (context, payState) {
                //uncomment for wallet
                if (payState is WalletUseLoading) {
                  if (payState.walletUse == true) {
                    final roundedAmount = double.parse(
                            payState.remainingAmount.replaceAll(',', ''))
                        .toStringAsFixed(2);
                    PaymentMethodStringText.totalPrice = roundedAmount;
                    if (double.parse(roundedAmount) == 0) {
                      paymentMethod.text = 'Wallet Money';
                    }
                    print("WALLET CHECK ${paymentMethod.text}");
                  } else {
                    PaymentMethodStringText.totalPrice = widget.totalPrice;
                  }
                }
              },
              builder: (context, payState) {
                print(payState);
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: state.paymentOptionsConfig.data.length,
                  itemBuilder: (context, index) {
                    // if (double.parse(PaymentMethodStringText.totalPrice) !=
                    //     0) {
                    //   print("hereeeeee ${paymentMethod.text}");
                    //   paymentMethod.text =
                    //       state.paymentOptionsConfig.data[0].name;
                    //   selectedRadio.value = 0;
                    //   walletChecked = true;
                    // }

                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Container(
                          decoration: ShapeDecoration(
                            color: ApplicationColours.whiteColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            shadows: const [
                              BoxShadow(
                                color: Color(0x3F000000),
                                blurRadius: 4,
                                offset: Offset(0, 0),
                                spreadRadius: 0,
                              )
                            ],
                          ),
                          child: ListTile(
                            leading: NetworkImageWidget(
                              image:
                                  state.paymentOptionsConfig.data[index].image,
                              width: 26.94,
                              height: 27,
                            ),
                            title: Text(
                              state.paymentOptionsConfig.data[index].value,
                              style: TextStyle(
                                color: ApplicationColours.darkColor,
                                fontSize: state.paymentOptionsConfig.data[index]
                                            .name ==
                                        'Wallet'
                                    ? 12
                                    : 16,
                                fontFamily: ApplicationFont.manropeFontFamily,
                                fontWeight: state.paymentOptionsConfig
                                            .data[index].name ==
                                        'Wallet'
                                    ? FontWeight.w400
                                    : FontWeight.w500,
                              ),
                            ),
                            subtitle: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                state.paymentOptionsConfig.data[index].name ==
                                        'Wallet'
                                    ? Text(
                                        '₹ ${state.paymentOptionsConfig.walletAmount}',
                                        style: TextStyle(
                                          color: ApplicationColours.mainColor,
                                          fontSize: 17,
                                          fontFamily:
                                              ApplicationFont.manropeFontFamily,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )
                                    : const SizedBox.shrink(),
                                state.paymentOptionsConfig.data[index].name !=
                                        'Wallet'
                                    ? Text(
                                        state.paymentOptionsConfig.data[index]
                                            .note,
                                        style: const TextStyle(
                                          color: Color.fromARGB(
                                              255, 155, 155, 155),
                                          fontSize: 13,
                                          fontFamily:
                                              ApplicationFont.manropeFontFamily,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      )
                                    : const SizedBox.shrink()
                              ],
                            ),
                            trailing: ValueListenableBuilder<int>(
                              valueListenable: selectedRadio,
                              builder: (context, selectedValue, _) {
                                return state.paymentOptionsConfig.data[index]
                                            .name ==
                                        'Wallet'
                                    ? Checkbox(
                                        value: walletChecked,
                                        onChanged: (bool? newValue) {
                                          final roundedAmount = double.parse(
                                                  state.paymentOptionsConfig
                                                      .walletAmount
                                                      .replaceAll(',', ''))
                                              .toStringAsFixed(2);
                                          if (double.parse(roundedAmount) > 0) {
                                            setState(() {
                                              walletChecked = newValue!;
                                            });
                                            print(walletChecked);
                                            BlocProvider.of<ProceedPayCubit>(
                                                    context)
                                                .walletUse(
                                                    status: walletChecked,
                                                    amount: widget.totalPrice);
                                          } else {
                                            setState(() {
                                              walletChecked = false;
                                            });
                                          }
                                        },
                                      )
                                    : Radio<int>(
                                        value: index,
                                        groupValue: payState is WalletUseLoading
                                            ? payState.otherOption == false
                                                ? null
                                                : selectedValue
                                            : selectedValue,
                                        onChanged: payState is WalletUseLoading
                                            ? payState.load == false
                                                ? (int? newValue) {
                                                    if (double.parse(
                                                            PaymentMethodStringText
                                                                .totalPrice
                                                                .toString()
                                                                .replaceAll(
                                                                    ',', '')) !=
                                                        0) {
                                                      paymentMethod.text = state
                                                          .paymentOptionsConfig
                                                          .data[index]
                                                          .value;
                                                      selectedRadio.value =
                                                          newValue!;
                                                    }
                                                  }
                                                : null
                                            : (int? newValue) {
                                                if (double.parse(
                                                        PaymentMethodStringText
                                                            .totalPrice
                                                            .toString()
                                                            .replaceAll(
                                                                ',', '')) !=
                                                    0) {
                                                  paymentMethod.text = state
                                                      .paymentOptionsConfig
                                                      .data[index]
                                                      .value;
                                                  selectedRadio.value =
                                                      newValue!;
                                                }
                                              },
                                      );
                              },
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            );
          } else {
            return ListView.builder(
                itemCount: 2,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                        ),
                        child: Container(
                          decoration: ShapeDecoration(
                            color: ApplicationColours.whiteColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            shadows: const [
                              BoxShadow(
                                color: Color(0x3F000000),
                                blurRadius: 4,
                                offset: Offset(0, 0),
                                spreadRadius: 0,
                              )
                            ],
                          ),
                          child: ListTile(
                            leading: buildSimmer1(width: 26.94, height: 27),
                            title: buildSimmer1(width: 26.94, height: 27),
                            subtitle: buildSimmer1(width: 26.94, height: 27),
                            trailing: buildSimmer1(width: 20, height: 20),
                          ),
                        )),
                  );
                });
          }
        },
      )),
      bottomSheet: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          BlocBuilder<GetCartTestCubit, GetCartTestState>(
            builder: (context, state) {
              if (state is GetCartTestLoadedState) {
                return double.parse(state
                            .getCartTestData.data!.appliedDiscountAmount
                            .toString()
                            .replaceAll(',', '')) >
                        0
                    ? SavedDiscountWidget(
                        title: "Payment",
                        appliedDiscountAmount: state
                            .getCartTestData.data?.appliedDiscountAmount
                            .toString()
                            .replaceAll(',', ''),
                      )
                    : const SizedBox.shrink();
              } else {
                return const SizedBox.shrink();
              }
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
            child: Row(
              children: [
                Column(
                  children: [
                    const Text(
                      'Payable Amount',
                      style: TextStyle(fontSize: 13),
                    ),
                    BlocBuilder<ProceedPayCubit, ProceedPay>(
                      builder: (context, paystate) {
                        return Text(
                          '₹ ${PaymentMethodStringText.totalPrice}',
                          style: TextStyle(
                              color: ApplicationColours.headingColor,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        );
                      },
                    ),
                  ],
                ),
                const Spacer(),
                BlocProvider(
                  create: (context) =>
                      PaymentOptionsConfigCubit(widget.deliveryType),
                  child: BlocBuilder<PaymentOptionsConfigCubit, ApiState>(
                    builder: (context, paymentOptionState) {
                      print("deliery type: ${widget.deliveryType}");
                      if (paymentOptionState
                          is PaymentOptionsConfigLoadedState) {
                        return BlocConsumer<ProceedPayCubit, ProceedPay>(
                          builder: (context, state) {
                            if (state is ProceedPayInitial) {
                              return MaterialButton(
                                  onPressed: () {
                                    print('Wallet Checked: required');
                                    var paymentMode = paymentMethod.text ==
                                            'Online Payment'
                                        ? 'Phonepe'
                                        : paymentMethod.text == 'Wallet Money'
                                            ? 'Wallet'
                                            : paymentMethod.text;

                                    String specialDelieryInstructions = '';

                                    if (paymentMode != "") {
                                      for (var k = 0;
                                          k <
                                              CartTempHoldValues
                                                  .deliveryInstructions.length;
                                          k++) {
                                        if (CartTempHoldValues
                                            .deliveryInstructions[k].status) {
                                          if (specialDelieryInstructions !=
                                              '') {
                                            specialDelieryInstructions +=
                                                ', ${CartTempHoldValues.deliveryInstructions[k].instructionType}';
                                          } else {
                                            specialDelieryInstructions +=
                                                CartTempHoldValues
                                                    .deliveryInstructions[k]
                                                    .instructionType;
                                          }
                                        }
                                      }
                                      BlocProvider.of<ProceedPayCubit>(context)
                                          .postRepository(
                                              couponCode: CartTempHoldValues
                                                          .appliedCoupon ==
                                                      "remove"
                                                  ? ""
                                                  : CartTempHoldValues
                                                      .appliedCoupon,
                                              walletChecked:
                                                  walletChecked ==
                                                          true
                                                      ? 'yes'
                                                      : 'no',
                                              isWalletPartPayment:
                                                  walletChecked == true
                                                      ? PaymentMethodStringText
                                                                  .totalPrice ==
                                                              '0.00'
                                                          ? 'no'
                                                          : 'yes'
                                                      : 'no',
                                              paymentMode: walletChecked == true
                                                  ? PaymentMethodStringText
                                                              .totalPrice ==
                                                          '0.00'
                                                      ? 'Wallet'
                                                      : paymentMode
                                                  : paymentMode,
                                              deliveryType: widget.deliveryType,
                                              orderType: widget.orderTypeType,
                                              serviceDate: widget.dateSlat,
                                              serviceTime: widget.timeSlat,
                                              specialInstructions:
                                                  specialDelieryInstructions,
                                              cookingInstructions:
                                                  CartTempHoldValues
                                                      .cookingRequests,
                                              audioInstructions: '',
                                              context: context);
                                    } else {
                                      FlutterToast.show(
                                          context, "Select Payment Method");
                                    }
                                  },
                                  minWidth: 171,
                                  height: 37,
                                  color: ApplicationColours.mainColor,
                                  shape: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(5),
                                      borderSide: BorderSide.none),
                                  child: const Text(
                                    'Proceed to Pay',
                                    style: TextStyle(
                                      color: ApplicationColours.whiteColor,
                                      fontSize: 16,
                                      fontFamily:
                                          ApplicationFont.manropeFontFamily,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ));
                            } else if (state is WalletUseLoading) {
                              if (state.load == false) {
                                return MaterialButton(
                                    onPressed: () {
                                      var paymentMode = paymentMethod.text ==
                                              'Online Payment'
                                          ? 'Phonepe'
                                          : paymentMethod.text == 'Wallet Money'
                                              ? 'Wallet'
                                              : paymentMethod.text;

                                      String specialDelieryInstructions = '';

                                      if (paymentMode != "") {
                                        for (var k = 0;
                                            k <
                                                CartTempHoldValues
                                                    .deliveryInstructions
                                                    .length;
                                            k++) {
                                          if (CartTempHoldValues
                                              .deliveryInstructions[k].status) {
                                            if (specialDelieryInstructions !=
                                                '') {
                                              specialDelieryInstructions +=
                                                  ', ${CartTempHoldValues.deliveryInstructions[k].instructionType}';
                                            } else {
                                              specialDelieryInstructions +=
                                                  CartTempHoldValues
                                                      .deliveryInstructions[k]
                                                      .instructionType;
                                            }
                                          }
                                        }

                                        BlocProvider.of<ProceedPayCubit>(context)
                                            .postRepository(
                                                couponCode: CartTempHoldValues
                                                            .appliedCoupon ==
                                                        "remove"
                                                    ? ""
                                                    : CartTempHoldValues
                                                        .appliedCoupon,
                                                walletChecked:
                                                    walletChecked ==
                                                            true
                                                        ? 'yes'
                                                        : 'no',
                                                isWalletPartPayment:
                                                    walletChecked == true
                                                        ? PaymentMethodStringText
                                                                    .totalPrice ==
                                                                '0.00'
                                                            ? 'no'
                                                            : 'yes'
                                                        : 'no',
                                                paymentMode: walletChecked ==
                                                        true
                                                    ? PaymentMethodStringText
                                                                .totalPrice ==
                                                            '0.00'
                                                        ? 'Wallet'
                                                        : paymentMode
                                                    : paymentMode,
                                                deliveryType:
                                                    widget.deliveryType,
                                                orderType: widget.orderTypeType,
                                                serviceDate: widget.dateSlat,
                                                serviceTime: widget.timeSlat,
                                                specialInstructions:
                                                    specialDelieryInstructions,
                                                cookingInstructions:
                                                    CartTempHoldValues
                                                        .cookingRequests,
                                                audioInstructions: '',
                                                context: context);
                                      }
                                    },
                                    minWidth: 171,
                                    height: 37,
                                    color: ApplicationColours.mainColor,
                                    shape: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(5),
                                        borderSide: BorderSide.none),
                                    child: const Text(
                                      'Proceed to Pay',
                                      style: TextStyle(
                                        color: ApplicationColours.whiteColor,
                                        fontSize: 16,
                                        fontFamily:
                                            ApplicationFont.manropeFontFamily,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ));
                              } else {
                                return MaterialButton(
                                    onPressed: () {},
                                    minWidth: 171,
                                    height: 37,
                                    color: ApplicationColours.mainColor,
                                    shape: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(5),
                                        borderSide: BorderSide.none),
                                    child: const Text(
                                      'Proceed to Pay',
                                      style: TextStyle(
                                        color: ApplicationColours.whiteColor,
                                        fontSize: 16,
                                        fontFamily:
                                            ApplicationFont.manropeFontFamily,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ));
                              }
                            } else {
                              return MaterialButton(
                                  onPressed: () {},
                                  minWidth: 171,
                                  height: 37,
                                  color: ApplicationColours.mainColor,
                                  shape: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(5),
                                      borderSide: BorderSide.none),
                                  child: const SizedBox(
                                      height: 12,
                                      width: 12,
                                      child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2)));
                            }
                          },
                          listener: (context, state) {
                            if (state is ProceedPayError) {
                              print('listener error found');
                              if (state.errorCode == "invalid_expired_items") {
                                Navigator.pop(context);
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const GetCartTestScreeen(
                                              fromScreen: 'payment_mothed',
                                            )));
                              } else if (state.error ==
                                  "Sorry, Our delivery service not available for the selected delivery address") {
                                // FlutterToast.show(context, state.error);
                                showModalBottomSheet(
                                  isDismissible: false,
                                  context: context,
                                  backgroundColor: Colors.transparent,
                                  builder: (BuildContext context) {
                                    return NoServicesSheet(
                                      messageData: state.error,
                                      onPressed: () {
                                        Navigator.pop(context);
                                        Navigator.pop(context);
                                      },
                                    );
                                  },
                                );
                              } else {
                                FlutterToast.show(context, state.error);
                              }
                            }
                            if (state is openRazorPayPaymentGateway) {
                              print("in state");
                              print(state.paymentResponse.paymentGatewayWebUrl);

                              phonepeInit(
                                Platform.isAndroid
                                    ? state.paymentResponse.phonepayInfo!
                                        .enviroment
                                    : state.paymentResponse.phonepayInfo!
                                        .iosEnviroment,
                                'saltkey',
                                state.paymentResponse.phonepayInfo!.merchantId,
                                enableLog,
                                state.paymentResponse.paymentGatewayWebUrl,
                                state.paymentResponse.refId,
                                state.paymentResponse.phonepayInfo!.amount,
                                state.paymentResponse.phonepayInfo!.customersId,
                                context,
                                state.paymentResponse.phonepayInfo!.accessToken,
                              );
                              // Navigator.push(
                              //     context,
                              //     MaterialPageRoute(
                              //         builder: (context) => InAppPaymentScreen(
                              //               paymentUrl: state.paymentResponse
                              //                   .paymentGatewayWebUrl,
                              //               refId: state.paymentResponse.refId,
                              //             )));

                              // print(state.paymentResponse.razorPayInfo!.key);
                              // Razorpay razorpay = Razorpay();
                              // var options = {
                              //   'key': state.paymentResponse.razorPayInfo!.key,
                              //   'amount': state.paymentResponse.razorPayInfo!
                              //       .metaInfo.amount,
                              //   'name': 'Willcart  Services',
                              //   'description': 'Plus Membership Purchase',
                              //   'retry': {'enabled': true, 'max_count': 1},
                              //   'send_sms_hash': true,
                              //   'prefill': {
                              //     'contact': state.paymentResponse.razorPayInfo!
                              //         .metaInfo.prefill.contact,
                              //     'email': state.paymentResponse.razorPayInfo!
                              //         .metaInfo.prefill.email
                              //   },
                              //   'external': {
                              //     'wallets': ['paytm']
                              //   }
                              // };
                              // razorpay.on(Razorpay.EVENT_PAYMENT_ERROR,
                              //     (PaymentFailureResponse response) {
                              //   Navigator.of(context);
                              //   BlocProvider.of<ProceedPayCubit>(context)
                              //       .setDefaultInitial();
                              //   Map<String, dynamic> responseData =
                              //       json.decode(response.message.toString());
                              //   FlutterToast.show(context,
                              //       responseData['error']['description']);
                              // });
                              // razorpay.on(
                              //   Razorpay.EVENT_PAYMENT_SUCCESS,
                              //   (PaymentSuccessResponse response) {
                              //     print('Payment DONE....');
                              //     BlocProvider.of<ProceedPayCubit>(context)
                              //         .UpdateRazorPaySuccess(
                              //             refId: state.paymentResponse.refId,
                              //             paymentId:
                              //                 response.paymentId.toString(),
                              //             context: context);
                              //   },
                              // );
                              // razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET,
                              //     handleExternalWalletSelected);
                              // razorpay.open(options);
                            }
                            if (state is phonepeSuccessState) {
                              context.read<AddToCartCubit>().getCartData();
                              //     .getCartData();
                              Map ProceedPayModelData = {
                                "discount_total": state
                                    .onlinepaymentsuccess.discountTotal
                                    .toString(),
                                "reward_points": state
                                    .onlinepaymentsuccess.rewardPoints
                                    .toString(),
                                "ref_id": state.refId.toString()
                              };
                              Navigator.pop(context);
                              // Navigator.pop(context);
                              // Navigator.pop(context);
                              print(
                                  "online payment success : $ProceedPayModelData");
                              Future.delayed(Duration.zero, () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => OrderPlacedScreen(
                                        paymentPayModel: ProceedPayModelData),
                                  ),
                                );
                              });
                            }
                            if (state is onlinePaymentFailureState) {
                              FlutterToast.show(
                                  context, state.onlinepaymentfailure.message);
                              print(
                                  "online payment failure : ${state.onlinepaymentfailure.message}");
                              // Navigator.pop(context);
                              Navigator.pop(context);
                            }
                            if (state is ProceedPayDataFound) {
                              context.read<AddToCartCubit>().getCartData();
                              print(
                                  "cod payment data found : ${state.ProceedPayModelData}");
                              print(jsonEncode(state.ProceedPayModelData));
                              Map ProceedPayModelData = {
                                "discount_total":
                                    state.ProceedPayModelData.discountTotal,
                                "reward_points":
                                    state.ProceedPayModelData.rewardPoints,
                                "ref_id": state.ProceedPayModelData.refId
                              };
                              // Navigator.pop(context);
                              // Navigator.pop(context);
                              // Navigator.pop(context);
                              print("cod payment data : $ProceedPayModelData");
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => OrderPlacedScreen(
                                      paymentPayModel: ProceedPayModelData),
                                ),
                              );
                            }
                            if (state is WalletPaymentSuccessState) {
                              print('Wallet payment success state');
                              context.read<AddToCartCubit>().getCartData();
                              print(jsonEncode(state.walletPaymentSuccessData));
                              Map ProceedPayModelData = {
                                "discount_total": state
                                    .walletPaymentSuccessData.discountTotal,
                                "reward_points":
                                    state.walletPaymentSuccessData.rewardPoints,
                                "ref_id": state.walletPaymentSuccessData.refId
                              };
                              print(jsonEncode(ProceedPayModelData));
                              // Navigator.pop(context);
                              // Navigator.pop(context);
                              Navigator.pop(context);
                              print(
                                  "wallet payment data : $ProceedPayModelData");
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => OrderPlacedScreen(
                                      paymentPayModel: ProceedPayModelData),
                                ),
                              );
                            }
                          },
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                )
              ],
            ),
          ),
        ],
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
    print("&&&&&&&&&&&&&failed");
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
