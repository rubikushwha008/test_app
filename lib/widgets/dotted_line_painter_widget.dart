import 'package:flutter/material.dart';
import 'package:willcartfood/widgets/dotted_line_widget.dart';

class DottedLinePainterWidget extends StatelessWidget {
  const DottedLinePainterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: DottedLinePainter(),
      child: const SizedBox(
        width: double.infinity,
        height: 1.0,
      ),
    );
  }
}
