import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/screen/restaurant_view.dart';
import 'package:willcartfood/main_home/food_module/food_home/widgets/restaurent_card_widget.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/logic/cubit/load_more_search_cubit.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/repository/load_more_search_repository.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/liner_load_widget.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

import '../../../../utility/constant/assets_images.dart';

class RestaurentSearchScreen extends StatefulWidget {
  final String searchKey;
  const RestaurentSearchScreen({super.key, required this.searchKey});

  @override
  State<RestaurentSearchScreen> createState() => _RestaurentSearchScreenState();
}

class _RestaurentSearchScreenState extends State<RestaurentSearchScreen> {
  final allOrdersListScrollController = ScrollController();
  DateTime? previousEventTime;
  double previousScrollOffset = 0;

  @override
  void initState() {
    super.initState();
    allOrdersListScrollController.addListener(() {
      if (allOrdersListScrollController.position.atEdge &&
          allOrdersListScrollController.position.pixels != 0 &&
          !context.read<LoadMoreSearchCubit>().state.dataLoading &&
          !context
              .read<LoadMoreSearchCubit>()
              .state
              .restoSearchResponseModel!
              .paginationSearchRestoModel
              .isLastPage) {
        context.read<LoadMoreSearchCubit>().fetchSearchResto(
              loadMoreData: true,
              searchKey: widget.searchKey,
            );
      }

      final currentScrollOffset = allOrdersListScrollController.position.pixels;
      final currentTime = DateTime.now();
      previousEventTime = currentTime;
      previousScrollOffset = currentScrollOffset;
    });

    context.read<LoadMoreSearchCubit>().fetchSearchResto(
          searchKey: widget.searchKey,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ApplicationColours.whiteColor,
      body: BlocBuilder<LoadMoreSearchCubit, LoadMoreSearchState>(
        builder: (context, state) {
          final logs = state.restoSearchResponseModel;
          if (state.error != null) {
            return Center(child: Text(state.error!));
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
          } else if (state.restoSearchResponseModel == null) {
            return const ThemeSpinner();
          } else {
            return logs!.results.isEmpty
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        PNGAssetsImages.noRestaurants,
                        width: 195,
                        height: 180,
                      ),
                      10.ph,
                      Center(
                        child: CommonProximaNovaTextWidget(
                            textAlign: TextAlign.center,
                            text: "No Restaurants",
                            fontWeight: FontWeight.bold,
                            color: ApplicationColours.headingColor),
                      ),
                    ],
                  )
                : RefreshIndicator(
                    color: ApplicationColours.mainColor,
                    onRefresh: () async {
                      context.read<LoadMoreSearchCubit>().fetchSearchResto(
                            searchKey: widget.searchKey,
                          );
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        controller: state.dataLoading || state.error != null
                            ? null
                            : allOrdersListScrollController,
                        itemCount: logs.results.length +
                            (logs.paginationSearchRestoModel.isLastPage
                                ? 0
                                : 1), // Replace with your actual data
                        itemBuilder: (context, index) {
                          if (index < logs.results.length) {
                            final orderDetails = logs.results[index];
                            return RestaurantDataWidget(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              RestaurantViewScreen(
                                                  arguments:
                                                      orderDetails.seoUrl)));
                                },
                                displayImage: orderDetails.displayImage,
                                offAmount: orderDetails.discountOffer,
                                offAmountUpto: orderDetails.discountAmoutUpto,
                                restaurantName: orderDetails.restaurantName,
                                cuisineTypes: orderDetails.cuisineTypes,
                                rating: orderDetails.rating.toString(),
                                // distance: orderDetails.distance,
                                locationName: orderDetails.locationName,
                                fromTime: orderDetails.fromTime,
                                toTime: orderDetails.toTime,
                                displayAddress: orderDetails.displayAddress,
                                isOpened: orderDetails.isOpened,
                                minDeliveryTime: orderDetails.minDeliveryTime,
                                nextAvailability: orderDetails.nextAvailability,
                                ordersCount:
                                    orderDetails.ordersCount.toString(),
                                isOnline: orderDetails.isOnline);
                          } else if (logs
                              .paginationSearchRestoModel.isLastPage) {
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
    );
  }
}
