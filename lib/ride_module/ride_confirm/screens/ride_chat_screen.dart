import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';
import '../cubit/ride_chat_cubit.dart';
import '../model/ride_chat_model.dart';
import '../widgets/chat_bubble.dart';

class RideChatScreen extends StatefulWidget {
  final String rideId, loggedInUserId, toUserId, type;

  // fromName,
  // toName,
  // fromImage,
  // toImage

  RideChatScreen({
    Key? key,
    required this.rideId,
    required this.loggedInUserId,
    required this.toUserId,
    required this.type,
    // required this.fromName,
    // required this.toName,
    // required this.fromImage,
    // required this.toImage
  }) : super(key: key);

  @override
  State<RideChatScreen> createState() => _RideChatScreenState();
}

class _RideChatScreenState extends State<RideChatScreen> {
  final _controller = ScrollController();

  TextEditingController controller = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    print(widget.loggedInUserId);
    context.read<RideChatCubit>().getMessages(widget.rideId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        leading: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: const Icon(Icons.arrow_back, color: Colors.black)),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/logo.png',
              height: 20,
            ),
            const SizedBox(
              width: 10,
            ),
            CommonProximaNovaTextWidget(
              text: 'Ride Chat #${widget.rideId}',
              fontSize: 16,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            )
          ],
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<RideChatCubit, RideChatState>(
                builder: (context, state) {
              List<RideChatModel> messagesList =
                  BlocProvider.of<RideChatCubit>(context).messagesList;

              return ListView.builder(
                  reverse: true,
                  controller: _controller,
                  itemCount: messagesList.length,
                  itemBuilder: (context, index) {
                    return messagesList[index].fromUserId ==
                            widget.loggedInUserId
                        ? ChatBubleForFriend(message: messagesList[index])
                        : ChatBuble(
                            message: messagesList[index],
                          );
                  });
            }),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: BlocBuilder<RideChatCubit, RideChatState>(
              builder: (context, state) {
                String rideStatus = '';

                // Access the rideStatus from the state if needed
                if (state is RideChatSuccess) {
                  rideStatus = state.rideStatus;
                }
                return Column(
                  children: [
                    TextField(
                      readOnly:
                          rideStatus != 'Completed' && rideStatus != 'Cancelled'
                              ? false
                              : true,
                      controller: controller,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        hintText: rideStatus != 'Completed' &&
                                rideStatus != 'Cancelled'
                            ? 'Send Message'
                            : "Ride is $rideStatus",
                        suffixIcon: rideStatus != 'Completed' &&
                                rideStatus != 'Cancelled'
                            ? IconButton(
                                icon: Icon(
                                  Icons.send,
                                  color: ApplicationColours.mainColor,
                                ),
                                onPressed: () {
                                  // Manually trigger the same action as onSubmitted
                                  final data = controller.text;
                                  print("datathe");
                                  if (controller.text.trim() != '') {
                                    context.read<RideChatCubit>().sendMessage(
                                        message: data,
                                        rideId: widget.rideId,
                                        loggedInUserId: widget.loggedInUserId,
                                        toUserId: widget.toUserId,
                                        type: widget.type
                                        // fromImage: widget.fromImage,
                                        // toImage: widget.toImage,
                                        // fromName: widget.fromName,
                                        // toName: widget.toName
                                        );
                                    controller.clear();
                                    _controller.animateTo(0,
                                        duration:
                                            const Duration(milliseconds: 500),
                                        curve: Curves.easeIn);
                                  } else {
                                    ThemeToast.errorToast('Enter Text');
                                  }
                                },
                              )
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(
                            color: ApplicationColours.mainColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
