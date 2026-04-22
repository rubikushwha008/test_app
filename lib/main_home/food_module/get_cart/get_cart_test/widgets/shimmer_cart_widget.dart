import 'package:flutter/material.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/back_button_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/dotted_line_widget.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';

class ShimmerCartWidget extends StatelessWidget {
  const ShimmerCartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size(double.infinity, 97),
        child: AppBar(
          elevation: 0,
          automaticallyImplyLeading: false,
          titleSpacing: 0,
          shape: const OutlineInputBorder(
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25)),
              borderSide: BorderSide.none),
          toolbarHeight: 100,
          backgroundColor: ApplicationColours.backColor,
          title: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              15.ph,
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  15.pw,
                  BackBtn.backButton(context),
                  8.pw,
                  buildSimmer2(height: 22, width: 122)
                ],
              ),
              10.ph,
              const Divider(
                color: ApplicationColours.whiteColor,
                height: 0,
                thickness: 0.5,
                endIndent: 16,
                indent: 16,
              ),
              9.ph,
              Row(
                children: [
                  45.pw,
                  buildSimmer2(height: 14, width: 101),
                  Container(
                    color: ApplicationColours.whiteColor,
                    width: 0.5,
                    height: 23,
                  ),
                  buildSimmer2(height: 16, width: 85),
                  56.pw
                ],
              ),
              10.ph,
            ],
          ),
        ),
      ),
      backgroundColor: const Color(0xFFF1F0F5),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Card(
                color: ApplicationColours.whiteColor,
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          children: [
                            buildSimmer1(height: 14, width: 100),
                            const Spacer(),
                            buildSimmer1(height: 20, width: 58),
                            const Spacer(),
                            buildSimmer1(height: 19, width: 57),
                          ],
                        ),
                      ),
                      12.ph,
                      CustomPaint(
                        painter: DottedLinePainter(),
                        child: const SizedBox(
                          width: double.infinity,
                          height: 1,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 14, horizontal: 15),
                        child: buildSimmer1(height: 14, width: 95),
                      ),
                      CustomPaint(
                        painter: DottedLinePainter(),
                        child: const SizedBox(
                          width: double.infinity,
                          height: 1,
                        ),
                      ),
                      12.ph,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          children: [
                            buildSimmer1(height: 14, width: 107),
                            const Spacer(),
                            buildSimmer1(height: 16, width: 16),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            10.ph,
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: buildSimmer1(height: 16, width: 108)),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
              child: Card(
                color: ApplicationColours.whiteColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                elevation: 0,
                child: Column(
                  children: [
                    ListTile(
                      leading: buildSimmer1(
                        width: 30,
                        height: 30,
                      ),
                      title: buildSimmer1(
                        width: 57,
                        height: 19,
                      ),
                      subtitle: buildSimmer1(
                        width: 57,
                        height: 14,
                      ),
                    ),
                    buildSimmer1(
                      width: double.infinity,
                      height: 1,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: buildSimmer1(
                        width: 99,
                        height: 14,
                      ),
                    )
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: buildSimmer1(
                width: 143,
                height: 16,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Card(
                color: ApplicationColours.whiteColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Column(
                    children: [
                      Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 8, horizontal: 10),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              buildSimmer1(
                                width: double.infinity,
                                height: 13,
                              ),
                              2.ph,
                              buildSimmer1(
                                width: 140,
                                height: 13,
                              ),
                            ],
                          )),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 5),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            buildSimmer1(
                              width: 46,
                              height: 20,
                            ),
                            buildSimmer1(
                              width: 46,
                              height: 20,
                            ),
                            buildSimmer1(
                              width: 46,
                              height: 20,
                            ),
                            buildSimmer1(
                              width: 46,
                              height: 20,
                            ),
                            buildSimmer1(
                              width: 46,
                              height: 20,
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Card(
                color: ApplicationColours.whiteColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                elevation: 0,
                child: ListTile(
                  leading: buildSimmer1(
                    width: 24,
                    height: 24,
                  ),
                  minLeadingWidth: 10,
                  horizontalTitleGap: 10,
                  style: ListTileStyle.drawer,
                  title: buildSimmer1(
                    width: 142,
                    height: 14,
                  ),
                  subtitle: buildSimmer1(
                    width: 142,
                    height: 14,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: buildSimmer1(
                width: 167,
                height: 16,
              ),
            ),
            SizedBox(
              height: 28,
              child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: 4,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: buildSimmer1(
                          width: 116,
                          height: 28,
                        ),
                      )),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: buildSimmer1(
                width: 167,
                height: 16,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Card(
                color: ApplicationColours.whiteColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5)),
                elevation: 0,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  child: buildSimmer1(
                    width: double.infinity,
                    height: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
