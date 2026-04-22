import 'package:flutter/material.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/dotted_line_painter_widget.dart';

import '../../../widgets/common_text_widget.dart';

class MyOrdersDataWdiget extends StatelessWidget {
  final void Function()? tapOnOrder;
  final String selfPickAccepted;
  final String refId;
  final String serviceDateTime;
  final String deliveryAddress;
  final String grandTotal, paymentMode;
  final String serviceStatus;
  final String type;
  final String rejectReason;
  final Widget pastorderswidget;
  final String refundAmountText, otp;

  const MyOrdersDataWdiget(
      {Key? key,
      this.tapOnOrder,
      required this.selfPickAccepted,
      required this.refId,
      required this.serviceDateTime,
      required this.deliveryAddress,
      required this.grandTotal,
      required this.paymentMode,
      required this.serviceStatus,
      required this.type,
      this.rejectReason = '',
      required this.pastorderswidget,
      required this.refundAmountText,
      required this.otp})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool isPending = serviceStatus == "Pending";
    final bool isCancelled = serviceStatus == "Cancelled";
    return InkWell(
        focusColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        splashColor: Colors.transparent,
        onTap: tapOnOrder,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                spreadRadius: 0,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    type == "past"
                        ? Text(
                            selfPickAccepted == "no"
                                ? refId
                                : "$refId (Selfpick)",
                            style: TextStyle(
                                color: ApplicationColours.mainColor,
                                fontWeight: FontWeight.w600))
                        : Text(
                            selfPickAccepted == "no"
                                ? "Order Id: $refId"
                                : "Order Id: ${refId} (Selfpick)",
                            style: TextStyle(
                                color: ApplicationColours.mainColor,
                                fontWeight: FontWeight.w600)),
                    if (otp != '')
                      Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          margin: const EdgeInsets.only(top: 4, right: 5),
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                              color: ApplicationColours.greenColor,
                              borderRadius: BorderRadius.circular(3)),
                          child: CommonProximaNovaTextWidget(
                            text: "OTP : ${otp}",
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(serviceDateTime,
                              style: const TextStyle(
                                  fontSize: 11,
                                  color: Color.fromARGB(255, 119, 119, 119),
                                  fontWeight: FontWeight.w500,
                                  height: 1.5)),
                          const SizedBox(height: 6),
                          Text(deliveryAddress.toString().trimLeft(),
                              maxLines: 3,
                              style: const TextStyle(
                                  fontSize: 12,
                                  overflow: TextOverflow.ellipsis,
                                  color: Color(0xff6a6a6a),
                                  fontWeight: FontWeight.w500,
                                  height: 1.5)),
                          const SizedBox(height: 6),
                          CommonProximaNovaTextWidget(
                              text: 'Paid Through: $paymentMode',
                              fontWeight: FontWeight.w800,
                              fontSize: 12,
                              color: ApplicationColours.walletGreen),
                          const Divider(thickness: 0.6, height: 20),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Text('\u20B9 $grandTotal',
                                style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ),
                    // const Spacer(),
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      // child: ImageIcon(
                      //   AssetImage(Myoffer
                      //               .OnGoing[
                      //           'id${index + 1}']
                      //       ['icon']),
                      //   color: const Color(
                      //       0xffFF6600),
                      // ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: isPending
                            ? const Color(0xFFFFF3E0)
                            : isCancelled
                                ? const Color(0xFFFFEBEE)
                                : const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isPending
                                ? Icons.access_time
                                : isCancelled
                                    ? Icons.cancel
                                    : Icons.check_circle,
                            size: 14,
                            color: isPending
                                ? Colors.orange
                                : isCancelled
                                    ? Colors.red
                                    : Colors.green,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            serviceStatus.toUpperCase(),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: isPending
                                  ? Colors.orange
                                  : isCancelled
                                      ? Colors.red
                                      : Colors.green,
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 10),
                (type == "past")
                    ? DottedLinePainterWidget()
                    : SizedBox.shrink(),
                serviceStatus == 'Rejected' && rejectReason != ""
                    ? Padding(
                        padding: EdgeInsets.only(
                            top: 8, bottom: rejectReason != "" ? 8 : 0),
                        child: Text('Reason : ${rejectReason}',
                            style: const TextStyle(
                              height: 1,
                              fontSize: 12,
                              color: Colors.red,
                              fontWeight: FontWeight.w400,
                            )),
                      )

                    // Text(
                    //     "Reason : ${state.data.data!.results![index].rejectReason}")
                    : SizedBox.shrink(),
                refundAmountText != ""
                    ? Align(
                        alignment: Alignment.centerRight,
                        child: Padding(
                          padding: EdgeInsets.only(
                              top: 8, bottom: refundAmountText != "" ? 8 : 0),
                          child: Text('${refundAmountText}',
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                height: 1,
                                fontSize: 10,
                                color: Colors.black,
                                fontWeight: FontWeight.w700,
                              )),
                        ),
                      )

                    // Text(
                    //     "Reason : ${state.data.data!.results![index].rejectReason}")
                    : SizedBox.shrink(),
                // if (serviceStatus == 'Rejected' && rejectReason != "")
                if (type == "new") Divider(),
                serviceStatus == 'Rejected' ? 0.ph : 8.ph,
                pastorderswidget
              ],
            ),
          ),
        ));
  }
}
