import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/main_home/notifications/logic/cubit/notifications_data_cubit.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

class NotificationsListScreen extends StatefulWidget {
  final String status;

  const NotificationsListScreen({super.key, required this.status});

  @override
  State<NotificationsListScreen> createState() =>
      _NotificationsListScreenState();
}

class _NotificationsListScreenState extends State<NotificationsListScreen> {
  final notificationsListScrollController = ScrollController();
  DateTime? previousEventTime;
  double previousScrollOffset = 0;

  @override
  void initState() {
    super.initState();

    context
        .read<NotificationsDataCubit>()
        .featchNotifications(seenStatus: widget.status);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notificationsListScrollController.addListener(() {
        notificationsListScrollController.position.isScrollingNotifier
            .addListener(() {
          if (notificationsListScrollController.position.maxScrollExtent ==
              notificationsListScrollController.offset) {
            context.read<NotificationsDataCubit>().featchNotifications(
                loadMoreData: true, seenStatus: widget.status);
          }
          //Find the scrolling speed
          final currentScrollOffset =
              notificationsListScrollController.position.pixels;
          final currentTime = DateTime.now();
          previousEventTime = currentTime;
          previousScrollOffset = currentScrollOffset;
        });
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    notificationsListScrollController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationsDataCubit, NotificationsDataState>(
      builder: (context, notificationsDataState) {
        if (notificationsDataState.error != null) {
          return Text(notificationsDataState.error!);
        } else if (notificationsDataState.dataLoading ||
            notificationsDataState.notificationsDataNewResponseModel == null) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              controller: notificationsListScrollController,
              shrinkWrap: true,
              itemCount: 10, // Replace with your actual data
              itemBuilder: (context, index) {
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: buildSimmer1(
                    height: 80,
                    width: double.infinity,
                  ),
                );
              },
            ),
          );
        } else {
          final logs = notificationsDataState.notificationsDataNewResponseModel;
          return logs!.results.isEmpty
              ? Center(
                  child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Center(
                      child: Image.asset(
                        'assets/images/no_notification.png',
                        width: 190,
                        height: 240,
                      ),
                    ),
                    20.ph,
                    const CommonProximaNovaTextWidget(
                      text: 'No Notifications',
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    )
                  ],
                ))
              : RefreshIndicator(
                  color: ApplicationColours.blackColor,
                  onRefresh: () async {
                    context
                        .read<NotificationsDataCubit>()
                        .featchNotifications(seenStatus: widget.status);
                  },
                  child: ListView.separated(
                    physics: const BouncingScrollPhysics(),

                    controller: notificationsDataState.dataLoading
                        ? null
                        : notificationsListScrollController,
                    itemCount: logs.results.length +
                        (logs.paginationTestModel.isLastPage
                            ? 0
                            : 1), // Replace with your actual data
                    itemBuilder: (context, index) {
                      if (index < logs.results.length) {
                        final noti = logs.results[index];
                        return InkWell(
                          onTap: () {
                            context
                                .read<NotificationsDataCubit>()
                                .singleNotificationRead(noti.id, widget.status);
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 2, horizontal: 10),
                            child: Row(
                              children: [
                                noti.type == "Completed"
                                    ? Container(
                                        height: 40,
                                        width: 40,
                                        decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color:
                                                ApplicationColours.blackColor),
                                        child: const Icon(Icons.notifications,
                                            color: Colors.white),
                                      )
                                    : Container(
                                        height: 40,
                                        width: 40,
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color:
                                                ApplicationColours.greenColor),
                                        child: const Icon(Icons.notifications,
                                            color: Colors.white),
                                      ),
                                8.pw,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          0.5,
                                      child: CommonProximaNovaTextWidget(
                                          text: noti.comment),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    CommonProximaNovaTextWidget(
                                        text: noti.displayTime),
                                    10.ph,
                                    noti.seenStatus == "NOT_SEEN"
                                        ? Container(
                                            width: 10,
                                            height: 10,
                                            decoration: ShapeDecoration(
                                              color:
                                                  ApplicationColours.mainColor,
                                              shape: OvalBorder(),
                                            ),
                                          )
                                        : const SizedBox.shrink()
                                  ],
                                ),
                                11.pw
                              ],
                            ),
                          ),
                        );
                      } else if (logs.paginationTestModel.isLastPage) {
                        return const SizedBox.shrink();
                      } else {
                        return const ThemeSpinner(
                          color: ApplicationColours.blackColor,
                        );
                      }
                    },
                    separatorBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(
                          top: 12, bottom: 10, left: 15, right: 15),
                      child: Container(
                        width: double.infinity,
                        decoration: const ShapeDecoration(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(
                              width: 0.25,
                              strokeAlign: BorderSide.strokeAlignCenter,
                              color: Color(0xFF969696),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
        }
      },
    );
  }
}
