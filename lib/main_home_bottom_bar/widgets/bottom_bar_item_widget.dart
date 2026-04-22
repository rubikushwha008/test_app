import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:willcartfood/main_home_bottom_bar/models/bottom_bar_model.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';

class BottomBarItem extends StatelessWidget {
  final BottomBarModel bottomBarModel;
  final bool isSelected;
  final bool forceWhiteIcon; // ✅ NEW

  const BottomBarItem({
    Key? key,
    required this.bottomBarModel,
    this.isSelected = false,
    this.forceWhiteIcon = false, // ✅ DEFAULT false
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Color activeColor =
        forceWhiteIcon ? Colors.white : ApplicationColours.mainColor;

    final Color inactiveColor =
        forceWhiteIcon ? Colors.white : ApplicationColours.unSelectedItemColor;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          bottomBarModel.image,
          height: 25,
          width: 38,
          colorFilter: ColorFilter.mode(
            isSelected ? activeColor : inactiveColor,
            BlendMode.srcIn,
          ),
        ),
        const SizedBox(height: 5),
        CommonProximaNovaTextWidget(
          text: bottomBarModel.name,
          textAlign: TextAlign.center,
          textOverflow: TextOverflow.ellipsis,
          color: isSelected ? activeColor : inactiveColor,
          fontSize: 11,
          fontWeight: FontWeight.w600,
          maxLines: 1,
        )
      ],
    );
  }
}
