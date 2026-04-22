// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:trimmit/main_home/pick_drop_module/pick_drop_home/pick_and_drop_enter_details/wedgets/dotted_line.dart';
// import 'package:trimmit/main_home/ride_booking_module/ride_confirm/cubit/ride_confirm_cubit.dart';
// import 'package:trimmit/main_home/ride_booking_module/ride_map/cubit/ride_map_cubit.dart';
// import 'package:trimmit/utility/constant/application_colours.dart';
// import 'package:trimmit/widgets/common_text_widget.dart';
// import 'package:trimmit/widgets/dotted_line_widget.dart';

// import '../logic/pick_drop_details/pick_drop_confirm_ride/cubit/pick_drop_confirm_ride_cubit.dart';

// class PickDropSelectedAddressWidget extends StatelessWidget {
//   final String? pageType;

//   const PickDropSelectedAddressWidget({super.key, this.pageType});

//   @override
//   Widget build(BuildContext context) {
//     return pageType != 'confirm'
//         ? BlocBuilder<PickDropConfirmRideCubit, PickDropConfirmRideState>(
//             builder: (context, pickDropConfirmRideState) {
//               return Row(
//                 children: [
//                   Expanded(
//                     flex: 1,
//                     child: Column(
//                       children: [
//                         SvgPicture.asset(
//                             'assets/pick_and_drop/svg_data/pickL.svg',
//                             height: 20,
//                             width: 20),
//                         SizedBox(
//                           height: 40,
//                           width: 1,
//                           child: CustomPaint(
//                               size: const Size(1, double.infinity),
//                               painter: DashedLineVerticalPainter()),
//                         ),
//                         SvgPicture.asset(
//                             'assets/pick_and_drop/svg_data/dropL.svg',
//                             height: 20,
//                             width: 20),
//                         const SizedBox(
//                           height: 20,
//                           width: 1,
//                         ),
//                       ],
//                     ),
//                   ),
//                   Expanded(
//                     flex: 10,
//                     child: Padding(
//                       padding: const EdgeInsets.only(left: 8.0),
//                       child: Column(
//                         children: [
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   const CommonProximaNovaTextWidget(
//                                     text: 'Pickup From ',
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w700,
//                                     color: ApplicationColours.blackColor,
//                                   ),
//                                   if (pageType != 'confirm')
//                                     InkWell(
//                                       onTap: () {
//                                         Navigator.pop(context);
//                                       },
//                                       child: const CommonProximaNovaTextWidget(
//                                         text: 'Change',
//                                         fontSize: 10,
//                                         fontWeight: FontWeight.w600,
//                                         color: Colors.blue,
//                                       ),
//                                     ),
//                                 ],
//                               ),
//                               const SizedBox(
//                                 height: 5,
//                               ),
//                               SizedBox(
//                                 width: MediaQuery.sizeOf(context).width * 0.8,
//                                 child: CommonProximaNovaTextWidget(
//                                   maxLines: 2,
//                                   textOverflow: TextOverflow.ellipsis,
//                                   text: pickDropConfirmRideState.pickUPRideConfirmDataModel!.fromLocation
//                                     ,
//                                   fontSize: 11,
//                                   fontWeight: FontWeight.w500,
//                                   color: ApplicationColours.blackColor,
//                                 ),
//                               ),
//                               const SizedBox(
//                                 height: 5,
//                               ),
//                               CustomPaint(
//                                 painter: DottedLinePainter(),
//                                 child: const SizedBox(
//                                   width: double.infinity,
//                                   height: 1,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Column(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: List.generate(
//                                 pickDropConfirmRideState.pickUPRideConfirmDataModel!
                                        
//                                         .pickUpDestinationLocation.length -
//                                     1, (index) {
//                               String dropLocation = pickDropConfirmRideState.pickUPRideConfirmDataModel!
                                        
//                                         .pickUpDestinationLocation[index]
//                                   .address;
//                               return Padding(
//                                 padding: const EdgeInsets.only(top: 8.0),
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         CommonProximaNovaTextWidget(
//                                           text: 'Stop ${index + 1}',
//                                           fontSize: 12,
//                                           fontWeight: FontWeight.w700,
//                                           color: ApplicationColours.blackColor,
//                                         ),
//                                         InkWell(
//                                           onTap: () {
//                                             if (pageType != 'confirm') {
//                                               Navigator.pop(context);
//                                             }
//                                           },
//                                           child:
//                                               const CommonProximaNovaTextWidget(
//                                             text: 'Change',
//                                             fontSize: 10,
//                                             fontWeight: FontWeight.w600,
//                                             color: Colors.blue,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     const SizedBox(
//                                       height: 5,
//                                     ),
//                                     SizedBox(
//                                       width: MediaQuery.sizeOf(context).width *
//                                           0.8,
//                                       child: CommonProximaNovaTextWidget(
//                                         maxLines: 2,
//                                         textOverflow: TextOverflow.ellipsis,
//                                         text: dropLocation,
//                                         fontSize: 11,
//                                         fontWeight: FontWeight.w500,
//                                         color: ApplicationColours.blackColor,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             }),
//                           ),
//                           const SizedBox(
//                             height: 8,
//                           ),
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   const CommonProximaNovaTextWidget(
//                                     text: 'Drop To',
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w700,
//                                     color: ApplicationColours.blackColor,
//                                   ),
//                                   InkWell(
//                                     onTap: () {
//                                       if (pageType != 'confirm') {
//                                         Navigator.pop(context);
//                                       }
//                                     },
//                                     child: const CommonProximaNovaTextWidget(
//                                       text: 'Change',
//                                       fontSize: 10,
//                                       fontWeight: FontWeight.w600,
//                                       color: Colors.blue,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(
//                                 height: 5,
//                               ),
//                               SizedBox(
//                                 width: MediaQuery.sizeOf(context).width * 0.8,
//                                 child: CommonProximaNovaTextWidget(
//                                   maxLines: 2,
//                                   textOverflow: TextOverflow.ellipsis,
//                                   text: pickDropConfirmRideState.pickUPRideConfirmDataModel!
                                        
//                                         .pickUpDestinationLocation[pickDropConfirmRideState.pickUPRideConfirmDataModel!
                                        
//                                         .pickUpDestinationLocation
//                                               .length -
//                                           1]
//                                       .address,
//                                   fontSize: 11,
//                                   fontWeight: FontWeight.w500,
//                                   color: ApplicationColours.blackColor,
//                                 ),
//                               ),
//                               const SizedBox(
//                                 height: 5,
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               );
//             },
//           )
//         : BlocBuilder<PickDropConfirmRideCubit, PickDropConfirmRideState>(
//             builder: (context, pickDropConfirmRideState) {
//               return Row(
//                 children: [
//                   Expanded(
//                     flex: 1,
//                     child: Column(
//                       children: [
//                         SvgPicture.asset(
//                             'assets/pick_and_drop/svg_data/pickL.svg',
//                             height: 20,
//                             width: 20),
//                         SizedBox(
//                           height: 40,
//                           width: 1,
//                           child: CustomPaint(
//                               size: const Size(1, double.infinity),
//                               painter: DashedLineVerticalPainter()),
//                         ),
//                         SvgPicture.asset(
//                             'assets/pick_and_drop/svg_data/dropL.svg',
//                             height: 20,
//                             width: 20),
//                         const SizedBox(
//                           height: 20,
//                           width: 1,
//                         ),
//                       ],
//                     ),
//                   ),
//                   Expanded(
//                     flex: 10,
//                     child: Padding(
//                       padding: const EdgeInsets.only(left: 8.0),
//                       child: Column(
//                         children: [
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   const CommonProximaNovaTextWidget(
//                                     text: 'Pickup From ',
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w700,
//                                     color: ApplicationColours.blackColor,
//                                   ),
//                                   if (pageType != 'confirm')
//                                     InkWell(
//                                       onTap: () {
//                                         Navigator.pop(context);
//                                       },
//                                       child: const CommonProximaNovaTextWidget(
//                                         text: 'Change',
//                                         fontSize: 10,
//                                         fontWeight: FontWeight.w600,
//                                         color: Colors.blue,
//                                       ),
//                                     ),
//                                 ],
//                               ),
//                               const SizedBox(
//                                 height: 5,
//                               ),
//                               SizedBox(
//                                 width: MediaQuery.sizeOf(context).width * 0.8,
//                                 child: CommonProximaNovaTextWidget(
//                                   maxLines: 2,
//                                   textOverflow: TextOverflow.ellipsis,
//                                   text: pickDropConfirmRideState
//                                       .pickUPRideConfirmDataModel!.fromLocation,
//                                   fontSize: 11,
//                                   fontWeight: FontWeight.w500,
//                                   color: ApplicationColours.blackColor,
//                                 ),
//                               ),
//                               const SizedBox(
//                                 height: 5,
//                               ),
//                               CustomPaint(
//                                 painter: DottedLinePainter(),
//                                 child: const SizedBox(
//                                   width: double.infinity,
//                                   height: 1,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Column(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: List.generate(
//                                 pickDropConfirmRideState.pickUPRideConfirmDataModel!
//                                         .pickUpDestinationLocation.length -
//                                     1, (index) {
//                               String dropLocation = pickDropConfirmRideState
//                                   .pickUPRideConfirmDataModel!
//                                   .pickUpDestinationLocation[index]
//                                   .address;
//                               return Padding(
//                                 padding: const EdgeInsets.only(top: 8.0),
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         CommonProximaNovaTextWidget(
//                                           text: 'Stop ${index + 1}',
//                                           fontSize: 12,
//                                           fontWeight: FontWeight.w700,
//                                           color: ApplicationColours.blackColor,
//                                         ),
//                                         InkWell(
//                                           onTap: () {
//                                             if (pageType != 'confirm') {
//                                               Navigator.pop(context);
//                                             }
//                                           },
//                                           child:
//                                               const CommonProximaNovaTextWidget(
//                                             text: 'Change',
//                                             fontSize: 10,
//                                             fontWeight: FontWeight.w600,
//                                             color: Colors.blue,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     const SizedBox(
//                                       height: 5,
//                                     ),
//                                     SizedBox(
//                                       width: MediaQuery.sizeOf(context).width *
//                                           0.8,
//                                       child: CommonProximaNovaTextWidget(
//                                         maxLines: 2,
//                                         textOverflow: TextOverflow.ellipsis,
//                                         text: dropLocation,
//                                         fontSize: 11,
//                                         fontWeight: FontWeight.w500,
//                                         color: ApplicationColours.blackColor,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             }),
//                           ),
//                           const SizedBox(
//                             height: 8,
//                           ),
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   const CommonProximaNovaTextWidget(
//                                     text: 'Drop To',
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w700,
//                                     color: ApplicationColours.blackColor,
//                                   ),
//                                   InkWell(
//                                     onTap: () {
//                                       if (pageType != 'confirm') {
//                                         Navigator.pop(context);
//                                       }
//                                     },
//                                     child: const CommonProximaNovaTextWidget(
//                                       text: 'Change',
//                                       fontSize: 10,
//                                       fontWeight: FontWeight.w600,
//                                       color: Colors.blue,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(
//                                 height: 5,
//                               ),
//                               SizedBox(
//                                 width: MediaQuery.sizeOf(context).width * 0.8,
//                                 child: CommonProximaNovaTextWidget(
//                                   maxLines: 2,
//                                   textOverflow: TextOverflow.ellipsis,
//                                   text: pickDropConfirmRideState
//                                       .pickUPRideConfirmDataModel!
//                                       .pickUpDestinationLocation[
//                                           pickDropConfirmRideState
//                                               .pickUPRideConfirmDataModel!
//                                               .pickUpDestinationLocation
//                                               .length -
//                                           1]
//                                       .address,
//                                   fontSize: 11,
//                                   fontWeight: FontWeight.w500,
//                                   color: ApplicationColours.blackColor,
//                                 ),
//                               ),
//                               const SizedBox(
//                                 height: 5,
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               );
//             },
//           );
//   }
// }
