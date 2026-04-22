import 'package:flutter/material.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';

import '../../../ride_module/ride_map/model/near_by_riders_model.dart';
import '../../../widgets/common_text_widget.dart';
import '../screens/show_vehicle_info_widget.dart';

class TripDataVehiclaWidget extends StatelessWidget {
  final List<AvailableVehicleModel> availableVehicles;
  final int selected;
  final int index;
  const TripDataVehiclaWidget(
      {super.key,
      required this.availableVehicles,
      required this.selected,
      required this.index});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Container(
        decoration: selected == index
            ? BoxDecoration(
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.circular(6))
            : BoxDecoration(
                color: const Color(0xffF6F7F6),
                borderRadius: BorderRadius.circular(6)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: ListTile(
            minLeadingWidth: 10,
            dense: true,
            contentPadding: EdgeInsets.zero,
            visualDensity: const VisualDensity(vertical: 2.0, horizontal: 0.0),
            leading: NetworkImageWidget(
              image: availableVehicles[index].vehicleImage,
              width: 55,
              height: 34,
            ),
            title: CommonProximaNovaTextWidget(
              text: availableVehicles[index].vehicleName,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            subtitle: Row(
              children: [
                Image.asset(
                  'assets/pick_and_drop/kg.png',
                  width: 10,
                  height: 10,
                ),
                CommonProximaNovaTextWidget(
                    text: ' ${availableVehicles[index].maxNumberOfPersons} KGS',
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff3A3A3A)),
                if (availableVehicles[index].estimatedTimeMinutes != '')
                  CommonProximaNovaTextWidget(
                      text:
                          ' ${availableVehicles[index].estimatedTimeMinutes} away',
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff3A3A3A))
              ],
            ),
            trailing: SizedBox(
              width: MediaQuery.sizeOf(context).width * 0.30,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CommonProximaNovaTextWidget(
                    text: '₹ ${availableVehicles[index].grandTotal} ',
                    fontSize: 15.5,
                    fontWeight: FontWeight.w600,
                  ),
                  GestureDetector(
                    onTap: () {
                      if (selected == index) {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return ShowVechicleInfoWdget(
                                fareDetails:
                                    availableVehicles[index].fareDetails);
                          },
                        );
                      }
                    },
                    child: const Icon(
                      Icons.info_outline,
                      color: Color(0xffF29D00),
                      size: 15,
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// void priceVehiclaDialog(BuildContext context, FareDetailsModel fareDetails) {
//    showGeneralDialog(
//     context: context,
//     barrierDismissible: true,
//     barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
//     barrierColor: Colors.black.withOpacity(0.5),
//     transitionDuration: const Duration(milliseconds: 200),
//     pageBuilder: (BuildContext buildContext, Animation animation,
//         Animation secondaryAnimation) {
//       return Center(
//         child: Container(
//           width: MediaQuery.of(context).size.width,
//           margin: const EdgeInsets.symmetric(horizontal: 20),
//           decoration: BoxDecoration(
//               color: Colors.white, borderRadius: BorderRadius.circular(8)),
//           child: Padding(
//             padding: const EdgeInsets.only(
//                 top: 15.0, left: 15.0, right: 15.0, bottom: 10.0),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     const Icon(
//                       Icons.info_outline,
//                       color: Colors.transparent,
//                       size: 15,
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         const CommonProximaNovaTextWidget(
//                           text: 'Total Fare',
//                           fontSize: 14,
//                           fontWeight: FontWeight.w700,
//                         ),
//                         5.pw,
//                         const Icon(
//                           Icons.info_outline,
//                           color: Color(0xffF29D00),
//                           size: 15,
//                         ),
//                       ],
//                     ),
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.pop(context);
//                       },
//                       child: const Icon(
//                         Icons.close,
//                         color: Colors.red,
//                         size: 15,
//                       ),
//                     ),
//                   ],
//                 ),
//                 PriceInfoRowWidget(
//                   title: "Base Fare Amount",
//                   price: fareDetails.basicFareAmount,
//                 ),
//                 PriceInfoRowWidget(
//                   title: "Platform Fee & Taxes",
//                   price: fareDetails.otherCharges,
//                 ),
//                 PriceInfoRowWidget(
//                   title: "Grand Total",
//                   price: fareDetails.grandTotal,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       );
//     },
//     transitionBuilder: (_, anim, __, child) {
//       Tween<Offset> tween;
//       if (anim.status == AnimationStatus.reverse) {
//         tween = Tween(begin: const Offset(-1, 0), end: Offset.zero);
//       } else {
//         tween = Tween(begin: const Offset(1, 0), end: Offset.zero);
//       }

//       return SlideTransition(
//         position: tween.animate(anim),
//         child: FadeTransition(
//           opacity: anim,
//           child: child,
//         ),
//       );
//     },
//   );
// }

class PriceInfoRowWidget extends StatelessWidget {
  final String title;
  final String price;
  const PriceInfoRowWidget(
      {super.key, required this.title, required this.price});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CommonProximaNovaTextWidget(
            text: title,
            fontSize: title == 'Total' ? 14 : 12,
            fontWeight: title == 'Total' ? FontWeight.w700 : FontWeight.w600,
            color: Colors.black,
          ),
          CommonProximaNovaTextWidget(
            text: "₹ $price",
            fontSize: title == 'Total' ? 14 : 12,
            fontWeight: title == 'Total' ? FontWeight.w700 : FontWeight.w600,
            color: Colors.black,
          )
        ],
      ),
    );
  }
}
