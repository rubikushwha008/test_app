import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/screens/get_cart_test.dart';
import 'package:willcartfood/main_home/my_orders/logic/cubit/my_all_orders_cubit.dart';
import 'package:willcartfood/main_home/my_orders/repository/order_repository.dart';
import 'package:willcartfood/main_home/my_orders/widgets/order_data_widget.dart';
import 'package:willcartfood/main_home/order_details/screen/past_order_view_screen.dart';
import 'package:willcartfood/main_home/rate_your_delivery_partner/screens/rate_your_delivery_person_screen.dart';
import 'package:willcartfood/main_home/rate_your_meal/screens/rate_your_meal_screen.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/liner_load_widget.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

class PastOrdersScreen extends StatefulWidget {
  final String type;
  const PastOrdersScreen({super.key, required this.type});

  @override
  State<PastOrdersScreen> createState() => _PastOrdersScreenState();
}

class _PastOrdersScreenState extends State<PastOrdersScreen> {
  final allOrdersListScrollController = ScrollController();
  DateTime? previousEventTime;
  double previousScrollOffset = 0;
  late MyAllOrdersCubit myAllOrdersCubit;

  void _fetchOrderData() async {
    //foodCategoriesCubit.fetchHomeCategories();
    await Future.delayed(const Duration(milliseconds: 100));
    if (mounted) {
      myAllOrdersCubit.fetchAllOrder(
        type: widget.type,
      );
    }
  }

  @override
  void initState() {
    myAllOrdersCubit = MyAllOrdersCubit(context.read<OrdersDataRespository>());
    super.initState();
    allOrdersListScrollController.addListener(() {
      if (allOrdersListScrollController.position.atEdge &&
          allOrdersListScrollController.position.pixels != 0 &&
          !myAllOrdersCubit.state.dataLoading &&
          !myAllOrdersCubit
              .state.allOrdersResponseModel!.paginationModelOrders.isLastPage) {
        myAllOrdersCubit.fetchAllOrder(
          loadMoreData: true,
          type: widget.type,
        );
      }

      final currentScrollOffset = allOrdersListScrollController.position.pixels;
      final currentTime = DateTime.now();
      previousEventTime = currentTime;
      previousScrollOffset = currentScrollOffset;
    });

    _fetchOrderData();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: myAllOrdersCubit),
      ],
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocBuilder<MyAllOrdersCubit, MyAllOrdersState>(
          builder: (context, state) {
            final logs = state.allOrdersResponseModel;
            if (state.error != null) {
              return Center(
                  child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(SVGAssetsImages.noOrders),
                  CommonProximaNovaTextWidget(
                    text: state.error ?? 'Error',
                    fontSize: 12,
                    color: Colors.orange,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ));
            } else if (state.dataLoading) {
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
            } else if (state.allOrdersResponseModel == null) {
              return const ThemeSpinner();
            } else {
              return logs!.results.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.only(top: 10),
                        child: Text('No Data Found'),
                      ),
                    )
                  : RefreshIndicator(
                      color: ApplicationColours.mainColor,
                      onRefresh: () async {
                        myAllOrdersCubit.fetchAllOrder(
                          type: widget.type,
                        );
                      },
                      child: ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        controller: state.dataLoading || state.error != null
                            ? null
                            : allOrdersListScrollController,
                        itemCount: logs.results.length +
                            (logs.paginationModelOrders.isLastPage ? 0 : 1),
                        itemBuilder: (context, index) {
                          if (index < logs.results.length) {
                            final orderDetails = logs.results[index];
                            return MyOrdersDataWdiget(
                              otp: '',
                              tapOnOrder: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PastOrderViewScreen(
                                        arguments: orderDetails.refId),
                                  ),
                                );
                              },
                              selfPickAccepted: orderDetails.selfPickAccepted,
                              refId: orderDetails.restaurantName,
                              serviceDateTime: orderDetails.serviceDate,
                              deliveryAddress: orderDetails.deliveryAddress,
                              grandTotal: orderDetails.grandTotal,
                              serviceStatus: orderDetails.serviceStatus,
                              type: 'past',
                              rejectReason: orderDetails.rejectedReason,
                              refundAmountText: orderDetails.refundAmountText,
                              paymentMode: orderDetails.paymentMode,
                              pastorderswidget: Column(
                                children: [
                                  Row(
                                    children: [
                                      // SizedBox(
                                      //     height: 34,
                                      //     width: 147,
                                      //     child: BlocProvider(
                                      //       create: (context) =>
                                      //           RepeatOrderCubit(),
                                      //       child: BlocListener<
                                      //           RepeatOrderCubit,
                                      //           RepeatOrderState>(
                                      //         listener: (context, state) {
                                      //           print('Hellooo');
                                      //           if (state
                                      //               is ClearCartLoadedState) {
                                      //             CartTempHoldValues.seoUrl =
                                      //                 "";
                                      //             print('call repeat api');

                                      //             context
                                      //                 .read<RepeatOrderCubit>()
                                      //                 .repeatOrder(logs!
                                      //                     .results[index].refId
                                      //                     .toString());
                                      //           }
                                      //           if (state
                                      //               is RepeatOrderLoadedState) {
                                      //             print(
                                      //                 'Order repeated successfully done');
                                      //             RepeatSuccessAlert(context);
                                      //           }
                                      //           // TODO: implement listener
                                      //         },
                                      //         child: BlocBuilder<
                                      //                 RepeatOrderCubit,
                                      //                 RepeatOrderState>(
                                      //             builder: (context,
                                      //                 RepeatOrderState) {
                                      //           return MaterialButton(
                                      //               shape: OutlineInputBorder(
                                      //                 borderRadius:
                                      //                     BorderRadius.circular(
                                      //                         2),
                                      //                 borderSide: BorderSide(
                                      //                   color:
                                      //                       ApplicationColours
                                      //                           .mainColor,
                                      //                 ), // Sets the border color
                                      //               ),
                                      //               onPressed: () {
                                      //                 context
                                      //                     .read<
                                      //                         RepeatOrderCubit>()
                                      //                     .ClearCart();
                                      //               },
                                      //               child: const Text(
                                      //                 'RE ORDER',
                                      //                 style: TextStyle(
                                      //                   color:
                                      //                       Color(0xFF3A3A3A),
                                      //                   fontSize: 12,
                                      //                   fontFamily: ApplicationFont
                                      //                       .manropeFontFamily,
                                      //                   fontWeight:
                                      //                       FontWeight.w700,
                                      //                 ),
                                      //               ));
                                      //         }),
                                      //       ),
                                      //     )),

                                      const Spacer(),
                                      logs.results[index].serviceStatus ==
                                              "Completed"
                                          ? logs.results[index].selfPickAccepted ==
                                                  "no"
                                              ? logs.results[index].deliveryPersonRating == "0" ||
                                                      logs.results[index].deliveryPersonRating == "" &&
                                                          logs.results[index].deliveryPersonFeedback ==
                                                              ""
                                                  ? MaterialButton(
                                                      onPressed: () async {
                                                        print(logs
                                                            .results[index]
                                                            .restaurantRating);
                                                        print(logs
                                                            .results[index]
                                                            .restaurantFeedBack);
                                                        var val = logs
                                                                        .results[index]
                                                                        .restaurantRating !=
                                                                    "0" ||
                                                                logs.results[index]
                                                                        .restaurantFeedBack !=
                                                                    ""
                                                            ? await Navigator.pushReplacement(
                                                                context,
                                                                MaterialPageRoute(
                                                                    builder: (context) => RateYourDeliveryPersonScreen(
                                                                          directNav: true,
                                                                          refID: logs.results[index].refId,
                                                                          delivery_boy: logs.results[index].deliveryPersonName,
                                                                          restaurant_feed_back: logs.results[index].restaurantFeedBack,
                                                                          restaurant_rating: logs.results[index].restaurantRating,
                                                                        )))
                                                            : await Navigator.push(
                                                                context,
                                                                MaterialPageRoute(
                                                                    builder: (context) => RateYorMealScreen(
                                                                          delivery_boy: logs.results[index].deliveryPersonName,
                                                                          refID: logs.results[index].refId,
                                                                          restaurantName: logs.results[index].restaurantName,
                                                                          selfpickOrder: logs.results[index].selfPickAccepted,
                                                                        )));
                                                        print(
                                                            "return val after rating: $val");
                                                        if (val == "true") {
                                                          myAllOrdersCubit.fetchAllOrder(
                                                            type: widget.type,
                                                          );
                                                        }
                                                      },
                                                      color: ApplicationColours.mainColor,
                                                      shape: OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(2),
                                                          borderSide: BorderSide.none),
                                                      minWidth: 147,
                                                      height: 34,
                                                      child: const Text(
                                                        'REVIEW ORDER',
                                                        style: TextStyle(
                                                          color: ApplicationColours.whiteColor,
                                                          fontSize: 12,
                                                          fontFamily:
                                                              ApplicationFont.manropeFontFamily,
                                                          fontWeight: FontWeight.w700,
                                                        ),
                                                      ))
                                                  : const SizedBox.shrink()
                                              : logs.results[index].restaurantRating != "0" ||
                                                      logs.results[index].restaurantFeedBack !=
                                                          ""
                                                  ? const SizedBox.shrink()
                                                  : MaterialButton(
                                                      onPressed: () async {
                                                        print(logs
                                                            .results[index]
                                                            .restaurantRating);
                                                        print(logs
                                                            .results[index]
                                                            .restaurantFeedBack);
                                                        var val = logs.results[index].restaurantRating !=
                                                                "0" ||
                                                            logs.results[index].restaurantFeedBack !=
                                                                "";
                                                        await Navigator.push(
                                                            context,
                                                            MaterialPageRoute(
                                                                builder: (context) => RateYorMealScreen(
                                                                      delivery_boy: logs.results[index].deliveryPersonName,
                                                                      refID: logs.results[index].refId,
                                                                      restaurantName: logs.results[index].restaurantName,
                                                                      selfpickOrder: logs.results[index].selfPickAccepted,
                                                                    )));
                                                        print(
                                                            "return val after rating: $val");
                                                        if (val == "true") {
                                                          myAllOrdersCubit.fetchAllOrder(
                                                            type: widget.type,
                                                          );
                                                        }
                                                      },
                                                      color: ApplicationColours.mainColor,
                                                      shape: OutlineInputBorder(
                                                          borderRadius: BorderRadius.circular(2),
                                                          borderSide: BorderSide.none),
                                                      minWidth: 147,
                                                      height: 34,
                                                      child: const Text(
                                                        'REVIEW ORDER',
                                                        style: TextStyle(
                                                          color: ApplicationColours.whiteColor,
                                                          fontSize: 12,
                                                          fontFamily:
                                                              ApplicationFont.manropeFontFamily,
                                                          fontWeight: FontWeight.w700,
                                                        ),
                                                      ))
                                          : const SizedBox.shrink()
                                    ],
                                  ),
                                  const Divider()
                                ],
                              ),
                            );
                          } else {
                            return const LinerLoadWidget();
                          }
                        },
                      ),
                    );
            }
          },
        ),
      ),
    );
  }

  RepeatSuccessAlert(context) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Re order items replaced",
                  style: TextStyle(
                    color: ApplicationColours.mainColor,
                    fontSize: 14,
                    fontFamily: ApplicationFont.manropeFontFamily,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                8.ph,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                        style: TextButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5)),
                          backgroundColor: ApplicationColours.mainColor,
                          minimumSize: const Size(50, 30),
                        ),
                        onPressed: () {
                          Navigator.pop(context);

                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const GetCartTestScreeen(
                                        fromScreen: 'past_orders',
                                      )));
                        },
                        child: const Text(
                          "View Cart",
                          style: TextStyle(
                            color: ApplicationColours.whiteColor,
                            fontSize: 14,
                            fontFamily: ApplicationFont.manropeFontFamily,
                            fontWeight: FontWeight.w600,
                          ),
                        )),
                  ],
                )
              ],
            ),
          );
        });
  }
}
