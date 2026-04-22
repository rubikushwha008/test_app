import 'package:flutter/material.dart';

import '../../../utility/constant/application_colours.dart';
import '../../../widgets/common_text_widget.dart';
class GoodsTypeWidget extends StatelessWidget {
  final String goodsType;
  final Color goodsColor;
  const GoodsTypeWidget({super.key, required this.goodsType, required this.goodsColor});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: Row(
        children: [
          Image.asset(
            'assets/pick_and_drop/goodstype.png',
            height: 22,
            width: 22,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              height: 55,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.18),
                    blurRadius: 18,
                    offset: const Offset(0, 10),
                  ),
                  BoxShadow(
                    color: Colors.white.withOpacity(0.6),
                    blurRadius: 6,
                    offset: const Offset(-2, -2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: CommonProximaNovaTextWidget(
                      text: goodsType,
                      color: goodsColor,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16,
                    color: Colors.black54,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
