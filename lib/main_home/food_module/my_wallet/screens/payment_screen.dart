// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:willcartfood/main_home/food_module/my_wallet/logic/wallet_data/cubit/wallet_data_cubit.dart';
import 'package:willcartfood/main_home/food_module/my_wallet/screens/wallet_data_screen.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

class AddMoneyPaymentScreen extends StatefulWidget {
  final String amount;
  final String accesstoken;
  const AddMoneyPaymentScreen(
      {super.key, required this.amount, required this.accesstoken});

  @override
  State<AddMoneyPaymentScreen> createState() => _AddMoneyPaymentScreenState();
}

class _AddMoneyPaymentScreenState extends State<AddMoneyPaymentScreen> {
  late InAppWebViewController _webViewController;

  String url = "";
  double progress = 0;

  @override
  void didChangeDependencies() async {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          elevation: 0,
          automaticallyImplyLeading: false,
          backgroundColor: ApplicationColours.darkColor,
          titleSpacing: 23,
          title: const CommonProximaNovaTextWidget(
            text: "Willcart Payment",
          )),
      body: Column(children: <Widget>[
        // Text('$baseUrl/customer/addwallet/paymentview/${widget.accesstoken}/${widget.amount}'),
        Container(
            padding: const EdgeInsets.all(10.0),
            child: progress < 1.0
                ? LinearProgressIndicator(value: progress)
                : Container()),
        Expanded(
          child: Container(
            margin: const EdgeInsets.all(10.0),
            child: InAppWebView(
              initialUrlRequest: URLRequest(
                url: WebUri(
                    "$baseUrl/customer/addwallet/paymentview/${widget.accesstoken}/${widget.amount}"),
              ),
              onWebViewCreated: (InAppWebViewController controller) {
                _webViewController = controller;
              },
              onLoadStart: (InAppWebViewController controller, Uri? url) {
                setState(() {
                  this.url = url.toString();
                });
                print(this.url);
              },
              onLoadStop: (InAppWebViewController controller, Uri? url) async {
                setState(() {
                  this.url = url.toString();
                  print("here i am");
                  print(this.url);
                });

                if (this.url.contains('payment_success')) {
                  context
                      .read<WalletDataCubit>()
                      .fetchWalletData(showLoading: true);

                  Navigator.pushReplacement<void, void>(
                    context,
                    MaterialPageRoute<void>(
                      builder: (BuildContext context) =>
                          const WalletDataScreen(),
                    ),
                  );
                } else if (this.url.contains('payment_fail')) {
                  ThemeToast.errorToast('Payment Failed ');
                  Navigator.pushReplacement<void, void>(
                    context,
                    MaterialPageRoute<void>(
                      builder: (BuildContext context) =>
                          const WalletDataScreen(),
                    ),
                  );
                }

                // if (this.url ==
                //     'https://fintaxfilings.com/api/user/Stripe_payment/payment_success') {}
                // if (this.url ==
                //     "https://fintaxfilings.com/Stripe_payment/payment_fail") {}
              },
              onProgressChanged:
                  (InAppWebViewController controller, int progress) {
                setState(() {
                  this.progress = progress / 100;
                });
              },
            ),
          ),
        ),
      ]),
    );
  }
}
