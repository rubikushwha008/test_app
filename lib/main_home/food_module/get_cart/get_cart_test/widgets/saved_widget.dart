import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/dotted_line_widget.dart';

import '../../cart_hold_values.dart';
import '../logic/get_cart_test/get_cart_test_cubit.dart';

class SavedDiscountWidget extends StatelessWidget {
  final String? appliedDiscountAmount;
  final String? title;
  const SavedDiscountWidget(
      {super.key, required this.appliedDiscountAmount, this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: title == "Payment"
              ? ApplicationColours.brown
              : ApplicationColours.brown,
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(12), topLeft: Radius.circular(12))),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/home_page/get-money 1.png',
              height: 21,
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              'Yay! You saved total ₹ $appliedDiscountAmount by this order in Willcart',
              style: const TextStyle(
                  fontSize: 12,
                  color: ApplicationColours.whiteColor,
                  fontWeight: FontWeight.w500),
            )
          ],
        ),
      ),
    );
  }
}

class DeliveryOptionWidget extends StatelessWidget {
  final String isProvidingOrderLater;
  final String deliveryType, partnerFee;
  final TextEditingController selectDeliveryOptions;
  final Function() onTap;
  final ValueNotifier<bool> deliverytypeLoading;
  final bool valueData;
  const DeliveryOptionWidget(
      {super.key,
      required this.isProvidingOrderLater,
      required this.deliveryType,
      required this.partnerFee,
      required this.onTap,
      required this.selectDeliveryOptions,
      required this.deliverytypeLoading,
      required this.valueData});

  @override
  Widget build(BuildContext context) {
    return Container(
      //  height: 337,
      decoration: const BoxDecoration(
        color: Color(0xFFFFFFFF),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 15),
            child: Row(
              children: [
                Text(
                  'Select Delivery Option',
                  style: TextStyle(
                    color: ApplicationColours.mainColor,
                    fontSize: 16,
                    fontFamily: ApplicationFont.manropeFontFamily,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                InkWell(
                  child: Card(
                    shape: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          30,
                        ),
                        borderSide: BorderSide.none),
                    child: const Padding(
                      padding: EdgeInsets.all(3),
                      child: Icon(
                        Icons.close,
                        color: ApplicationColours.darkColor,
                        size: 18,
                      ),
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
          CustomPaint(
            painter: DottedLinePainter(),
            child: const SizedBox(
              width: double.infinity,
              height: 1.0,
            ),
          ),
          SizedBox(
            //  height: 230,
            child: DeliveryOptionTextWidget(
                providingOrderLater: isProvidingOrderLater,
                deliveryType: deliveryType,
                selectDeliveryOptions: selectDeliveryOptions,
                partnerFee: partnerFee),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: MaterialButton(
              onPressed: onTap,
              minWidth: double.infinity,
              height: 45,
              color: ApplicationColours.mainColor,
              shape: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide.none),
              child: valueData
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                          color: Colors.white, strokeWidth: 2),
                    )
                  : const Text(
                      'Make a Payment',
                      style: TextStyle(color: Colors.white),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class DeliveryOptionTextWidget extends StatefulWidget {
  TextEditingController selectDeliveryOptions;
  String deliveryType, providingOrderLater, partnerFee;
  DeliveryOptionTextWidget(
      {super.key,
      required this.selectDeliveryOptions,
      required this.deliveryType,
      required this.providingOrderLater,
      required this.partnerFee});

  @override
  _DeliveryOptionTextWidgetState createState() =>
      _DeliveryOptionTextWidgetState();
  DeliveryOptionTextWidget copyWith(
      {TextEditingController? selectDeliveryOptions,
      String? deliveryType,
      String? providingOrderLater}) {
    return DeliveryOptionTextWidget(
        selectDeliveryOptions:
            selectDeliveryOptions ?? this.selectDeliveryOptions,
        deliveryType: deliveryType ?? this.deliveryType,
        providingOrderLater: providingOrderLater ?? this.providingOrderLater,
        partnerFee: partnerFee ?? this.partnerFee);
  }
}

class _DeliveryOptionTextWidgetState extends State<DeliveryOptionTextWidget> {
  int groupValue = 0;

  void onChanged(int value) {
    widget.selectDeliveryOptions.text = '$value';
    print("selected delivery type value");
    print(widget.selectDeliveryOptions.text);

    setState(() {
      groupValue = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return selectDeliveryOption();
  }

  Column selectDeliveryOption() {
    return Column(
      //  physics: const NeverScrollableScrollPhysics(),
      children: [
        (widget.deliveryType != "Selfpick" || widget.deliveryType == "Both")
            ? Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Container(
                    height: 60,
                    width: double.infinity,
                    decoration: ShapeDecoration(
                      color: ApplicationColours.whiteColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      shadows: const [
                        BoxShadow(
                          color: Color(0x3F000000),
                          blurRadius: 4,
                          offset: Offset(0, 0),
                          spreadRadius: 0,
                        )
                      ],
                    ),
                    child: ListTile(
                      minLeadingWidth: 10,
                      dense: true,
                      leading: Image.asset(
                        PNGAssetsImages.orderNow,
                        width: 26.94,
                        height: 27,
                      ),
                      title: Text(
                        'Order Now',
                        style: TextStyle(
                          color: ApplicationColours.headingColor,
                          fontSize: 14,
                          fontFamily: ApplicationFont.manropeFontFamily,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      subtitle: const Text(
                        'Instant Delivery',
                        style: TextStyle(
                          color: ApplicationColours.darkColor,
                          fontSize: 10,
                          fontFamily: ApplicationFont.manropeFontFamily,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      trailing: Radio(
                        value: 0,
                        groupValue: groupValue,
                        onChanged: (value) => onChanged(value!),
                      ),
                    )),
              )
            : const SizedBox.shrink(),
        (widget.deliveryType == "Selfpick" || widget.deliveryType == "Both")
            ? Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                child: Container(
                    height: 60,
                    width: double.infinity,
                    decoration: ShapeDecoration(
                      color: ApplicationColours.whiteColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      shadows: const [
                        BoxShadow(
                          color: Color(0x3F000000),
                          blurRadius: 4,
                          offset: Offset(0, 0),
                          spreadRadius: 0,
                        )
                      ],
                    ),
                    child: ListTile(
                      minLeadingWidth: 10,
                      dense: true,
                      leading: Image.asset(
                        PNGAssetsImages.selfPickup,
                        width: 26.94,
                        height: 27,
                      ),
                      title: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Self Pickup | ',
                              style: TextStyle(
                                color: ApplicationColours.headingColor,
                                fontSize: 14,
                                fontFamily: ApplicationFont.manropeFontFamily,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            TextSpan(
                              text: '₹ ${widget.partnerFee}',
                              style: const TextStyle(
                                color: Color(0xffF29D00),
                                fontSize: 14,
                                fontFamily: ApplicationFont.manropeFontFamily,
                                fontWeight: FontWeight.w500,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          ],
                        ),
                      ),
                      subtitle: const Text(
                        'Own Pickup',
                        style: TextStyle(
                          color: ApplicationColours.darkColor,
                          fontSize: 10,
                          fontFamily: ApplicationFont.manropeFontFamily,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      trailing: Radio(
                          value: 1,
                          groupValue: groupValue,
                          onChanged: (value) {
                            onChanged(value!);
                          }),
                    )),
              )
            : const SizedBox.shrink(),
        (widget.providingOrderLater != "no")
            ? Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                child: Container(
                  height: 60,
                  width: double.infinity,
                  decoration: ShapeDecoration(
                    color: ApplicationColours.whiteColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    shadows: const [
                      BoxShadow(
                        color: Color(0x3F000000),
                        blurRadius: 4,
                        offset: Offset(0, 0),
                        spreadRadius: 0,
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.only(left: 22, top: 16, right: 8),
                        child: Image.asset('assets/home_page/Order Later.png',
                            width: 26.94, height: 27),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              'Order Later',
                              style: TextStyle(
                                color: ApplicationColours.darkColor,
                                fontSize: 14,
                                fontFamily: ApplicationFont.manropeFontFamily,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'Click your Favorite Slot',
                              style: TextStyle(
                                color: ApplicationColours.darkColor,
                                fontSize: 10,
                                fontFamily: ApplicationFont.manropeFontFamily,
                                fontWeight: FontWeight.w400,
                              ),
                            )
                          ],
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 20),
                        child: Radio(
                          value: 2,
                          groupValue: groupValue,
                          onChanged: (value) => onChanged(value!),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : const SizedBox.shrink()
      ],
    );
  }
}
