import 'package:flutter/material.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/dotted_line_widget.dart';

class MealPassAvailable extends StatefulWidget {
  const MealPassAvailable({Key? key}) : super(key: key);

  @override
  State<MealPassAvailable> createState() => _MealPassAvailableState();
}

class _MealPassAvailableState extends State<MealPassAvailable> {
  bool isTrue = true;
  int a = 1;
  int b = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Container(
            decoration: BoxDecoration(
                color: const Color(0xffECECEC),
                borderRadius: BorderRadius.circular(6)),
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            height: 30,
            width: 30,
            child: const Icon(
              Icons.chevron_left,
              color: ApplicationColours.darkColor,
            ),
          ),
        ),
        backgroundColor: ApplicationColours.mainColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: ApplicationColours.mainColor,
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25)),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 15, right: 15, bottom: 10),
                child: Container(
                  decoration: BoxDecoration(
                      color: ApplicationColours.whiteColor,
                      borderRadius: BorderRadius.circular(15)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Sri Sai Ram Parlor',
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(vertical: 3.5),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      CircleAvatar(
                                        backgroundColor:
                                            ApplicationColours.mainColor,
                                        radius: 6,
                                        child: Icon(
                                          Icons.star,
                                          color: ApplicationColours.whiteColor,
                                          size: 8,
                                        ),
                                      ),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Text(
                                        '4.6(10K+ Ratings)',
                                        style: TextStyle(
                                            color: Colors.grey, fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            // Image(
                            //   image: AssetImage(
                            //     'assets/HomePage/Now Hiring.png',
                            //   ),
                            //   width: 57.69,
                            // )
                          ],
                        ),
                        const Text(
                          'Chinese, Western, Southern...... ',
                          style: TextStyle(fontSize: 10),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        const Divider(),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 0),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                'assets/HomePage/delivery boy.png',
                                height: 13.78,
                                width: 16.09,
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              const Text(
                                '1.2 kms | ',
                                style: TextStyle(fontSize: 10),
                              ),
                              const Text(
                                'Free Delivery ',
                                style:
                                    TextStyle(color: Colors.grey, fontSize: 10),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 86,
              child: PageView.builder(
                  onPageChanged: (value) {
                    setState(() {});
                    b = value;
                  },
                  itemBuilder: (context, index) => Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        child: Container(
                          width: double.infinity,
                          height: 80,
                          decoration: ShapeDecoration(
                            image: const DecorationImage(
                              image: AssetImage(
                                  "assets/HomePage/Rectangle 87.png"),
                              fit: BoxFit.contain,
                            ),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(9)),
                          ),
                        ),
                      ),
                  itemCount: 3),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 0; i < 3; i++) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Container(
                      width: b == i ? 8 : 6,
                      height: b == i ? 8 : 6,
                      decoration: ShapeDecoration(
                        color: b == i
                            ? ApplicationColours.mainColor
                            : const Color(0xFFE0E0E0),
                        shape: const OvalBorder(),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Card(
                shape: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(10)),
                child: Column(
                  children: [
                    ListTile(
                      title: Text(
                        'Every Day Breakfast',
                        style: TextStyle(
                            color: ApplicationColours.mainColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w500),
                      ),
                      subtitle: Text(
                        'For only 30 Days*',
                        style: TextStyle(fontSize: 10),
                      ),
                      trailing: Text(
                        '₹ 1700',
                        style: TextStyle(
                            color: ApplicationColours.mainColor,
                            fontSize: 20,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                    CustomPaint(
                      painter: DottedLinePainter(),
                      child: Container(
                        width: double.infinity,
                        height: 1.0,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Row(
                        children: [
                          const Text(
                            'View Details',
                            style: TextStyle(fontSize: 10),
                          ),
                          const Icon(
                            Icons.arrow_drop_down_rounded,
                            size: 18,
                          ),
                          const Spacer(),
                          isTrue
                              ? MaterialButton(
                                  onPressed: () {
                                    setState(() {
                                      isTrue = !isTrue;
                                    });
                                  },
                                  minWidth: 89,
                                  height: 25,
                                  color: ApplicationColours.mainColor,
                                  shape: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(5),
                                      borderSide: BorderSide.none),
                                  child: const Text(
                                    'ADD',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                        color: ApplicationColours.whiteColor),
                                  ),
                                )
                              : Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 13),
                                  child: Container(
                                    width: 89,
                                    height: 25,
                                    decoration: ShapeDecoration(
                                      shape: RoundedRectangleBorder(
                                        side: const BorderSide(
                                            width: 0.25,
                                            color: Color(0xFFB3B3B3)),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          InkWell(
                                            child: const Icon(
                                              Icons.remove,
                                              size: 16,
                                            ),
                                            onTap: () {
                                              if (a > 1) {
                                                a--;
                                                setState(() {});
                                              } else {
                                                isTrue = !isTrue;
                                                setState(() {});
                                              }
                                            },
                                          ),
                                          const Spacer(),
                                          Text(
                                            a.toString(),
                                            style: TextStyle(
                                              color:
                                                  ApplicationColours.mainColor,
                                              fontSize: 16,
                                              fontFamily: ApplicationFont
                                                  .manropeFontFamily,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          const Spacer(),
                                          InkWell(
                                            child: const Icon(
                                              Icons.add,
                                              size: 16,
                                            ),
                                            onTap: () {
                                              a++;
                                              setState(() {});
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Container(
                        width: 324,
                        height: 39,
                        decoration: ShapeDecoration(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(
                                width: 0.25,
                                color: ApplicationColours.mainColor),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        child: const Center(
                          child: Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Description: We will deliver yummy breakfast Idly / Vada / Dosa / Puri ..etc to your home .. Delivery time in-between 6AM to 8AM Every day in hot package 📦\n',
                              style: TextStyle(
                                color: ApplicationColours.darkColor,
                                fontSize: 8,
                                fontFamily: ApplicationFont.manropeFontFamily,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 14,
                    )
                  ],
                ),
              ),
            ),
            ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Card(
                  shape: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(10)),
                  child: Column(
                    children: [
                      ListTile(
                        title: Text(
                          'Every Day Breakfast',
                          style: TextStyle(
                              color: ApplicationColours.mainColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w500),
                        ),
                        subtitle: Text(
                          'For only 30 Days*',
                          style: TextStyle(fontSize: 10),
                        ),
                        trailing: Text(
                          '₹ 1700',
                          style: TextStyle(
                              color: ApplicationColours.mainColor,
                              fontSize: 20,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                      CustomPaint(
                        painter: DottedLinePainter(),
                        child: Container(
                          width: double.infinity,
                          height: 1.0,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          children: [
                            const Text(
                              'View Details',
                              style: TextStyle(fontSize: 10),
                            ),
                            const Icon(
                              Icons.arrow_drop_down_rounded,
                              size: 18,
                            ),
                            const Spacer(),
                            MaterialButton(
                              onPressed: () {},
                              minWidth: 89,
                              height: 25,
                              color: ApplicationColours.mainColor,
                              shape: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5),
                                  borderSide: BorderSide.none),
                              child: const Text(
                                'ADD',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                    color: ApplicationColours.whiteColor),
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              itemCount: 4,
              shrinkWrap: true,
            ),
          ],
        ),
      ),
      bottomSheet: !isTrue
          ? Container(
              width: double.infinity,
              height: 75,
              decoration: const BoxDecoration(
                color: ApplicationColours.whiteColor,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x3F000000),
                    blurRadius: 4,
                    offset: Offset(0, -2),
                    spreadRadius: 0,
                  )
                ],
              ),
              child: Container(
                color: ApplicationColours.whiteColor,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 3),
                  child: Card(
                    elevation: 0,
                    color: Colors.transparent,
                    child: ListTile(
                      tileColor: ApplicationColours.mainColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6)),
                      trailing: InkWell(
                        onTap: () {
                          showModalBottomSheet(
                            isScrollControlled: true,
                            backgroundColor: ApplicationColours.whiteColor,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20),
                                topRight: Radius.circular(20),
                              ),
                            ),
                            context: context,
                            builder: (context) => Container(
                              width: double.infinity,
                              height: 430,
                              decoration: const ShapeDecoration(
                                color: ApplicationColours.whiteColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(20),
                                    topRight: Radius.circular(20),
                                  ),
                                ),
                              ),
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 15),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            Navigator.pop(context);
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                                color: const Color(0xffECECEC),
                                                borderRadius:
                                                    BorderRadius.circular(6)),
                                            margin: const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 8),
                                            height: 30,
                                            width: 30,
                                            child: const Icon(
                                              Icons.chevron_left,
                                              color:
                                                  ApplicationColours.darkColor,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          'Select Delivery Time',
                                          style: TextStyle(
                                            color: ApplicationColours.mainColor,
                                            fontSize: 16,
                                            fontFamily: ApplicationFont
                                                .manropeFontFamily,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        )
                                      ],
                                    ),
                                    const Divider(),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Container(
                                              width: double.infinity,
                                              height: 42,
                                              decoration: ShapeDecoration(
                                                color: ApplicationColours
                                                    .whiteColor,
                                                shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            3)),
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
                                                        EdgeInsets.symmetric(
                                                            horizontal: 16),
                                                    child: Icon(
                                                      Icons
                                                          .calendar_month_outlined,
                                                      color: ApplicationColours
                                                          .mainColor,
                                                    ),
                                                  ),
                                                  Text(
                                                    'Select Start Date',
                                                    style: TextStyle(
                                                      color: ApplicationColours
                                                          .darkColor,
                                                      fontSize: 12,
                                                      fontFamily: ApplicationFont
                                                          .manropeFontFamily,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                  Spacer(),
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 18),
                                                    child: ImageIcon(
                                                      AssetImage(
                                                          'assets/HomePage/Drop white.png'),
                                                      size: 12,
                                                      color: Color(0xffAEAEAE),
                                                    ),
                                                  ),
                                                ],
                                              )),
                                          12.ph,
                                          const Text(
                                            'Which days to deliver',
                                            style: TextStyle(
                                              color: Color(0xFF494949),
                                              fontSize: 14,
                                              fontFamily: ApplicationFont
                                                  .manropeFontFamily,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          10.ph,
                                          const Text(
                                            '(Select At least 3 Days)',
                                            style: TextStyle(
                                              color: Color(0xFF494949),
                                              fontSize: 10,
                                              fontFamily: ApplicationFont
                                                  .manropeFontFamily,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          15.ph,
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Container(
                                                    alignment: Alignment.center,
                                                    width: 110,
                                                    height: 28,
                                                    decoration: ShapeDecoration(
                                                      color: ApplicationColours
                                                          .whiteColor,
                                                      shape:
                                                          RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          3)),
                                                      shadows: const [
                                                        BoxShadow(
                                                          color:
                                                              Color(0x3F000000),
                                                          blurRadius: 4,
                                                          offset: Offset(0, 0),
                                                          spreadRadius: 0,
                                                        )
                                                      ],
                                                    ),
                                                    child: const Text(
                                                      'Sunday',
                                                      style: TextStyle(
                                                        color:
                                                            ApplicationColours
                                                                .darkColor,
                                                        fontSize: 10,
                                                        fontFamily: ApplicationFont
                                                            .manropeFontFamily,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    )),
                                              ),
                                              7.pw,
                                              Expanded(
                                                child: Container(
                                                  alignment: Alignment.center,
                                                  width: 110,
                                                  height: 28,
                                                  decoration: ShapeDecoration(
                                                    color: ApplicationColours
                                                        .mainColor,
                                                    shape:
                                                        RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        3)),
                                                    shadows: const [
                                                      BoxShadow(
                                                        color:
                                                            Color(0x3F000000),
                                                        blurRadius: 4,
                                                        offset: Offset(0, 0),
                                                        spreadRadius: 0,
                                                      )
                                                    ],
                                                  ),
                                                  child: const Text(
                                                    'Monday',
                                                    style: TextStyle(
                                                      color: ApplicationColours
                                                          .whiteColor,
                                                      fontSize: 10,
                                                      fontFamily: ApplicationFont
                                                          .manropeFontFamily,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              7.pw,
                                              Expanded(
                                                child: Container(
                                                    alignment: Alignment.center,
                                                    width: 110,
                                                    height: 28,
                                                    decoration: ShapeDecoration(
                                                      color: ApplicationColours
                                                          .whiteColor,
                                                      shape:
                                                          RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          3)),
                                                      shadows: const [
                                                        BoxShadow(
                                                          color:
                                                              Color(0x3F000000),
                                                          blurRadius: 4,
                                                          offset: Offset(0, 0),
                                                          spreadRadius: 0,
                                                        )
                                                      ],
                                                    ),
                                                    child: const Text(
                                                      'Tuesday',
                                                      style: TextStyle(
                                                        color:
                                                            ApplicationColours
                                                                .darkColor,
                                                        fontSize: 10,
                                                        fontFamily: ApplicationFont
                                                            .manropeFontFamily,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    )),
                                              ),
                                            ],
                                          ),
                                          10.ph,
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Container(
                                                    alignment: Alignment.center,
                                                    width: 110,
                                                    height: 28,
                                                    decoration: ShapeDecoration(
                                                      color: ApplicationColours
                                                          .mainColor,
                                                      shape:
                                                          RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          3)),
                                                      shadows: const [
                                                        BoxShadow(
                                                          color:
                                                              Color(0x3F000000),
                                                          blurRadius: 4,
                                                          offset: Offset(0, 0),
                                                          spreadRadius: 0,
                                                        )
                                                      ],
                                                    ),
                                                    child: const Text(
                                                      'Wednesday',
                                                      style: TextStyle(
                                                        color:
                                                            ApplicationColours
                                                                .whiteColor,
                                                        fontSize: 10,
                                                        fontFamily: ApplicationFont
                                                            .manropeFontFamily,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    )),
                                              ),
                                              7.pw,
                                              Expanded(
                                                child: Container(
                                                    alignment: Alignment.center,
                                                    width: 110,
                                                    height: 28,
                                                    decoration: ShapeDecoration(
                                                      color: const Color(
                                                          0xFFFFFFFF),
                                                      shape:
                                                          RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          3)),
                                                      shadows: const [
                                                        BoxShadow(
                                                          color:
                                                              Color(0x3F000000),
                                                          blurRadius: 4,
                                                          offset: Offset(0, 0),
                                                          spreadRadius: 0,
                                                        )
                                                      ],
                                                    ),
                                                    child: const Text(
                                                      'Thursday',
                                                      style: TextStyle(
                                                        color:
                                                            ApplicationColours
                                                                .darkColor,
                                                        fontSize: 10,
                                                        fontFamily: ApplicationFont
                                                            .manropeFontFamily,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    )),
                                              ),
                                              7.pw,
                                              Expanded(
                                                child: Container(
                                                    alignment: Alignment.center,
                                                    width: 110,
                                                    height: 28,
                                                    decoration: ShapeDecoration(
                                                      color: ApplicationColours
                                                          .mainColor,
                                                      shape:
                                                          RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          3)),
                                                      shadows: const [
                                                        BoxShadow(
                                                          color:
                                                              Color(0x3F000000),
                                                          blurRadius: 4,
                                                          offset: Offset(0, 0),
                                                          spreadRadius: 0,
                                                        )
                                                      ],
                                                    ),
                                                    child: const Text(
                                                      'Friday',
                                                      style: TextStyle(
                                                        color:
                                                            ApplicationColours
                                                                .whiteColor,
                                                        fontSize: 10,
                                                        fontFamily: ApplicationFont
                                                            .manropeFontFamily,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    )),
                                              ),
                                            ],
                                          ),
                                          10.ph,
                                          Container(
                                            alignment: Alignment.center,
                                            width: 110,
                                            height: 28,
                                            decoration: ShapeDecoration(
                                              color:
                                                  ApplicationColours.whiteColor,
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(3)),
                                              shadows: const [
                                                BoxShadow(
                                                  color: Color(0x3F000000),
                                                  blurRadius: 4,
                                                  offset: Offset(0, 0),
                                                  spreadRadius: 0,
                                                )
                                              ],
                                            ),
                                            child: const Text(
                                              'Saturday',
                                              style: TextStyle(
                                                color: ApplicationColours
                                                    .darkColor,
                                                fontSize: 10,
                                                fontFamily: ApplicationFont
                                                    .manropeFontFamily,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ),
                                          10.ph,
                                          const Text(
                                            'Delivery Time',
                                            style: TextStyle(
                                              color: Color(0xFF494949),
                                              fontSize: 14,
                                              fontFamily: ApplicationFont
                                                  .manropeFontFamily,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          10.ph,
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Container(
                                                    alignment: Alignment.center,
                                                    width: 110,
                                                    height: 28,
                                                    decoration: ShapeDecoration(
                                                      color: ApplicationColours
                                                          .whiteColor,
                                                      shape:
                                                          RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          3)),
                                                      shadows: const [
                                                        BoxShadow(
                                                          color:
                                                              Color(0x3F000000),
                                                          blurRadius: 4,
                                                          offset: Offset(0, 0),
                                                          spreadRadius: 0,
                                                        )
                                                      ],
                                                    ),
                                                    child: const Text(
                                                      '07:00 AM',
                                                      style: TextStyle(
                                                        color:
                                                            ApplicationColours
                                                                .darkColor,
                                                        fontSize: 10,
                                                        fontFamily: ApplicationFont
                                                            .manropeFontFamily,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    )),
                                              ),
                                              7.pw,
                                              Expanded(
                                                child: Container(
                                                    alignment: Alignment.center,
                                                    width: 110,
                                                    height: 28,
                                                    decoration: ShapeDecoration(
                                                      color: ApplicationColours
                                                          .mainColor,
                                                      shape:
                                                          RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          3)),
                                                      shadows: const [
                                                        BoxShadow(
                                                          color:
                                                              Color(0x3F000000),
                                                          blurRadius: 4,
                                                          offset: Offset(0, 0),
                                                          spreadRadius: 0,
                                                        )
                                                      ],
                                                    ),
                                                    child: const Text(
                                                      '08:00 AM',
                                                      style: TextStyle(
                                                        color:
                                                            ApplicationColours
                                                                .whiteColor,
                                                        fontSize: 10,
                                                        fontFamily: ApplicationFont
                                                            .manropeFontFamily,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    )),
                                              ),
                                              7.pw,
                                              Expanded(
                                                child: Container(
                                                    alignment: Alignment.center,
                                                    width: 110,
                                                    height: 28,
                                                    decoration: ShapeDecoration(
                                                      color: ApplicationColours
                                                          .whiteColor,
                                                      shape:
                                                          RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          3)),
                                                      shadows: const [
                                                        BoxShadow(
                                                          color:
                                                              Color(0x3F000000),
                                                          blurRadius: 4,
                                                          offset: Offset(0, 0),
                                                          spreadRadius: 0,
                                                        )
                                                      ],
                                                    ),
                                                    child: const Text(
                                                      '09:00 AM',
                                                      style: TextStyle(
                                                        color:
                                                            ApplicationColours
                                                                .darkColor,
                                                        fontSize: 10,
                                                        fontFamily: ApplicationFont
                                                            .manropeFontFamily,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    )),
                                              ),
                                            ],
                                          ),
                                          10.ph,
                                          MaterialButton(
                                            onPressed: () {},
                                            color: ApplicationColours.mainColor,
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(6)),
                                            height: 45,
                                            minWidth: double.infinity,
                                            child: const Text(
                                              'Book Slot',
                                              style: TextStyle(
                                                color: ApplicationColours
                                                    .whiteColor,
                                                fontSize: 16,
                                                fontFamily: ApplicationFont
                                                    .manropeFontFamily,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                        child: const Text(
                          'View Cart',
                          style: TextStyle(
                            color: ApplicationColours.whiteColor,
                            fontSize: 16,
                            fontFamily: ApplicationFont.manropeFontFamily,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      subtitle: const Text(
                        'Extra Charges may apply',
                        style: TextStyle(
                          color: Color(0xFFF0F0F0),
                          fontSize: 6,
                          fontFamily: ApplicationFont.manropeFontFamily,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      title: const Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '1 Item ',
                              style: TextStyle(
                                color: ApplicationColours.whiteColor,
                                fontSize: 16,
                                fontFamily: ApplicationFont.manropeFontFamily,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            TextSpan(
                              text: '| ',
                              style: TextStyle(
                                color: ApplicationColours.whiteColor,
                                fontSize: 16,
                                fontFamily: ApplicationFont.manropeFontFamily,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                            TextSpan(
                              text: '   1700',
                              style: TextStyle(
                                color: ApplicationColours.whiteColor,
                                fontSize: 16,
                                fontFamily: ApplicationFont.manropeFontFamily,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ))
          : const SizedBox.shrink(),
    );
  }
}
