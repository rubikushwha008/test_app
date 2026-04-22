import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import '../../../../../widgets/theme_toaste.dart';
import '../../../utility/constant/application_colours.dart';
import '../../../widgets/common_text_widget.dart';
import '../../../widgets/theme_elevated_button.dart';
import '../../../widgets/theme_text_field.dart';
import '../logic/pick_drop_details/cubit/pick_and_drop_details_cubit.dart';
import '../logic/pick_drop_details/payment_method/cubit/payment_method_cubit.dart';

class ForPickDateTimeSheet extends StatelessWidget {
  final void Function()? onTapDate;
  final void Function()? onTapTime;
  final void Function()? onTapOnClose;

  const ForPickDateTimeSheet({
    super.key,
    this.onTapDate,
    this.onTapTime,
    this.onTapOnClose,
  });
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PickAndDropDetailsCubit, PickAndDropDetailsState>(
      builder: (context, pickAndDropDetailsState) {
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
            child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  10.ph,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(
                        height: 15,
                        width: 15,
                      ),
                      const Center(
                        child: CommonProximaNovaTextWidget(
                          text: "Set Pickup Time",
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      InkWell(
                        onTap: onTapOnClose,
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x19000000),
                                blurRadius: 3,
                                offset: Offset(0, 0),
                                spreadRadius: 1,
                              )
                            ],
                          ),
                          height: 30,
                          width: 30,
                          child: const Icon(
                            Icons.close,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                  15.ph,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ThemeTextFormField(
                          hint: "Select Date",
                          controller: pickAndDropDetailsState.dateController,
                          readOnly: true,
                          onTap: onTapDate,
                          hintStyle: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black),
                          suffixIcon: Padding(
                            padding: const EdgeInsets.only(
                                right: 8, top: 12, bottom: 12),
                            child: Image.asset(
                              'assets/pick_and_drop/calendar.png',
                              height: 15,
                              width: 18,
                            ),
                          ),
                        ),
                        10.ph,
                        ThemeTextFormField(
                          hint: "Select Time",
                          readOnly: true,
                          onTap: onTapTime,
                          controller: pickAndDropDetailsState.timeController,
                          hintStyle: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black),
                          suffixIcon: Padding(
                            padding: const EdgeInsets.only(
                                right: 8, top: 12, bottom: 12),
                            child: Image.asset(
                              'assets/pick_and_drop/clock.png',
                              height: 15,
                              width: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12.0, vertical: 10),
                    child: ThemeElevatedButton(
                      buttonName: "Set Timer",
                      height: 42,
                      onPressed: () {
                        if (pickAndDropDetailsState.dateController != null &&
                            pickAndDropDetailsState.timeController != null) {
                          print(pickAndDropDetailsState.dateController!.text
                              .trim());
                          print(pickAndDropDetailsState.timeController!.text
                              .trim());
                          context
                              .read<PickAndDropDetailsCubit>()
                              .setFutureTrip(true);
                          Navigator.pop(context);
                        }
                      },
                    ),
                  )
                ]),
          ),
        );
      },
    );
  }
}

// ignore: must_be_immutable
class SelectPaymentMethod extends StatelessWidget {
  final void Function()? onTapOnClose;
  String walletAmount;

  SelectPaymentMethod(
      {super.key, this.onTapOnClose, required this.walletAmount});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PickUpDropPaymentMethodCubit,
        PickUpDropPaymentMethodState>(
      builder: (context, paymentMethodCubit) {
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
            child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  10.ph,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(
                        height: 15,
                        width: 15,
                      ),
                      const Center(
                        child: CommonProximaNovaTextWidget(
                          text: "Set Your Payment Mode",
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      InkWell(
                        onTap: onTapOnClose,
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x19000000),
                                blurRadius: 3,
                                offset: Offset(0, 0),
                                spreadRadius: 1,
                              )
                            ],
                          ),
                          height: 30,
                          width: 30,
                          child: const Icon(
                            Icons.close,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                  15.ph,
                  Row(
                    children: [
                      Radio(
                        value: 'ONLINE',
                        groupValue: paymentMethodCubit.paymentMothodType,
                        onChanged: (value) {
                          context
                              .read<PickUpDropPaymentMethodCubit>()
                              .updatePaymentMethod('ONLINE');
                        },
                      ),
                      const CommonProximaNovaTextWidget(
                        text: 'ONLINE',
                        color: ApplicationColours.blackColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Radio(
                        value: 'Wallet',
                        groupValue: paymentMethodCubit.paymentMothodType,
                        onChanged: (value) {
                          if (double.parse(
                                  walletAmount.toString().replaceAll(',', '')) >
                              0) {
                            context
                                .read<PickUpDropPaymentMethodCubit>()
                                .updatePaymentMethod('Wallet');
                          } else {
                            context
                                .read<PickUpDropPaymentMethodCubit>()
                                .updatePaymentMethod('ONLINE');
                            ThemeToast.errorToast(
                                "Your wallet didn't have sufficient amount !");
                          }
                        },
                      ),
                      const CommonProximaNovaTextWidget(
                        text: 'WALLET',
                        color: ApplicationColours.blackColor,
                        fontWeight: FontWeight.w700,
                      ),
                      const Spacer(),
                      CommonProximaNovaTextWidget(
                        text: '₹ $walletAmount',
                        color: ApplicationColours.blackColor,
                        fontWeight: FontWeight.w700,
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                    ],
                  ),
                  const Row(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12.0, vertical: 10),
                    child: ThemeElevatedButton(
                      buttonName: "Set Payment Mode",
                      height: 42,
                      onPressed: () {
                        Navigator.pop(context);
                        if (paymentMethodCubit.paymentMothodType == "Wallet") {
                          if (double.parse(walletAmount
                                  .toString()
                                  .replaceAll(',', '')) ==
                              0) {
                            context
                                .read<PickUpDropPaymentMethodCubit>()
                                .updatePaymentMethod('ONLINE');
                            ThemeToast.errorToast(
                                "Your wallet didn't have sufficient amount !");
                          }
                        }
                      },
                    ),
                  ),
                ]),
          ),
        );
      },
    );
  }
}
