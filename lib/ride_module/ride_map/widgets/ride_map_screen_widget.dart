import 'package:flutter/material.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import '../../../main_home/food_module/common_food/Widgets/network_image.dart';
import '../../../pick_drop_home/pick_and_drop_enter_details/screens/show_vehicle_info_widget.dart';
import '../model/near_by_riders_model.dart';

class TripDataWidget extends StatelessWidget {
  final AvailableVehicleModel data;
  final String selected;
  final String index;
  const TripDataWidget(
      {super.key,
      required this.data,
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
            visualDensity: VisualDensity(vertical: 2.0, horizontal: 0.0),
            leading: NetworkImageWidget(
              image: data.vehicleImage,
              width: 55,
              height: 34,
              fit: BoxFit.contain,
            ),
            title: CommonProximaNovaTextWidget(
              text: data.vehicleName,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            subtitle: Row(
              children: [
                Image.asset(
                  'assets/taxi_user/person.png',
                  width: 10,
                  height: 10,
                ),
                CommonProximaNovaTextWidget(
                    text: ' ${data.maxNumberOfPersons} person',
                    fontSize: 9,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff3A3A3A)),
                if (data.estimatedTimeMinutes != '')
                  CommonProximaNovaTextWidget(
                      text: ' ${data.estimatedTimeMinutes} away',
                      fontSize: 9,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff3A3A3A))
              ],
            ),
            trailing: SizedBox(
              width: MediaQuery.sizeOf(context).width * 0.30,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CommonProximaNovaTextWidget(
                    text: '₹ ${data.fareDetails.grandTotal} ',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  GestureDetector(
                    onTap: () {
                      if (selected == index) {
                        print("heree");
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return ShowVechicleInfoWdget(
                                fareDetails: data.fareDetails);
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

// void priceDialog(BuildContext context, AvailableVehicleModel data) {
//   showGeneralDialog(
//     context: context,
//     barrierDismissible: true,
//     barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
//     barrierColor: Colors.black.withOpacity(0.5),
//     transitionDuration: const Duration(milliseconds: 200),
//     pageBuilder: (BuildContext buildContext, Animation animation,
//         Animation secondaryAnimation) {
//       return Center(
//         child: Container(
//           height: 125,
//           width: MediaQuery.of(context).size.width,
//           margin: const EdgeInsets.symmetric(horizontal: 20),
//           decoration: BoxDecoration(
//               color: Colors.white, borderRadius: BorderRadius.circular(8)),
//           child: Scaffold(
//             body: Padding(
//               padding: const EdgeInsets.only(
//                   top: 15.0, left: 15.0, right: 15.0, bottom: 10.0),
//               child: Column(
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       const Icon(
//                         Icons.info_outline,
//                         color: Colors.transparent,
//                         size: 15,
//                       ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const CommonProximaNovaTextWidget(
//                             text: 'Total Fare',
//                             fontSize: 14,
//                             fontWeight: FontWeight.w700,
//                           ),
//                           5.pw,
//                           const Icon(
//                             Icons.info_outline,
//                             color: Color(0xffF29D00),
//                             size: 15,
//                           ),
//                         ],
//                       ),
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.pop(context);
//                         },
//                         child: const Icon(
//                           Icons.close,
//                           color: Colors.red,
//                           size: 15,
//                         ),
//                       ),
//                     ],
//                   ),
//                   PriceInfoRowWidget(
//                     title: "Base Fare",
//                     price: data.fareDetails.basicFareAmount,
//                   ),
//                   PriceInfoRowWidget(
//                     title: "Platform Fee & Taxes",
//                     price: data.fareDetails.otherCharges,
//                   ),
//                   const Divider(
//                     height: 5,
//                   ),
//                   PriceInfoRowWidget(
//                     title: "Total",
//                     price: data.fareDetails.grandTotal,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       );
//     },
//     transitionBuilder: (_, anim, __, child) {
//       Tween<Offset> tween;
//       if (anim.status == AnimationStatus.reverse) {
//         tween = Tween(begin: Offset(-1, 0), end: Offset.zero);
//       } else {
//         tween = Tween(begin: Offset(1, 0), end: Offset.zero);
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

// class PriceInfoRowWidget extends StatelessWidget {
//   final String title;
//   final String price;
//   const PriceInfoRowWidget(
//       {super.key, required this.title, required this.price});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           CommonProximaNovaTextWidget(
//             text: title,
//             fontSize: title == 'Total' ? 14 : 12,
//             fontWeight: title == 'Total' ? FontWeight.w700 : FontWeight.w600,
//             color: Colors.black,
//           ),
//           CommonProximaNovaTextWidget(
//             text: "₹ $price",
//             fontSize: title == 'Total' ? 14 : 12,
//             fontWeight: title == 'Total' ? FontWeight.w700 : FontWeight.w600,
//             color: Colors.black,
//           )
//         ],
//       ),
//     );
//   }
// }
