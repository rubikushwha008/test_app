import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phonepe_payment_sdk/phonepe_payment_sdk.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/my_wallet/logic/wallet_data/cubit/wallet_data_cubit.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/text_field_validator.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';
import 'package:willcartfood/widgets/theme_text_field.dart';
import 'dart:convert';
import 'dart:convert' as convert;
import 'package:dio/dio.dart';
import 'package:crypto/crypto.dart';
import '../../../../widgets/theme_toaste.dart';
import '../../../accounts/logic/cubit/featch_profile_data_cubit.dart';

class WalletDataScreen extends StatefulWidget {
  const WalletDataScreen({super.key});

  static const routeName = 'wallet-Data';

  @override
  State<WalletDataScreen> createState() => _WalletDataScreenState();
}

class _WalletDataScreenState extends State<WalletDataScreen> {
  //late WalletDataCubit walletDataCubit;
  TextEditingController addMoneyController = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  final authPref = AuthenticationTokenSharedPref();
  String jsonString = "";
  Object? result;
  String packageName = "com.phone_pay.app";
  bool enableLog = true;
  String appSchema = '';

  @override
  void initState() {
    // walletDataCubit = WalletDataCubit(context.read<MyWalletRepository>());
    context.read<WalletDataCubit>().setAddMoney(false);
    addMoneyController.text = '';
    context.read<WalletDataCubit>().fetchWalletData();
    super.initState();
  }

  @override
  void dispose() {
    addMoneyController.dispose();
    super.dispose();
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
            print('Status: Success');

            checkPaymentStatus();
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

  checkPaymentStatus() async {
    context.read<WalletDataCubit>().moneyUpdate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ApplicationColours.whiteColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: Padding(
          padding: const EdgeInsets.all(5.0),
          child: InkWell(
            onTap: () => Navigator.pop(context),
            child: Container(
              decoration: BoxDecoration(
                  color: const Color(0xffECECEC),
                  borderRadius: BorderRadius.circular(6)),
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              height: 30,
              width: 30,
              child: const Icon(
                Icons.chevron_left,
                color: ApplicationColours.blackColor,
              ),
            ),
          ),
        ),
        titleSpacing: 20,
        backgroundColor: ApplicationColours.whiteColor,
        elevation: 0,
        title: const CommonProximaNovaTextWidget(
          text: 'My Wallet',
          color: ApplicationColours.blackColor,
          fontWeight: FontWeight.w700,
          fontSize: 16,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9)),
                  shadows: const [
                    BoxShadow(
                      color: Color(0x26000000),
                      blurRadius: 4,
                      offset: Offset(0, 0),
                      spreadRadius: 0,
                    )
                  ],
                ),
                child: BlocConsumer<WalletDataCubit, WalletDataState>(
                  listener: (context, walletDataState) {
                    if (walletDataState.razorSuccess == true) {
                      phonepeInit(
                        Platform.isAndroid
                            ? walletDataState
                                .walletRechargeRazorpayResponse!.enviroment
                            : walletDataState
                                .walletRechargeRazorpayResponse!.iosEnviroment,
                        'saltkey',
                        walletDataState
                            .walletRechargeRazorpayResponse!.merchantId,
                        enableLog,
                        walletDataState
                            .walletRechargeRazorpayResponse!.callbackUrl,
                        walletDataState.walletRechargeRazorpayResponse!.refId,
                        walletDataState.walletRechargeRazorpayResponse!.amount,
                        walletDataState
                            .walletRechargeRazorpayResponse!.customerId,
                        context,
                        walletDataState.walletRechargeRazorpayResponse!.token,
                      );
                      // Razorpay razorpay = Razorpay();
                      // var options = {
                      //   'key': walletDataState.walletRechargeRazorpayResponse!
                      //       .paymentGatewayAccessKey,
                      //   'amount': int.parse(walletDataState
                      //           .walletRechargeRazorpayResponse!.amount) *
                      //       100,
                      //   'name': 'WillCart Wallet',
                      //   'description': 'WillCart Wallet',
                      //   'retry': {'enabled': true, 'max_count': 1},
                      //   'send_sms_hash': true,
                      //   'prefill': {
                      //     'contact': walletDataState
                      //         .walletRechargeRazorpayResponse!.customerMobile,
                      //     'email': walletDataState
                      //         .walletRechargeRazorpayResponse!.customerEmail
                      //   },
                      //   // 'external': {
                      //   //   'wallets': ['paytm']
                      //   // }
                      // };
                      // razorpay.on(Razorpay.EVENT_PAYMENT_ERROR,
                      //     handlePaymentErrorResponse);
                      // razorpay.on(
                      //   Razorpay.EVENT_PAYMENT_SUCCESS,
                      //   (PaymentSuccessResponse response) {
                      //     handlePaymentSuccessResponse(response);
                      //   },
                      // );
                      // razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET,
                      //     handleExternalWalletSelected);
                      // razorpay.open(options);
                    }
                  },
                  builder: (context, walletDataState) {
                    final walletamount =
                        walletDataState.walletDataResponseModel.walletAmount;
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const CommonProximaNovaTextWidget(
                            text: 'Balance',
                            color: ApplicationColours.blackColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              walletDataState.dataLoading
                                  ? const ThemeSpinner(
                                      color: ApplicationColours.blackColor,
                                      size: 15,
                                    )
                                  : CommonProximaNovaTextWidget(
                                      text: '₹ $walletamount',
                                      color: ApplicationColours.walletGreen,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                              walletDataState.isAddMoneyVisible
                                  ? IconButton(
                                      onPressed: () {
                                        addMoneyController.clear();
                                        context
                                            .read<WalletDataCubit>()
                                            .setAddMoney(false);
                                      },
                                      icon: Icon(
                                        Icons.cancel,
                                        color:
                                            ApplicationColours.themeorangeColor,
                                        size: 30,
                                      ))
                                  : IconButton(
                                      onPressed: () {
                                        context
                                            .read<WalletDataCubit>()
                                            .setAddMoney(true);
                                      },
                                      icon: Icon(
                                        Icons.add_circle,
                                        color: ApplicationColours.walletGreen,
                                        size: 30,
                                      )),
                            ],
                          ),
                          Visibility(
                            visible: walletDataState.isAddMoneyVisible,
                            child: Form(
                              key: formkey,
                              child: ListView(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                children: [
                                  SizedBox(
                                    height: 80,
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 8,
                                          child: ThemeTextFormField(
                                            hint: 'Enter Amount',
                                            controller: addMoneyController,
                                            borderRadius: 15,
                                            inputFormatters: <TextInputFormatter>[
                                              FilteringTextInputFormatter.allow(
                                                  RegExp(r'^[1-9][0-9]*')),
                                              FilteringTextInputFormatter.deny(
                                                  RegExp('^0+.')),
                                              LengthLimitingTextInputFormatter(
                                                  8),
                                              FilteringTextInputFormatter
                                                  .digitsOnly,
                                            ],
                                            keyboardType: TextInputType.number,
                                            textInputAction:
                                                TextInputAction.next,
                                            autofillHints: null,
                                            deActiveBorderStyle:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                  width: 1,
                                                  color: Colors.grey.shade600),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            activeBorderStyle:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                  width: 1,
                                                  color: Colors.grey.shade600),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            style: const TextStyle(
                                                fontSize: 14,
                                                fontFamily: 'ProximaNova',
                                                color: ApplicationColours
                                                    .blackColor),
                                            hintStyle: const TextStyle(
                                                fontSize: 14,
                                                fontFamily: 'ProximaNova'),
                                            validator: (text) =>
                                                TextFieldValidator
                                                    .standardValidator(text),
                                          ),
                                        ),
                                        BlocListener<WalletDataCubit,
                                            WalletDataState>(
                                          listener: (context, walletState) {
                                            // TODO: implement listener
                                            if (walletState.paymentSucess ==
                                                true) {
                                              addMoneyController.text = '';
                                              context
                                                  .read<
                                                      FeatchProfileDataCubit>()
                                                  .featchProfileDataNew();
                                            }
                                          },
                                          child: Expanded(
                                            flex: 4,
                                            child: InkWell(
                                              onTap: walletDataState
                                                      .walletAddLoading
                                                  ? () {}
                                                  : () async {
                                                      // final accesstoken =
                                                      //     await authPref
                                                      //         .getAccessToken();
                                                      if (addMoneyController
                                                              .text
                                                              .trim() !=
                                                          '') {
                                                        context
                                                            .read<
                                                                WalletDataCubit>()
                                                            .addWalletStatus(
                                                                addMoneyController
                                                                    .text);
                                                      } else {
                                                        ThemeToast.errorToast(
                                                            "Please enter amount");
                                                      }

                                                      // ignore: use_build_context_synchronously
                                                      // Navigator.pushReplacement(
                                                      //   context,
                                                      //   MaterialPageRoute(
                                                      //       builder: (context) =>
                                                      //           AddMoneyPaymentScreen(
                                                      //             amount:
                                                      //                 addMoneyController
                                                      //                     .text,
                                                      //             accesstoken:
                                                      //                 accesstoken,
                                                      //           )),
                                                      // );
                                                    },
                                              child: Card(
                                                color: ApplicationColours
                                                    .walletGreen,
                                                shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10)),
                                                child: Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      vertical: 15,
                                                      horizontal: 3),
                                                  child:
                                                      CommonProximaNovaTextWidget(
                                                    text: walletDataState
                                                            .walletAddLoading
                                                        ? 'Please wait'
                                                        : 'Proceed to Add',
                                                    color: ApplicationColours
                                                        .whiteColor,
                                                    fontSize: 13,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                )),
            const SizedBox(
              height: 10,
            ),
            const CommonProximaNovaTextWidget(
              text: 'Transactions',
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: ApplicationColours.blackColor,
            ),
            const SizedBox(
              height: 10,
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              color: ApplicationColours.walletTranstionsCard,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 4,
                    child: CommonProximaNovaTextWidget(
                        textAlign: TextAlign.center,
                        text: 'Remarks',
                        color: ApplicationColours.blackColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w600),
                  ),
                  Expanded(
                    flex: 5,
                    child: CommonProximaNovaTextWidget(
                        textAlign: TextAlign.center,
                        text: 'Transaction Data',
                        color: ApplicationColours.blackColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w600),
                  ),
                  Expanded(
                    flex: 2,
                    child: CommonProximaNovaTextWidget(
                        text: 'Amount',
                        color: ApplicationColours.blackColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            BlocBuilder<WalletDataCubit, WalletDataState>(
              builder: (context, state) {
                if (state.dataLoading) {
                  return const ThemeSpinner();
                } else if (state.error != null) {
                  return CommonProximaNovaTextWidget(text: state.error!);
                } else {
                  final walletData = state.walletDataResponseModel.data;
                  return walletData.isEmpty
                      ? Center(
                          child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            50.ph,
                            Center(
                              child: Image.asset(
                                'assets/images/no_wallet.png',
                                width: 190,
                                height: 240,
                              ),
                            ),
                            10.ph,
                            const CommonProximaNovaTextWidget(
                              text: 'No Transactions Yet',
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            )
                          ],
                        ))
                      : ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: walletData.length,
                          itemBuilder: (context, index) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 2),
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: Colors.grey
                                        .withOpacity(0.5), // Underline color
                                    width: 1.0, // Underline thickness
                                  ),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Expanded(
                                      flex: 4,
                                      child: CommonProximaNovaTextWidget(
                                        textAlign: TextAlign.center,
                                        text:
                                            '#${walletData[index].id}\n${walletData[index].comment}',
                                        maxLines: 4,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      )),
                                  Expanded(
                                      flex: 5,
                                      child: CommonProximaNovaTextWidget(
                                        textAlign: TextAlign.center,
                                        text: walletData[index].createdAt,
                                        maxLines: 3,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      )),
                                  Expanded(
                                      flex: 2,
                                      child: walletData[index].type == "Credit"
                                          ? CommonProximaNovaTextWidget(
                                              textAlign: TextAlign.center,
                                              text:
                                                  '+${walletData[index].amount}',
                                              maxLines: 3,
                                              fontSize: 12,
                                              color: ApplicationColours
                                                  .walletGreen,
                                              fontWeight: FontWeight.w500,
                                            )
                                          : CommonProximaNovaTextWidget(
                                              textAlign: TextAlign.center,
                                              text:
                                                  '-${walletData[index].amount}',
                                              maxLines: 3,
                                              fontSize: 12,
                                              color: ApplicationColours
                                                  .walletTranstionsred,
                                              fontWeight: FontWeight.w500,
                                            )),
                                ],
                              ),
                            );
                          });
                }
              },
            )
          ],
        ),
      ),
      /* body: BlocBuilder<WalletDataCubit, WalletDataState>(
        builder: (context, walletDataState) {
          if (walletDataState.dataLoading) {
            return const ThemeSpinner();
          } else if (walletDataState.error != null) {
            return CommonProximaNovaTextWidget(text: walletDataState.error!);
          } else {
            final walletData = walletDataState.walletDataResponseModel.data;
            final walletamount =
                walletDataState.walletDataResponseModel.walletAmount;
            print(walletData.length);
            return Column(
              children: [
                Container(
                 padding: const EdgeInsets.symmetric(horizontal: 15),
                 decoration: const BoxDecoration(
                  color: ApplicationColours.blackColor,
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(15),bottomRight: Radius.circular(15))
                 ),
                  child: 
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CommonProximaNovaTextWidget(text: 'Balance',color: ApplicationColours.whiteColor,fontSize: 14,fontWeight: FontWeight.w500,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CommonProximaNovaTextWidget(text: '₹ $walletamount',
                          color: ApplicationColours.whiteColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,),
                        walletDataState.isAddMoneyVisible?IconButton(onPressed: (){
                            walletDataCubit.setAddMoney(false);
                          }, icon: const Icon(Icons.cancel,color: ApplicationColours.whiteColor,size: 30,)):  IconButton(onPressed: (){
                          walletDataCubit.setAddMoney(true);
                          }, icon: const Icon(Icons.add_circle,color: ApplicationColours.whiteColor,size: 30,)),
                        ],
                      ),
                      
                      Visibility(
                        visible: walletDataState.isAddMoneyVisible,
                        child: Form(
                          key: formkey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const CommonProximaNovaTextWidget(
                                  text: 'Add Money To Wallet',
                                  color: ApplicationColours.whiteColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                                 const SizedBox(
                                  height: 10,
                                ),
                                ThemeTextFormField(
                                  controller: addMoneyController,
                                  hint: 'Enter Amount',
                                  inputFormatters: <TextInputFormatter>[
                                    FilteringTextInputFormatter.allow(
                                        RegExp("[0-9]")),
                                    FilteringTextInputFormatter.deny(RegExp('^0+')),
                                    LengthLimitingTextInputFormatter(8),
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                    keyboardType: TextInputType.number,
                                  textInputAction: TextInputAction.next,
                                  autofillHints: const [AutofillHints.name],
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontFamily: 'ProximaNova',
                                      color: ApplicationColours.blackColor),
                                  hintStyle: const TextStyle(
                                      fontSize: 14, fontFamily: 'ProximaNova'),
                                  validator: (text) =>
                                      TextFieldValidator.standardValidator(text),
                                ),
                              const SizedBox(height: 10,),
                               ThemeElevatedButton(
                                onPressed: (){
                         if (formkey.currentState!
                                                      .validate()) {
                        
                                                      }
                                },
                                buttonName: 'Proceed',backgroundColor: ApplicationColours.whiteColor,foregroundColor: ApplicationColours.blackColor,textFontSize: 20,),
                                const SizedBox(
                                  height: 10,
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  )),
    
              ],
            );
          }
        },
      ),
     */
    );
  }

  void handlePaymentErrorResponse(PaymentFailureResponse response) {
    print(response);
    ThemeToast.errorToast("Payment Failed ");
  }

  void handlePaymentSuccessResponse(PaymentSuccessResponse response) {
    print(response);
    setState(() {
      addMoneyController.text = '';
    });
    // context.read<WalletDataCubit>().moneyUpdate(response.paymentId);
    // ThemeToast.successToast(
    //     "Payment Successful Payment ID: ${response.paymentId}");
  }

  void handleExternalWalletSelected(ExternalWalletResponse response) {
    ThemeToast.errorToast("External Wallet Selected ${response.walletName}");
  }
}
