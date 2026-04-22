import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

import '../../../../../widgets/theme_elevated_button.dart';
import '../../../../../widgets/theme_text_field.dart';
import '../../../ride_module/ride_map/model/near_by_riders_model.dart';
import '../../../ride_module/ride_map/model/ride_coupon_model.dart';
import '../../../utility/constant/application_colours.dart';
import '../../../widgets/common_text_widget.dart';
import '../../../widgets/theme_spinner.dart';
import '../../../widgets/theme_toaste.dart';
import '../logic/pick_drop_details/coupons/cubit/featch_pick_up_coupons_cubit.dart';
import '../models/near_by_riders_model.dart';

class PickUpCouponSheet extends StatelessWidget {
  final String fareTotalAmount;
  AvailableVehicleModel? availableVehicleModel;

  PickUpCouponSheet({
    super.key,
    required this.fareTotalAmount,
    this.availableVehicleModel,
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
            child:
                BlocBuilder<FeatchPickUpCouponsCubit, FeatchPickUpCouponsState>(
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
                            ThemeTextFormField(
                              hint: "Enter Promocode",
                              controller: rideCouponController,
                              hintStyle: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black),
                              suffixIcon: InkWell(
                                onTap: () async {
                                  if (rideCouponController.text.isNotEmpty) {
                                    await context
                                        .read<FeatchPickUpCouponsCubit>()
                                        .applyCoupon(rideCouponController.text,
                                            '', fareTotalAmount);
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
                            itemCount: couponState.pickCouponsList.length,
                            itemBuilder: (context, index) {
                              return PickCouponDataWidget(
                                  data: couponState.pickCouponsList[index],
                                  fareAmount: fareTotalAmount);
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

class PickCouponDataWidget extends StatefulWidget {
  final RideCouponModel data;
  final String fareAmount;
  const PickCouponDataWidget(
      {super.key, required this.data, required this.fareAmount});

  @override
  State<PickCouponDataWidget> createState() => _PickCouponDataWidgetState();
}

class _PickCouponDataWidgetState extends State<PickCouponDataWidget> {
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
        child: BlocConsumer<FeatchPickUpCouponsCubit, FeatchPickUpCouponsState>(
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
            return ListTile(
              minLeadingWidth: 20,
              minVerticalPadding: 5,
              dense: true,
              visualDensity: const VisualDensity(vertical: -2, horizontal: 0.0),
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
                                .read<FeatchPickUpCouponsCubit>()
                                .applyCoupon('', '', widget.fareAmount);
                          } else {
                            await context
                                .read<FeatchPickUpCouponsCubit>()
                                .applyCoupon(widget.data.couponCode,
                                    widget.data.id, widget.fareAmount);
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
        ),
      ),
    );
  }
}
