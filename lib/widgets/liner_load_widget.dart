import 'package:flutter/material.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';

class LinerLoadWidget extends StatelessWidget {
  const LinerLoadWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const LinearProgressIndicator(
      color: ApplicationColours.blackColor,
      backgroundColor: ApplicationColours.orangeColor,
    );
  }
}
