import 'package:flutter/material.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/back_button_widget.dart';
import 'package:willcartfood/widgets/dotted_line_widget.dart';

class MealPassDetails extends StatelessWidget {
  const MealPassDetails({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF1F0F5),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: Padding(
          padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 13),
          child: BackBtn.backButton(context),
        ),
        titleSpacing: 5,
        elevation: 0,
        backgroundColor: const Color(0xffffffff),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              '#763456D',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: ApplicationColours.darkColor),
            ),
            Text(
              '30 days Meals',
              style: TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.w500,
                color: Color(0xff747474),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Image.asset(
                'assets/HomePage/Rectangle 323.png',
                height: 160,
              ),
            ),
            Text(
              'Barbeque Nation',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: ApplicationColours.mainColor),
            ),
            const Text(
              '#763456D',
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff000000)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
              child: Card(
                child: Column(
                  children: [
                    const Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Delivery Time Slot',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xff565656)),
                          ),
                          Text(
                            '7:00AM',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xff565656)),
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
                    const Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Subscription Start Date',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xff565656)),
                          ),
                          Text(
                            '31 June 2023',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xff565656)),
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
                    const Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Days to Deliver',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xff565656)),
                          ),
                          Text(
                            'Tuesday,Wednesday,Saturday',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xff565656)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
              child: Card(
                child: Column(
                  children: [
                    const Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Transaction Id',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xff565656)),
                          ),
                          Text(
                            '3822 1223 1245',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xff565656)),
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
                    const Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Plan Name',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xff565656)),
                          ),
                          Text(
                            'Daily Breakfast',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xff565656)),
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
                    const Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Plan Details',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xff565656)),
                          ),
                          Text(
                            '30 Days Tiffins',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xff565656)),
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
                    const Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Subscription Date',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xff565656)),
                          ),
                          Text(
                            '27 May 2023',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xff565656)),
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
                    const Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Money Status',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xff565656)),
                          ),
                          Text(
                            'Paid-UPI',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xff565656)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
