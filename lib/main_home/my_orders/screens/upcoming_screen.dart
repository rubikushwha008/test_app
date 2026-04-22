import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/main_home/my_orders/logic/cubit/my_all_orders_cubit.dart';
import 'package:willcartfood/main_home/my_orders/repository/order_repository.dart';
import 'package:willcartfood/main_home/my_orders/widgets/order_data_widget.dart';
import 'package:willcartfood/main_home/order_details/screen/upcoming_order_view_screen.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/liner_load_widget.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

class UpcommingOrdersScreen extends StatefulWidget {
  final String type;
  const UpcommingOrdersScreen({super.key, required this.type});

  @override
  State<UpcommingOrdersScreen> createState() => _UpcommingOrdersScreenState();
}

class _UpcommingOrdersScreenState extends State<UpcommingOrdersScreen> {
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
            if (state.error != null) {
              return Center(
                  child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(SVGAssetsImages.noOrders),
                  Text(state.error!),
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
              final logs = state.allOrdersResponseModel;
              return logs!.results.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.only(top: 10),
                      child: Text('No Data Found'),
                    )
                  : RefreshIndicator(
                      color: ApplicationColours.mainColor,
                      onRefresh: () async {
                        myAllOrdersCubit.fetchAllOrder(
                          type: widget.type,
                        );
                      },
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: MediaQuery.of(context).size.height,
                        ),
                        child: ListView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          shrinkWrap: true,
                          controller: state.dataLoading || state.error != null
                              ? null
                              : allOrdersListScrollController,
                          itemCount: logs.results.length +
                              (logs.paginationModelOrders.isLastPage
                                  ? 0
                                  : 1), // Replace with your actual data
                          itemBuilder: (context, index) {
                            if (index < logs.results.length) {
                              final orderDetails = logs.results[index];
                              return MyOrdersDataWdiget(
                                otp: orderDetails.deliveryOtp,
                                tapOnOrder: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              UpcomingOrderScreen(
                                                  arguments:
                                                      orderDetails.refId)));
                                },
                                selfPickAccepted: orderDetails.selfPickAccepted,
                                refId: orderDetails.refId,
                                serviceDateTime: orderDetails.serviceDate,
                                deliveryAddress: orderDetails.deliveryAddress,
                                grandTotal: orderDetails.grandTotal,
                                paymentMode: orderDetails.paymentMode,
                                serviceStatus: orderDetails.serviceStatus,
                                refundAmountText: orderDetails.refundAmountText,
                                type: 'new',
                                pastorderswidget: const SizedBox.shrink(),
                              );
                            } else if (logs.paginationModelOrders.isLastPage) {
                              return const SizedBox.shrink();
                            } else {
                              return const LinerLoadWidget();
                            }
                          },
                        ),
                      ),
                    );
            }
          },
        ),
      ),
    );
  }
}
