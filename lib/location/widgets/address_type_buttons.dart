import 'package:flutter/material.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';

class AddressTypeButtons extends StatelessWidget {
  final String image, type;
  final bool isSelected;
  final void Function()? onTapType;
  const AddressTypeButtons(
      {super.key,
      required this.image,
      required this.isSelected,
      required this.type,
      this.onTapType});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapType,
      child: Container(
        height: 35,
        padding: const EdgeInsets.symmetric(horizontal: 5),
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            side: BorderSide(
              width: isSelected ? 2 : 1,
              color: isSelected
                  ? ApplicationColours.blackColor
                  : ApplicationColours.bgCard,
            ),
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              image,
              height: 14,
              width: 16,
            ),
            const SizedBox(width: 6.89),
            CommonProximaNovaTextWidget(
              text: type,
              fontSize: 14,
              color: ApplicationColours.blackColor,
              fontWeight: FontWeight.w400,
            )
          ],
        ),
      ),
    );
  }
}
