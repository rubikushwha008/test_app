import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/main_home/my_orders/screens/pick_drop/logic/cubit/my_rides_pick_and_drop_cubit.dart';
import 'package:willcartfood/main_home/my_orders/screens/pick_drop/ride_details_screen.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';

import '../../../../pick_drop_home/pick_and_drop_enter_details/wedgets/dotted_line.dart';

class RidesListDataScreen extends StatefulWidget {
  final String type;

  const RidesListDataScreen({super.key, required this.type});

  @override
  State<RidesListDataScreen> createState() => _RidesListDataScreenState();
}

class _RidesListDataScreenState extends State<RidesListDataScreen> {
  final restaurentListScrollController = ScrollController();
  DateTime? previousEventTime;
  double previousScrollOffset = 0;

  @override
  void initState() {
    context
        .read<MyRidesPickAndDropCubit>()
        .fetchpickDropOrdersData(type: widget.type);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      restaurentListScrollController.addListener(() {
        restaurentListScrollController.position.isScrollingNotifier
            .addListener(() {
          if (restaurentListScrollController.position.maxScrollExtent ==
              restaurentListScrollController.offset) {
            context
                .read<MyRidesPickAndDropCubit>()
                .fetchpickDropOrdersData(loadMoreData: true, type: widget.type);
          }
          final currentScrollOffset =
              restaurentListScrollController.position.pixels;
          final currentTime = DateTime.now();
          previousEventTime = currentTime;
          previousScrollOffset = currentScrollOffset;
        });
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    restaurentListScrollController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<MyRidesPickAndDropCubit, MyRidesPickAndDropState>(
        builder: (context, myRidesPickAndDropState) {
          if (myRidesPickAndDropState.error != null) {
            return CommonProximaNovaTextWidget(
                text: myRidesPickAndDropState.error!);
          } else if (myRidesPickAndDropState.dataLoading) {
            return ListView.builder(
              itemBuilder: (context, index) => Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                child: orderShimmer(
                  height: 100,
                  width: MediaQuery.of(context).size.width,
                ),
              ),
              itemCount: 6,
              shrinkWrap: true,
            );
          } else {
            final myOrders =
                myRidesPickAndDropState.loadMoreRidesResponseModel!.results;
            return myOrders.isEmpty
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        widget.type == 'cab'
                            ? PNGAssetsImages.noRides
                            : PNGAssetsImages.noPick,
                        width: 270,
                        height: 175,
                      ),
                      10.ph,
                      Center(
                          child: CommonProximaNovaTextWidget(
                        text: widget.type == 'cab'
                            ? 'No Rides Yet!'
                            : 'No Pick & Drop Rides Yet!',
                        fontWeight: FontWeight.bold,
                      )),
                    ],
                  )
                : RefreshIndicator(
                    onRefresh: () async {
                      context
                          .read<MyRidesPickAndDropCubit>()
                          .fetchpickDropOrdersData(type: widget.type);
                    },
                    child: ListView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      shrinkWrap: true,
                      controller: myRidesPickAndDropState.dataLoading
                          ? null
                          : restaurentListScrollController,
                      itemCount: myOrders.length,
                      // Replace with your actual data
                    itemBuilder: (context, index) {
                      final status = myOrders[index].status;
                      final bool isCompleted = status == 'Completed';
                      final bool isCancelled = status == 'Cancelled';
                      final String statusLabel =
                          status == 'Created' ? 'On Going' : status;
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => PickUpRideDetailsScreen(
                                      rideId: myOrders[index].bokingId,
                                      type: widget.type,
                                      status: myOrders[index].status,
                                    )),
                          );
                        },
                          child: Container(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 12,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CommonProximaNovaTextWidget(
                                            text: myOrders[index].scheduleType ==
                                                    'yes'
                                                ? '${myOrders[index].bokingId} (Schedule Ride)'
                                                : myOrders[index].bokingId,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14,
                                            color:
                                                ApplicationColours.blackColor,
                                          ),
                                          const SizedBox(height: 4),
                                          CommonProximaNovaTextWidget(
                                            text: myOrders[index].createdAt,
                                            fontSize: 11,
                                            color: Colors.grey,
                                          ),
                                        ],
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: isCompleted
                                              ? const Color(0xFFE8F5E9)
                                              : isCancelled
                                                  ? const Color(0xFFFFEBEE)
                                                  : const Color(0xFFE3F2FD),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          statusLabel,
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: isCompleted
                                                ? Colors.green
                                                : isCancelled
                                                    ? Colors.red
                                                    : Colors.blue,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: ApplicationColours.bgCard
                                          .withOpacity(0.4),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              SvgPicture.asset(
                                                  'assets/pick_and_drop/svg_data/pickL.svg',
                                                  height: 20,
                                                  width: 20),
                                              Column(
                                                children: [
                                                  ...myOrders[index]
                                                      .destinationLatLngAr
                                                      .asMap()
                                                      .entries
                                                      .take(myOrders[index]
                                                          .destinationLatLngAr
                                                          .length) // Take all but the last item
                                                      .map((entry) {
                                                    return Column(
                                                      children: [
                                                        SizedBox(
                                                          height: 25,
                                                          width: 1,
                                                          child: CustomPaint(
                                                            size: const Size(1,
                                                                double.infinity),
                                                            painter:
                                                                DashedLineVerticalPainter(),
                                                          ),
                                                        ),
                                                        entry.key ==
                                                                myOrders[index]
                                                                        .destinationLatLngAr
                                                                        .length -
                                                                    1
                                                            ? SvgPicture.asset(
                                                                'assets/pick_and_drop/svg_data/dropL.svg',
                                                                height: 20,
                                                                width: 20)
                                                            : Container(
                                                                decoration:
                                                                    const BoxDecoration(
                                                                        color: Colors
                                                                            .black),
                                                                child: Padding(
                                                                  padding: const EdgeInsets
                                                                      .symmetric(
                                                                      vertical:
                                                                          3.0,
                                                                      horizontal:
                                                                          5.0),
                                                                  child: Text(
                                                                    (entry.key +
                                                                            1)
                                                                        .toString(),
                                                                    style: const TextStyle(
                                                                        fontFamily:
                                                                            ApplicationFont
                                                                                .proximaNovaFontFamily,
                                                                        color: Colors
                                                                            .white,
                                                                        fontSize:
                                                                            10),
                                                                  ),
                                                                ),
                                                              ),
                                                      ],
                                                    );
                                                  }), // Ensure to call toList() here
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          flex: 10,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 8.0),
                                            child: Column(
                                              children: [
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    SizedBox(
                                                      width:
                                                          MediaQuery.sizeOf(
                                                                      context)
                                                                  .width *
                                                              0.8,
                                                      child:
                                                          CommonProximaNovaTextWidget(
                                                        maxLines: 2,
                                                        textOverflow:
                                                            TextOverflow
                                                                .ellipsis,
                                                        text: myOrders[index]
                                                            .fromLocation
                                                            .toString()
                                                            .trimLeft(),
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color:
                                                            ApplicationColours
                                                                .blackColor,
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                      height: 5,
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(
                                                  height: 10,
                                                ),
                                                SizedBox(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.8,
                                                  child: ListView.builder(
                                                      itemCount: myOrders[index]
                                                          .destinationLatLngAr
                                                          .length,
                                                      physics:
                                                          const NeverScrollableScrollPhysics(),
                                                      shrinkWrap: true,
                                                      itemBuilder:
                                                          (BuildContext context,
                                                              int indexTwo) {
                                                        return Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  bottom: 10),
                                                          child:
                                                              CommonProximaNovaTextWidget(
                                                            text: myOrders[index]
                                                                .destinationLatLngAr[
                                                                    indexTwo]
                                                                .address
                                                                .toString()
                                                                .trimLeft(),
                                                            color: Colors.black,
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500,
                                                          ),
                                                        );
                                                      }),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 10),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        top: BorderSide(
                                            color: Colors.grey.shade200),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            const Text(
                                              'Estimated Fare',
                                              style: TextStyle(fontSize: 12),
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              '\u20B9 ${myOrders[index].grandTotal}',
                                              style: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                        if (!isCancelled && !isCompleted)
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 6),
                                            decoration: BoxDecoration(
                                              color:
                                                  ApplicationColours.servicesTheme,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            child: Text(
                                              'PIN : ${myOrders[index].pin}',
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
          }
        },
      ),
    );
  }
}

