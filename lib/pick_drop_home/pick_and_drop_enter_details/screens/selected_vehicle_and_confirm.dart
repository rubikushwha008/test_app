import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../utility/constant/application_colours.dart';
import '../../../widgets/common_text_widget.dart';
import '../../../widgets/dotted_line_widget.dart';
import '../wedgets/dotted_line.dart';

class SelectedPickUpAddressWidget extends StatelessWidget {
  final String? pageType;
  final String? pickUpAddress;
  final String? dropOneAddress;
  final String? dropTwoAddress;
  final String? dropThreeAddress;
  final String? dropFourAddress;

  final Function()? onTapOnPickUpChange;
  final Function()? onTapOnDropOneChange;

  const SelectedPickUpAddressWidget(
      {super.key,
      this.pageType,
      this.pickUpAddress,
      this.dropOneAddress,
      this.dropTwoAddress,
      this.dropThreeAddress,
      this.dropFourAddress,
      this.onTapOnPickUpChange,
      this.onTapOnDropOneChange});

  @override
  Widget build(BuildContext context) {
    return Row(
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
              dropTwoAddress == 'default_droop_two'
                  ? const SizedBox(
                      height: 0,
                      width: 0,
                    )
                  : SizedBox(
                      height: 40,
                      width: 1,
                      child: CustomPaint(
                          size: const Size(1, double.infinity),
                          painter: DashedLineVerticalPainter()),
                    ),
              dropTwoAddress == 'default_droop_two'
                  ? const SizedBox(
                      height: 0,
                      width: 0,
                    )
                  : SvgPicture.asset('assets/pick_and_drop/svg_data/dropL.svg',
                      height: 20, width: 20),
              dropThreeAddress == 'default_droop_three'
                  ? const SizedBox(
                      height: 0,
                      width: 0,
                    )
                  : SizedBox(
                      height: 40,
                      width: 1,
                      child: CustomPaint(
                          size: const Size(1, double.infinity),
                          painter: DashedLineVerticalPainter()),
                    ),
              dropThreeAddress == 'default_droop_three'
                  ? const SizedBox(
                      height: 0,
                      width: 0,
                    )
                  : SvgPicture.asset('assets/pick_and_drop/svg_data/dropL.svg',
                      height: 20, width: 20),
              dropFourAddress == 'default_droop_four'
                  ? const SizedBox(
                      height: 0,
                      width: 0,
                    )
                  : SizedBox(
                      height: 40,
                      width: 1,
                      child: CustomPaint(
                          size: const Size(1, double.infinity),
                          painter: DashedLineVerticalPainter()),
                    ),
              dropFourAddress == 'default_droop_four'
                  ? const SizedBox(
                      height: 0,
                      width: 0,
                    )
                  : SvgPicture.asset('assets/pick_and_drop/svg_data/dropL.svg',
                      height: 20, width: 20),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const CommonProximaNovaTextWidget(
                          text: 'Pickup From ',
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: ApplicationColours.blackColor,
                        ),
                        if (pageType != 'confirm')
                          InkWell(
                            onTap: onTapOnPickUpChange,
                            child: const CommonProximaNovaTextWidget(
                              text: 'Change',
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: ApplicationColours.editChangeButtonColor,
                            ),
                          ),
                      ],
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
                    CustomPaint(
                      painter: DottedLinePainter(),
                      child: const SizedBox(
                        width: double.infinity,
                        height: 1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 5,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const CommonProximaNovaTextWidget(
                          text: 'Drop 1',
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: ApplicationColours.blackColor,
                        ),
                        InkWell(
                          onTap: onTapOnDropOneChange,
                          child: const CommonProximaNovaTextWidget(
                            text: 'Change',
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: ApplicationColours.editChangeButtonColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width * 0.8,
                      child: CommonProximaNovaTextWidget(
                        maxLines: 2,
                        textOverflow: TextOverflow.ellipsis,
                        text: dropOneAddress.toString(),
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
                dropTwoAddress == 'default_droop_two'
                    ? const SizedBox(
                        height: 0,
                        width: 0,
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const CommonProximaNovaTextWidget(
                                text: 'Drop 2',
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: ApplicationColours.blackColor,
                              ),
                              InkWell(
                                onTap: onTapOnDropOneChange,
                                child: const CommonProximaNovaTextWidget(
                                  text: 'Change',
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color:
                                      ApplicationColours.editChangeButtonColor,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          SizedBox(
                            width: MediaQuery.sizeOf(context).width * 0.8,
                            child: CommonProximaNovaTextWidget(
                              maxLines: 2,
                              textOverflow: TextOverflow.ellipsis,
                              text: dropTwoAddress.toString(),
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
                SizedBox(
                  height: dropTwoAddress == 'default_droop_two' ? 0 : 5,
                ),
                dropThreeAddress == 'default_droop_three'
                    ? const SizedBox(
                        height: 0,
                        width: 0,
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const CommonProximaNovaTextWidget(
                                text: 'Drop 3',
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: ApplicationColours.blackColor,
                              ),
                              InkWell(
                                onTap: onTapOnDropOneChange,
                                child: const CommonProximaNovaTextWidget(
                                  text: 'Change',
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color:
                                      ApplicationColours.editChangeButtonColor,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          SizedBox(
                            width: MediaQuery.sizeOf(context).width * 0.8,
                            child: CommonProximaNovaTextWidget(
                              maxLines: 2,
                              textOverflow: TextOverflow.ellipsis,
                              text: dropThreeAddress.toString(),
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
                SizedBox(
                  height: dropThreeAddress == 'default_droop_three' ? 0 : 5,
                ),
                dropFourAddress == 'default_droop_four'
                    ? const SizedBox(
                        height: 0,
                        width: 0,
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const CommonProximaNovaTextWidget(
                                text: 'Drop 4',
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: ApplicationColours.blackColor,
                              ),
                              InkWell(
                                onTap: onTapOnDropOneChange,
                                child: const CommonProximaNovaTextWidget(
                                  text: 'Change',
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color:
                                      ApplicationColours.editChangeButtonColor,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          SizedBox(
                            width: MediaQuery.sizeOf(context).width * 0.8,
                            child: CommonProximaNovaTextWidget(
                              maxLines: 2,
                              textOverflow: TextOverflow.ellipsis,
                              text: dropFourAddress.toString(),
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
    );
  }
}
