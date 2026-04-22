import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:willcartfood/main_home/food_module/apply_coupon/logic/ApplyCoupon/ApplyCoupon_cubit.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';

import '../../../../widgets/theme_spinner.dart';
import '../logic/couponAcailibility/coupon_availibility_check_cubit.dart';

class ApplyCoupon extends StatefulWidget {
  const ApplyCoupon({super.key});

  @override
  State<ApplyCoupon> createState() => _ApplyCouponState();
}

class _ApplyCouponState extends State<ApplyCoupon> {
  TextEditingController applyCoupon = TextEditingController();
  late ApplyCouponCubit applyCouponCubit;
  @override
  void initState() {
    // TODO: implement initState
    applyCouponCubit = ApplyCouponCubit();
    applyCouponCubit.fetchRepository();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ApplicationColours.whiteColor,
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        shape: const OutlineInputBorder(
            borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25)),
            borderSide: BorderSide.none),
        toolbarHeight: 60,
        backgroundColor: ApplicationColours.mainColor,
        leadingWidth: 0,
        title: Row(
          children: [
            InkWell(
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
            12.pw,
            const Text(
              'Apply Coupon',
              style: TextStyle(
                color: ApplicationColours.whiteColor,
                fontSize: 17,
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              12.ph,
              Text(
                'More Offers',
                style: TextStyle(
                  color: ApplicationColours.headingColor,
                  fontSize: 14,
                  fontFamily: 'Manrope',
                  fontWeight: FontWeight.w700,
                ),
              ),
              6.ph,
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: TextFormField(
                  controller:
                      applyCoupon, // make sure this controller is defined
                  decoration: InputDecoration(
                    labelText: 'Enter Coupon Code',
                    labelStyle: const TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                    suffixIcon: BlocConsumer<CouponAvailibilityCheckCubit,
                        CouponAvailibilityCheckState>(
                      listener: (context, state) {
                        FocusScope.of(context).unfocus();
                        if (state is CouponAvailibilityCheckLoadedState) {
                          print("coupon check loaded state emited");

                          Navigator.pop(context, [true, applyCoupon.text]);
                          Fluttertoast.showToast(
                              msg: "${state.message}",
                              backgroundColor: Colors.green,
                              fontSize: 12,
                              gravity: ToastGravity.BOTTOM,
                              textColor: Colors.white);
                          // FlutterToast.show(
                          //     context, state.message);
                          // if (applyCoupon
                          //     .text.isNotEmpty) {

                          // } else {
                          //   Navigator.pop(context,
                          //       [false, 'remove']);
                          // }
                        } else if (state is CouponAvailibilityCheckErrorState) {
                          // Navigator.pop(
                          //     context, [false, 'remove']);
                          Fluttertoast.showToast(
                              msg: "${state.error}",
                              backgroundColor: Colors.red,
                              fontSize: 12,
                              gravity: ToastGravity.BOTTOM,
                              textColor: Colors.white);

                          // FlutterToast.show(
                          //     context, state.error);
                        }
                        // TODO: implement listener
                      },
                      builder: (context, state) {
                        return IconButton(
                          icon: state is CouponAvailibilityCheckLoadingState
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child:
                                      CircularProgressIndicator(strokeWidth: 2),
                                )
                              : Icon(Icons.check,
                                  color: ApplicationColours.mainColor),
                          onPressed: () {
                            if (applyCoupon.text.trim().isNotEmpty &&
                                state is! CouponAvailibilityCheckLoadingState) {
                              context
                                  .read<CouponAvailibilityCheckCubit>()
                                  .fetchRepository(
                                      couponcode: applyCoupon.text.trim());
                            }
                          },
                        );
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              BlocProvider(
                create: (context) => applyCouponCubit,
                child: BlocBuilder<ApplyCouponCubit, ApplyCouponState>(
                  builder: (context, state) {
                    if (state is ApplyCouponLoadedState) {
                      return state.applyCouponModel.data.isEmpty
                          ? SizedBox(
                              height: MediaQuery.of(context).size.height * 0.5,
                              child: const Center(
                                child: CommonProximaNovaTextWidget(
                                  text: "No Coupons Found!",
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                              ),
                            )
                          : ListView.builder(
                              itemCount: state.applyCouponModel.data.length,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                final applyCouponData =
                                    state.applyCouponModel.data[index];
                                ValueNotifier<bool> itemValueListenable =
                                    ValueNotifier<bool>(false);
                                return Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 6),
                                  child: InkWell(
                                    overlayColor:
                                        MaterialStateColor.resolveWith(
                                            (states) => Colors.transparent),
                                    onTap: () {
                                      //  applyCoupon.text = applyCouponData.couponCode;
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      // height: 100,
                                      padding: EdgeInsets.all(15.0),
                                      decoration: ShapeDecoration(
                                        color: ApplicationColours.whiteColor,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(7)),
                                        shadows: const [
                                          BoxShadow(
                                            color:
                                                ApplicationColours.shadowColor,
                                            blurRadius: 4,
                                            offset: Offset(0, 0),
                                            spreadRadius: 0,
                                          )
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 26,
                                            width: 26,
                                            decoration: BoxDecoration(
                                              image: DecorationImage(
                                                image: NetworkImage(
                                                    applyCouponData
                                                        .promotionImage),
                                              ),
                                            ),
                                          ),
                                          7.pw,
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  width: 180,
                                                  child: Text(
                                                    applyCouponData.title,
                                                    style: TextStyle(
                                                      color: ApplicationColours
                                                          .headingColor,
                                                      fontSize: 15,
                                                      fontFamily: 'Manrope',
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 180,
                                                  child: Text(
                                                    applyCouponData.description,
                                                    style: const TextStyle(
                                                      color: Color(0xFF646464),
                                                      fontSize: 10,
                                                      fontFamily: 'Manrope',
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                ),
                                                // SizedBox(
                                                //   width: 180,
                                                //   child: Text(
                                                //     "Minimum: ₹ ${applyCouponData.minimumToApplyDiscount}",
                                                //     style: const TextStyle(
                                                //       color: Color(0xFF646464),
                                                //       fontSize: 13,
                                                //       fontFamily: 'Manrope',
                                                //       fontWeight: FontWeight.w400,
                                                //     ),
                                                //   ),
                                                // ),
                                                // SizedBox(
                                                //   width: 180,
                                                //   child: Text(
                                                //     "Validity: ${applyCouponData.displayEndDate}",
                                                //     style: const TextStyle(
                                                //       color: Color(0xFF646464),
                                                //       fontSize: 13,
                                                //       fontFamily: 'Manrope',
                                                //       fontWeight: FontWeight.w400,
                                                //     ),
                                                //   ),
                                                // )
                                              ],
                                            ),
                                          ),
                                          // Image.asset('name'),

                                          BlocProvider(
                                              create: (context) =>
                                                  CouponAvailibilityCheckCubit(
                                                      couponcode: ""),
                                              child: BlocConsumer<
                                                  CouponAvailibilityCheckCubit,
                                                  CouponAvailibilityCheckState>(
                                                listener: (context, state) {
                                                  if (state
                                                      is CouponAvailibilityCheckLoadedState) {
                                                    print(
                                                        "coupon check loaded state emited");
                                                    applyCoupon.text =
                                                        applyCouponData
                                                            .couponCode;
                                                    Navigator.pop(context, [
                                                      true,
                                                      applyCoupon.text
                                                    ]);
                                                    Fluttertoast.showToast(
                                                        msg: "${state.message}",
                                                        backgroundColor:
                                                            Colors.green,
                                                        fontSize: 12,
                                                        gravity:
                                                            ToastGravity.BOTTOM,
                                                        textColor:
                                                            Colors.white);
                                                    // FlutterToast.show(
                                                    //     context, state.message);
                                                    // if (applyCoupon
                                                    //     .text.isNotEmpty) {

                                                    // } else {
                                                    //   Navigator.pop(context,
                                                    //       [false, 'remove']);
                                                    // }
                                                  } else if (state
                                                      is CouponAvailibilityCheckErrorState) {
                                                    // Navigator.pop(
                                                    //     context, [false, 'remove']);
                                                    Fluttertoast.showToast(
                                                        msg: "${state.error}",
                                                        backgroundColor:
                                                            Colors.red,
                                                        fontSize: 12,
                                                        gravity:
                                                            ToastGravity.BOTTOM,
                                                        textColor:
                                                            Colors.white);

                                                    // FlutterToast.show(
                                                    //     context, state.error);
                                                  }
                                                  // TODO: implement listener
                                                },
                                                builder: (context, state) {
                                                  return BlocBuilder<
                                                      CouponAvailibilityCheckCubit,
                                                      CouponAvailibilityCheckState>(
                                                    builder: (context, state) {
                                                      return InkWell(
                                                        onTap: () {
                                                          print(state);
                                                          if (state
                                                              is! CouponAvailibilityCheckLoadingState) {
                                                            context
                                                                .read<
                                                                    CouponAvailibilityCheckCubit>()
                                                                .fetchRepository(
                                                                    couponcode:
                                                                        applyCouponData
                                                                            .couponCode);
                                                          }
                                                        },
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(8.0),
                                                          child: state
                                                                  is CouponAvailibilityCheckLoadingState
                                                              ? const ThemeSpinner(
                                                                  size: 20)
                                                              : Text(
                                                                  'APPLY',
                                                                  style: TextStyle(
                                                                      color: ApplicationColours
                                                                          .mainColor,
                                                                      fontSize:
                                                                          12,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600),
                                                                ),
                                                        ),
                                                      );
                                                    },
                                                  );
                                                },
                                              ))
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                    } else {
                      return ListView.builder(
                        itemCount: 7,
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Container(
                              width: double.infinity,
                              height: 56,
                              decoration: ShapeDecoration(
                                color: ApplicationColours.whiteColor,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(7)),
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
                                  15.pw,
                                  buildSimmer1(
                                      width: 20,
                                      height: 20,
                                      radius: const BorderRadius.all(
                                          Radius.circular(5))),
                                  12.pw,
                                  buildSimmer1(
                                      height: 26,
                                      width: 26,
                                      radius: const BorderRadius.all(
                                          Radius.circular(5))),
                                  7.pw,
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      12.ph,
                                      buildSimmer1(
                                          height: 19,
                                          width: 81,
                                          radius: const BorderRadius.all(
                                              Radius.circular(5))),
                                      2.ph,
                                      buildSimmer1(
                                          height: 10,
                                          width: 81,
                                          radius: const BorderRadius.all(
                                              Radius.circular(9))),
                                    ],
                                  )
                                  // Image.asset('name'),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  List<Object?> get props => [];
}
