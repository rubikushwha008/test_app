import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'dotted_line.dart';

class LocationMarkersForAddressDefault extends StatelessWidget {
  const LocationMarkersForAddressDefault({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        SvgPicture.asset('assets/pick_and_drop/svg_data/pickL.svg',
            height: 20, width: 20),
        SizedBox(
          height: 30,
          width: 1,
          child: CustomPaint(
              size: const Size(1, double.infinity),
              painter: DashedLineVerticalPainter()),
        ),
      ],
    );
  }
}

class LocationMarkersForAddressDropOne extends StatelessWidget {
  final int dropLocationsCount;
  const LocationMarkersForAddressDropOne(
      {super.key, required this.dropLocationsCount});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 80,
          width: 1,
          child: CustomPaint(
              size: const Size(1, double.infinity),
              painter: DashedLineVerticalPainter()),
        ),
        Container(
            decoration: const BoxDecoration(color: Colors.black),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 3.0, horizontal: 5.0),
              child: Text(
                dropLocationsCount.toString(),
                style: const TextStyle(color: Colors.white, fontSize: 10),
              ),
            ))
        // SvgPicture.asset('assets/pick_and_drop/svg_data/dropL.svg',
        //     height: 20, width: 20),
      ],
    );
  }
}

class LastLocationIocnMarker extends StatelessWidget {
  const LastLocationIocnMarker({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 80,
          width: 1,
          child: CustomPaint(
              size: const Size(1, double.infinity),
              painter: DashedLineVerticalPainter()),
        ),
        SvgPicture.asset('assets/pick_and_drop/svg_data/dropL.svg',
            height: 20, width: 20),
      ],
    );
  }
}
