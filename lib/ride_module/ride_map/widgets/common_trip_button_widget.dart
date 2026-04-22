import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/phone_number_widget.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';
import 'package:willcartfood/widgets/theme_text_field.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

import '../cubit/ride_coupons_cubit.dart';
import '../cubit/ride_map_cubit.dart';
import '../model/ride_coupon_model.dart';

class CommonTripButtonWidget extends StatelessWidget {
  final String title;

  final String? type;
  final String image;
  final Function() onTap;
  final String? selected;
  const CommonTripButtonWidget(
      {super.key,
      required this.title,
      this.type,
      required this.image,
      required this.onTap,
      this.selected = ''});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
          width: MediaQuery.sizeOf(context).width * 0.45,
          margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 15),
          padding: EdgeInsets.symmetric(
              vertical: type == 'Coupons' ? 11 : 8, horizontal: 15),
          decoration: selected == title
              ? BoxDecoration(
                  border: Border.all(color: Colors.black),
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8))
              : BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(8.0), // Same as Card's shape
                  color: Colors.white,
                  boxShadow: const [
                    BoxShadow(
                      color: ApplicationColours.shadowColor,
                      blurRadius: 4,
                      offset: Offset(0, 0),
                      spreadRadius: 0,
                    )
                  ],
                ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                image,
                width: 18,
                height: 18,
              ),
              5.pw,
              CommonProximaNovaTextWidget(
                text: '${title[0].toUpperCase()}${title.substring(1)}',
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
              if (title == 'Ride for Myself') 3.pw,
              if (title == 'Ride for Myself')
                const Icon(Icons.keyboard_arrow_down)
            ],
          )),
    );
  }
}

class ForWhomSheet extends StatelessWidget {
  const ForWhomSheet({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RideMapCubit, RideMapState>(
      builder: (context, state) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.0),
              topRight: Radius.circular(16.0),
            ),
          ),
          child: Padding(
            padding:
                const EdgeInsets.symmetric(vertical: 15.0, horizontal: 8.0),
            child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const CommonProximaNovaTextWidget(
                    text: "For Whom",
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  Row(
                    children: [
                      CommonTripButtonWidget(
                        image: 'assets/taxi_user/human.png',
                        title: 'myself',
                        onTap: () {
                          context
                              .read<RideMapCubit>()
                              .setForWhom('myself', '', '');
                        },
                        selected: state.forWhom,
                      ),
                      CommonTripButtonWidget(
                        image: 'assets/taxi_user/someone.png',
                        title: 'someone',
                        onTap: () {
                          context
                              .read<RideMapCubit>()
                              .setForWhom('someone', '', '');
                        },
                        selected: state.forWhom,
                      )
                    ],
                  ),
                  const Divider(),
                  Row(
                    children: [
                      Expanded(
                          child: ThemeElevatedButton(
                        buttonName: "Skip",
                        backgroundColor: const Color(0xffD9D9D9),
                        foregroundColor: Colors.black,
                        height: 42,
                        onPressed: () {
                          context
                              .read<RideMapCubit>()
                              .setForWhom("myself", '', '');
                          Navigator.pop(context);
                        },
                      )),
                      10.pw,
                      Expanded(
                          child: ThemeElevatedButton(
                        buttonName: "Continue",
                        height: 42,
                        onPressed: () {
                          if (state.forWhom == 'someone') {
                            Navigator.pop(context);
                            showModalBottomSheet(
                              context: context,
                              isDismissible: false,
                              isScrollControlled: true,
                              enableDrag: false,
                              backgroundColor: Colors.transparent,
                              builder: (BuildContext context) {
                                return SafeArea(
                                  bottom: true,
                                  child: StatefulBuilder(
                                      builder: (context, myState) {
                                    return const ForSomeoneSheet();
                                  }),
                                );
                              },
                            );
                          } else {
                            Navigator.pop(context);
                          }
                        },
                      ))
                    ],
                  )
                ]),
          ),
        );
      },
    );
  }
}

class CouponSheet extends StatelessWidget {
  const CouponSheet({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    final TextEditingController rideCouponController = TextEditingController();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.0),
                topRight: Radius.circular(16.0),
              ),
            ),
            child: BlocBuilder<RideCouponsCubit, RideCouponsState>(
              builder: (context, couponState) {
                return Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      10.ph,
                      Align(
                        alignment: Alignment.topCenter,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 0, bottom: 10),
                          child: Container(
                            height: 6,
                            width: 65,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: const Color(0xffD9D9D9)),
                          ),
                        ),
                      ),
                      const Center(
                        child: CommonProximaNovaTextWidget(
                          text: "Apply Offers",
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      15.ph,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            BlocBuilder<RideMapCubit, RideMapState>(
                              builder: (context, rideMapState) {
                                return ThemeTextFormField(
                                  hint: "Enter Promocode",
                                  controller: rideCouponController,
                                  hintStyle: const TextStyle(
                                      fontFamily:
                                          ApplicationFont.proximaNovaFontFamily,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black),
                                  suffixIcon: InkWell(
                                    onTap: () async {
                                      if (rideCouponController
                                          .text.isNotEmpty) {
                                        await context
                                            .read<RideCouponsCubit>()
                                            .setCouponCode(
                                                rideCouponController.text,
                                                '',
                                                rideMapState);
                                      } else {
                                        ThemeToast.errorToast(
                                            "Enter Valid Coupon Code");
                                      }
                                    },
                                    child: const Padding(
                                      padding: EdgeInsets.only(top: 15.0),
                                      child: CommonProximaNovaTextWidget(
                                          text: "APPLY",
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xff696969)),
                                    ),
                                  ),
                                );
                              },
                            ),
                            10.ph,
                            const CommonProximaNovaTextWidget(
                                text: "More Offers",
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff494949)),
                          ],
                        ),
                      ),
                      SizedBox(
                        // height: MediaQuery.sizeOf(context).height * 0.4,
                        child: ListView.builder(
                            physics: const BouncingScrollPhysics(),
                            shrinkWrap: true,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            itemCount: couponState.rideCouponsList.length,
                            itemBuilder: (context, index) {
                              return CouponDataWidget(
                                data: couponState.rideCouponsList[index],
                              );
                            }),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12.0, vertical: 10),
                        child: Row(
                          children: [
                            Expanded(
                                child: ThemeElevatedButton(
                              buttonName: "Skip",
                              backgroundColor: const Color(0xffD9D9D9),
                              foregroundColor: Colors.black,
                              height: 42,
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            )),
                            10.pw,
                            Expanded(
                                child: ThemeElevatedButton(
                              buttonName: "Continue",
                              height: 42,
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ))
                          ],
                        ),
                      )
                    ]);
              },
            ),
          ),
        ),
      ],
    );
  }
}

class CouponDataWidget extends StatefulWidget {
  final RideCouponModel data;
  const CouponDataWidget({
    super.key,
    required this.data,
  });

  @override
  State<CouponDataWidget> createState() => _CouponDataWidgetState();
}

class _CouponDataWidgetState extends State<CouponDataWidget> {
  bool _showSpinner = false;
  bool _isNavigating = false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0), // Same as Card's shape
          color: Colors.white,
          boxShadow: const [
            BoxShadow(
              color: ApplicationColours.shadowColor,
              blurRadius: 4,
              offset: Offset(0, 0),
              spreadRadius: 0,
            )
          ],
        ),
        child: BlocConsumer<RideCouponsCubit, RideCouponsState>(
          listener: (context, couponState) {
            if (!_isNavigating && couponState.applyCouponLoader == false) {
              // Set flag to indicate navigation
              setState(() {
                _isNavigating = true;
              });
              Navigator.maybePop(context);
            }
          },
          builder: (context, couponState) {
            return BlocBuilder<RideMapCubit, RideMapState>(
              builder: (context, rideMapState) {
                return ListTile(
                  minLeadingWidth: 20,
                  minVerticalPadding: 5,
                  dense: true,
                  visualDensity:
                      const VisualDensity(vertical: -2, horizontal: 0.0),
                  contentPadding: const EdgeInsets.all(0),
                  leading: Image.asset(
                    'assets/images/discount.png',
                    height: 26,
                    width: 26,
                  ),
                  title: CommonProximaNovaTextWidget(
                    text: widget.data.couponCode,
                    fontSize: 15, // Decrease the font size for the title
                    fontWeight: FontWeight.w700,
                  ),
                  subtitle: CommonProximaNovaTextWidget(
                    text: widget.data.title,
                    fontSize: 10, // Decrease the font size for the subtitle
                    fontWeight: FontWeight.w400,
                  ),
                  trailing: SizedBox(
                    width: 50,
                    child: _showSpinner
                        ? const ThemeSpinner(size: 30)
                        : InkWell(
                            onTap: () async {
                              setState(() {
                                _showSpinner = true;
                              });
                              if (widget.data.couponCode ==
                                  couponState.appliedCouponCode) {
                                await context
                                    .read<RideCouponsCubit>()
                                    .setCouponCode('', '', rideMapState);
                              } else {
                                await context
                                    .read<RideCouponsCubit>()
                                    .setCouponCode(widget.data.couponCode,
                                        widget.data.id, rideMapState);
                              }
                              setState(() {
                                _showSpinner = false;
                              });
                            },
                            child: CommonProximaNovaTextWidget(
                              text: widget.data.couponCode ==
                                      couponState.appliedCouponCode
                                  ? "REMOVE"
                                  : "APPLY",
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class ForSomeoneSheet extends StatelessWidget {
  const ForSomeoneSheet({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16.0),
            topRight: Radius.circular(16.0),
          ),
        ),
        child: BlocBuilder<RideMapCubit, RideMapState>(
          builder: (context, state) {
            return Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  10.ph,
                  Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 0, bottom: 10),
                      child: Container(
                        height: 6,
                        width: 65,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color(0xffD9D9D9)),
                      ),
                    ),
                  ),
                  const Center(
                    child: CommonProximaNovaTextWidget(
                      text: "For Someone",
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  15.ph,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonTextFieldAuthentication(
                          isObscureText: false,
                          isPassword: false,
                          hintText: "Name",
                          controller: state.forWhomName!,
                          keyboardPopType: TextInputType.name,
                          typeOfRed: <TextInputFormatter>[
                            FilteringTextInputFormatter.deny(
                                RegExp("['0-9''-@#%&*^(_)()_+']")),
                          ],
                        ),
                        10.ph,
                        CommonTextFieldAuthentication(
                          isObscureText: false,
                          isPassword: false,
                          hintText: "Mobile Number",
                          typeOfRed: [
                            LengthLimitingTextInputFormatter(10),
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9]'),
                            ),
                            FilteringTextInputFormatter.deny(
                              RegExp(
                                  r'^0+'), //users can't type 0 at 1st position
                            ),
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          keyboardPopType: TextInputType.phone,
                          controller: state.forWhomMobile!,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12.0, vertical: 10),
                    child: Row(
                      children: [
                        Expanded(
                            child: ThemeElevatedButton(
                          buttonName: "Skip",
                          backgroundColor: const Color(0xffD9D9D9),
                          foregroundColor: Colors.black,
                          height: 42,
                          onPressed: () {
                            if (state.forWhomName != null &&
                                state.forWhomName!.text != '' &&
                                state.forWhomName!.text.isNotEmpty &&
                                state.forWhomMobile != null &&
                                state.forWhomMobile!.text != '' &&
                                state.forWhomMobile!.text.isNotEmpty) {
                              context.read<RideMapCubit>().setForWhom(
                                  'someone',
                                  state.forWhomName!.text,
                                  state.forWhomMobile!.text);
                              Navigator.pop(context);
                            } else {
                              context
                                  .read<RideMapCubit>()
                                  .setForWhom('myself', '', '');
                              Navigator.pop(context);
                            }
                          },
                        )),
                        10.pw,
                        Expanded(
                            child: ThemeElevatedButton(
                          buttonName: "Submit",
                          height: 42,
                          onPressed: () {
                            if (state.forWhomName != null &&
                                state.forWhomName!.text != '' &&
                                state.forWhomName!.text.isNotEmpty &&
                                state.forWhomMobile != null &&
                                state.forWhomMobile!.text != '' &&
                                state.forWhomMobile!.text.isNotEmpty) {
                              context.read<RideMapCubit>().setForWhom(
                                  'someone',
                                  state.forWhomName!.text,
                                  state.forWhomMobile!.text);
                              Navigator.pop(context);
                            } else {
                              ThemeToast.errorToast("Please enter information");
                            }
                          },
                        ))
                      ],
                    ),
                  )
                ]);
          },
        ),
      ),
    );
  }
}
