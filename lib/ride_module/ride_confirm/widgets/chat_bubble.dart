import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';

import '../../../../widgets/common_text_widget.dart';
import '../model/ride_chat_model.dart';

class ChatBuble extends StatelessWidget {
  const ChatBuble({
    Key? key,
    required this.message,
  }) : super(key: key);

  final RideChatModel message;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
                color: ApplicationColours.mainColor,
              ),
              child: CommonProximaNovaTextWidget(
                text: message.message,
                color: Colors.white,
                fontSize: 14,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            CommonProximaNovaTextWidget(
              text: DateFormat('dd-MM-yyyy hh:mm a')
                  .format(message.createdAt.toDate()),
              fontSize: 10,
              color: Colors.black,
            )
          ],
        ),
      ),
    );
  }
}

class ChatBubleForFriend extends StatelessWidget {
  const ChatBubleForFriend({
    Key? key,
    required this.message,
  }) : super(key: key);

  final RideChatModel message;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                  bottomLeft: Radius.circular(10),
                ),
                color: Color(0xff006D84),
              ),
              child: CommonProximaNovaTextWidget(
                text: message.message,
                color: Colors.white,
                fontSize: 14,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            CommonProximaNovaTextWidget(
              text: DateFormat('dd-MM-yyyy hh:mm a')
                  .format(message.createdAt.toDate()),
              fontSize: 10,
              color: Colors.black,
            )
          ],
        ),
      ),
    );
  }
}
