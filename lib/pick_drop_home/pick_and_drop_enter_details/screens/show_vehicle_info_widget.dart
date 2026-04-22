import 'package:flutter/material.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

import '../../../ride_module/ride_map/model/near_by_riders_model.dart';
import '../../../widgets/common_text_widget.dart';
import '../wedgets/choose_vehicle_widget.dart';

class ShowVechicleInfoWdget extends StatelessWidget {
  final FareDetailsModel? fareDetails;
  const ShowVechicleInfoWdget({super.key, this.fareDetails});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.info_outline,
                    color: Colors.transparent,
                    size: 15,
                  ),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CommonProximaNovaTextWidget(
                        text: 'Total Fare',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(
                      Icons.close,
                      color: Colors.red,
                      size: 15,
                    ),
                  ),
                ],
              ),
              8.ph,
              PriceInfoRowWidget(
                title: "Base Fare Amount",
                price: fareDetails!.basicFareAmount,
              ),
              PriceInfoRowWidget(
                title: "Platform Fee & Taxes",
                price: fareDetails!.otherCharges,
              ),
              8.ph,
              const Divider(height: 5, color: Color(0xffB5B5B5)),
              PriceInfoRowWidget(
                title: "Total",
                price: fareDetails!.grandTotal,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
