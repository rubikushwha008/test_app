import 'package:flutter/material.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';

class NoInterNetScreen extends StatefulWidget {
  const NoInterNetScreen({super.key});

  static const routeName = 'no_internet';

  @override
  State<NoInterNetScreen> createState() => _NoInterNetScreenState();
}

class _NoInterNetScreenState extends State<NoInterNetScreen> {
  @override
  Widget build(BuildContext context) {
    return const PopScope(
      canPop: false,
      child: Scaffold(
        body: Center(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.network_check_rounded, color: Colors.red, size: 200),
            CommonProximaNovaTextWidget(
              text: 'YOUR INTERNET IS A LITTLE WONKY',
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            SizedBox(height: 5),
            CommonProximaNovaTextWidget(
              text:
                  'Try switching to a differnt connection or reset your internet!',
              color: Colors.grey,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ],
        )),
      ),
    );
  }
}
