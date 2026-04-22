import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomSwitch extends StatefulWidget {
  bool switchValue;
  Color color;
  GestureTapCallback? onTap;
  CustomSwitch(
      {super.key,
      required this.switchValue,
      this.color = const Color(0xffFF0000),
      this.onTap});

  @override
  _CustomSwitchState createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: widget.onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3),
            border: Border.all(width: 1, color: const Color(0xffffffff)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(1.0),
            child: widget.switchValue
                ? Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                            color: widget.switchValue
                                ? widget.color
                                : widget.color,
                            borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(3),
                                bottomLeft: Radius.circular(3))),
                        height: 5,
                        width: 18,
                      ),
                      Container(
                        height: 17,
                        width: 17,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                                width: 2.5,
                                color: widget.switchValue
                                    ? widget.color
                                    : widget.color)),
                        child: Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: Container(
                            color: widget.switchValue
                                ? widget.color
                                : widget.color,
                          ),
                        ),
                      )
                    ],
                  )
                : Row(
                    children: [
                      Container(
                        height: 17,
                        width: 17,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                                width: 2.5,
                                color: widget.switchValue
                                    ? widget.color
                                    : widget.color)),
                        child: Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: Container(
                            color: widget.switchValue
                                ? widget.color
                                : widget.color,
                          ),
                        ),
                      ),
                      Container(
                        decoration: const BoxDecoration(
                            color: Color(0xffD9D9D9),
                            borderRadius: BorderRadius.only(
                                topRight: Radius.circular(3),
                                bottomRight: Radius.circular(3))),
                        height: 5,
                        width: 18,
                      ),
                    ],
                  ),
          ),
        ));
  }
}
