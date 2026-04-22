import 'package:flutter/material.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';

import '../../ride_confirm/widgets/cancel_trip_widget.dart';

Future<dynamic> cancelRideAsk(BuildContext context, String rideId,
    String cancellationAmount, String type, String? from) {
  return showModalBottomSheet(
    enableDrag: false,
    isDismissible: false,
    backgroundColor: const Color(0xFFF1F0F5),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      ),
    ),
    context: context,
    builder: (context) {
      return SizedBox(
        height: 188,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(
                      Icons.close,
                      size: 20,
                      color: Colors.red,
                    ),
                  )),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 18),
              child: Text(
                'Are you sure you want to cancel\nthe ride?',
                style: TextStyle(
                  color: ApplicationColours.mainColor,
                  fontSize: 20,
                  fontFamily: ApplicationFont.proximaNovaFontFamily,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      child: Text(
                        'Don\'t Cancel',
                        style: TextStyle(
                          color: ApplicationColours.mainColor,
                          fontSize: 16,
                          fontFamily: ApplicationFont.proximaNovaFontFamily,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: MaterialButton(
                      onPressed: () {
                        Navigator.pop(context);
                        List<String> reason = [
                          'I Changed my Mind',
                          'Wrong Pickup Location',
                          'Wrong Dropping Location',
                          'High Budget',
                          'I will book sometime',
                          'Others',
                        ];
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          enableDrag: false,
                          backgroundColor: Colors.transparent,
                          builder: (BuildContext context) {
                            return SafeArea(
                              bottom: true,
                              child:
                                  StatefulBuilder(builder: (context, setState) {
                                return CancelTripSheet(
                                    reason: reason,
                                    rideId: rideId,
                                    type: type,
                                    cancellationAmount: cancellationAmount,
                                    from: from != 'schedule'
                                        ? 'wait'
                                        : "schedule");
                              }),
                            );
                          },
                        );
                      },
                      minWidth: double.infinity,
                      color: ApplicationColours.mainColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6)),
                      child: const Text(
                        'Cancel Ride',
                        style: TextStyle(
                          color: ApplicationColours.whiteColor,
                          fontSize: 14,
                          fontFamily: ApplicationFont.proximaNovaFontFamily,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      );
    },
  );
}
