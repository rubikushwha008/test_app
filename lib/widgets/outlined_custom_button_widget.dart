import 'package:flutter/material.dart';

// ignore: must_be_immutable
class OutlinedCustomButton extends StatelessWidget {
  OutlinedCustomButton(
      {super.key,
      required this.child,
      this.icon,
      required this.onPressed,
      this.color,
      this.size});
  String? child;
  ImageProvider? icon;
  VoidCallback onPressed;
  Color? color;
  double? size;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
          alignment: Alignment.center,
          width: 80,
          height: 30,
          decoration: ShapeDecoration(
            shape: RoundedRectangleBorder(
              side:
                  BorderSide(width: 0.25, color: Color.fromARGB(255, 0, 0, 0)),
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                child!,
                style: TextStyle(
                    color: color ?? Color.fromARGB(255, 0, 0, 0),
                    // fontWeight: FontWeight.w700,
                    fontSize: 12),
              ),
              icon != null
                  ? SizedBox(
                      width: 8,
                    )
                  : Container(),
              icon != null
                  ? ImageIcon(
                      icon,
                      color: Color(0xffaeaeae),
                      size: size,
                    )
                  : Container(),
            ],
          )),
    );
  }
}
