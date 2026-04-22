import 'dart:async';
import 'dart:math';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';

class Congratulations extends StatefulWidget {
  const Congratulations({Key? key}) : super(key: key);
  @override
  State<Congratulations> createState() => _CongratulationsState();
}

class _CongratulationsState extends State<Congratulations> {
  late ConfettiController _confettiController;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(milliseconds: 4000));
    _confettiController.play();
    Timer(Duration(milliseconds: 4000), () {
      Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: InkWell(
        onTap: () => Navigator.pop(context),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/home_page/Thumsup.png',
                width: 132,
                height: 105.64,
              ),
              Text(
                'Congratulations!',
                style: TextStyle(
                    fontFamily: 'Berkshire',
                    color: ApplicationColours.mainColor,
                    fontSize: 36,
                    height: 1.5),
              ),
              const Text(
                'Your Request Sent Successfully!',
                style: TextStyle(
                    fontFamily: 'Berkshire',
                    color: ApplicationColours.darkColor,
                    fontSize: 15,
                    height: 1.5),
              ),
              Align(
                child: ConfettiWidget(
                  confettiController: _confettiController,
                  blastDirection: pi / 2,
                  emissionFrequency: 0.2,
                  numberOfParticles: 10,
                  blastDirectionality: BlastDirectionality.explosive,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
