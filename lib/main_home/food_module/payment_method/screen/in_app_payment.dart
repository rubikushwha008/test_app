import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/widgets/cart_data_widget.dart';
import 'package:willcartfood/main_home/food_module/payment_method/logic/proceed_pay/ProceedtoPay_cubit.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:willcartfood/widgets/flutter_toast_widget.dart';

class InAppPaymentScreen extends StatefulWidget {
  final String paymentUrl;
  final String refId;
  const InAppPaymentScreen(
      {super.key, required this.paymentUrl, required this.refId});

  @override
  State<InAppPaymentScreen> createState() => _InAppPaymentScreenState();
}

class _InAppPaymentScreenState extends State<InAppPaymentScreen> {
  late InAppWebViewController _webViewController;
  String url = "";
  double progress = 0;
  String? token;
  bool notshow = false;

  @override
  void initState() {
    // TODO: implement initState

    super.initState();
    getToken();
    BlocProvider.of<ProceedPayCubit>(context).setDefaultInitial();
  }

  getToken() async {
    notshow = false;
    token = await authPref.getAccessToken();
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
        Container(
            padding: const EdgeInsets.all(10.0),
            child: progress < 1.0
                ? LinearProgressIndicator(value: progress)
                : Container()),
        // Text(url),
        Expanded(
          child: Container(
            margin: const EdgeInsets.all(10.0),
            child: notshow == false
                ? InAppWebView(
                    initialUrlRequest: URLRequest(
                      url: WebUri(widget.paymentUrl),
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
                    onLoadStop:
                        (InAppWebViewController controller, Uri? url) async {
                      setState(() {
                        this.url = url.toString();
                        print("here i am");
                        print(this.url);
                      });

                      if (this.url ==
                          '$baseUrl/phonepe/payment_success/${widget.refId}') {
                        setState(() {
                          notshow = true;
                        });
                        BlocProvider.of<ProceedPayCubit>(context)
                            .updatePhonepeSuccessState(
                                refId: widget.refId, context: context);
                      }
                      if (this.url == "$baseUrl/phonepe/payment_fail") {
                        Navigator.pop(context);
                        BlocProvider.of<ProceedPayCubit>(context)
                            .setDefaultInitial();
                        FlutterToast.show(context, "Payment Failed");
                      }
                    },
                    onProgressChanged:
                        (InAppWebViewController controller, int progress) {
                      setState(() {
                        this.progress = progress / 100;
                      });
                    },
                  )
                : SizedBox.shrink(),
          ),
        ),
      ]),
    );
  }
}
