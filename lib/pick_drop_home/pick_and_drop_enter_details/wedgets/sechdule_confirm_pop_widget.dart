import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../utility/constant/application_colours.dart';
import '../../../widgets/common_text_widget.dart';
import '../../../widgets/dotted_line_widget.dart';
import 'dotted_line.dart';

class SechduleConfirmPopWidget extends StatelessWidget {
  final String? pickUpAddress;
  final String? dropAddress1;
  final String? dropAddress2;
  final String? dropAddress3;
  final String? vechileImage;
  final String? vechileType;

  final String? finalAmount;
  final String? scheduleDate;

  const SechduleConfirmPopWidget(
      {super.key,
      this.pickUpAddress,
      this.dropAddress1,
      required this.dropAddress2,
      this.dropAddress3,
      this.vechileImage,
      this.finalAmount,
      this.scheduleDate,
      this.vechileType});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              flex: 1,
              child: Column(
                children: [
                  SvgPicture.asset('assets/pick_and_drop/svg_data/pickL.svg',
                      height: 20, width: 20),
                  SizedBox(
                    height: 40,
                    width: 1,
                    child: CustomPaint(
                        size: const Size(1, double.infinity),
                        painter: DashedLineVerticalPainter()),
                  ),
                  SvgPicture.asset('assets/pick_and_drop/svg_data/dropL.svg',
                      height: 20, width: 20),
                  const SizedBox(
                    height: 20,
                    width: 1,
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 10,
              child: Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Column(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CommonProximaNovaTextWidget(
                          text: 'Pickup From ',
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: ApplicationColours.blackColor,
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        SizedBox(
                          width: MediaQuery.sizeOf(context).width * 0.8,
                          child: CommonProximaNovaTextWidget(
                            maxLines: 2,
                            textOverflow: TextOverflow.ellipsis,
                            text: pickUpAddress.toString(),
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: ApplicationColours.blackColor,
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CommonProximaNovaTextWidget(
                          text: 'Drop To',
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: ApplicationColours.blackColor,
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        SizedBox(
                          width: MediaQuery.sizeOf(context).width * 0.8,
                          child: CommonProximaNovaTextWidget(
                            maxLines: 2,
                            textOverflow: TextOverflow.ellipsis,
                            text: dropAddress1.toString(),
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: ApplicationColours.blackColor,
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        Row(
          children: [
            Image.network(
              vechileImage.toString(),
              height: 24,
              width: 39.4,
            ),
            const SizedBox(
              width: 5,
            ),
            CommonProximaNovaTextWidget(
              text: vechileType.toString(),
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
            const Spacer(),
            CommonProximaNovaTextWidget(
              text: '₹${finalAmount.toString()}',
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        CustomPaint(
          painter: DottedLinePainter(),
          child: const SizedBox(
            width: double.infinity,
            height: 1,
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const CommonProximaNovaTextWidget(
              text: 'Scheduled Time:',
              color: Colors.black,
              fontWeight: FontWeight.w400,
              fontSize: 12,
            ),
            CommonProximaNovaTextWidget(
              text: scheduleDate.toString(),
              color: Colors.black,
              fontWeight: FontWeight.w400,
              fontSize: 12,
            ),
          ],
        ),
      ],
    );
  }
}
