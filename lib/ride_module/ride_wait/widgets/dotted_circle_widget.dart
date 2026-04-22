import 'dart:math';

import 'package:flutter/material.dart';

class DottedCirclePainter extends CustomPainter {
  final AnimationController animation;

  DottedCirclePainter({required this.animation}) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final double dashWidth = 6; // Width of the dashes
    final double gapWidth = 2; // Width of the gaps

    for (int i = 60; i <= 180; i += 20) {
      final double radius = i.toDouble();
      final Offset center = Offset(size.width / 2, size.height / 2);
      final double opacity = animation.value; // Opacity value from animation
      paint.color =
          paint.color.withOpacity(opacity); // Apply opacity to paint color

      final double circumference = 2 * pi * radius;
      final int numberOfSegments =
          (circumference / (dashWidth + gapWidth)).ceil();
      final double segmentAngle = 2 * pi / numberOfSegments;

      for (int j = 0; j < numberOfSegments; j++) {
        final double startAngle = j * segmentAngle;
        final double endAngle = (j + 0.5) * segmentAngle;
        final Offset startPoint = Offset(
          center.dx + radius * cos(startAngle),
          center.dy + radius * sin(startAngle),
        );
        final Offset endPoint = Offset(
          center.dx + radius * cos(endAngle),
          center.dy + radius * sin(endAngle),
        );
        canvas.drawLine(startPoint, endPoint, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
