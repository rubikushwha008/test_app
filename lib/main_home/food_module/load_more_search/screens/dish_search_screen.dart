import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/screen/restaurant_view.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/logic/cubit/load_more_dish_search_cubit.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/repository/load_more_search_repository.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/widgets/dish_card_widget.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/liner_load_widget.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

class DishSearchScreen extends StatefulWidget {
  final String searchKey;
  const DishSearchScreen({super.key, required this.searchKey});

  @override
  State<DishSearchScreen> createState() => _DishSearchScreenState();
}

class _DishSearchScreenState extends State<DishSearchScreen> {
  final allOrdersListScrollController = ScrollController();
  DateTime? previousEventTime;
  double previousScrollOffset = 0;

  @override
  void initState() {
    super.initState();
    allOrdersListScrollController.addListener(() {
      if (allOrdersListScrollController.position.atEdge &&
          allOrdersListScrollController.position.pixels != 0 &&
          !context.read<LoadMoreDishSearchCubit>().state.dataLoading &&
          !context
              .read<LoadMoreDishSearchCubit>()
              .state
              .dishSearchResponseModel!
              .paginationSearchDishModel
              .isLastPage) {
        context.read<LoadMoreDishSearchCubit>().fetchSearchDishes(
              loadMoreData: true,
              searchKey: widget.searchKey,
            );
      }

      final currentScrollOffset = allOrdersListScrollController.position.pixels;
      final currentTime = DateTime.now();
      previousEventTime = currentTime;
      previousScrollOffset = currentScrollOffset;
    });
    context.read<LoadMoreDishSearchCubit>().fetchSearchDishes(
          searchKey: widget.searchKey,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ApplicationColours.whiteColor,
      body: BlocBuilder<LoadMoreDishSearchCubit, LoadMoreDishSearchState>(
        builder: (context, state) {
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
          } else if (state.dishSearchResponseModel == null) {
            return const ThemeSpinner();
          } else {
            final logs = state.dishSearchResponseModel;
            return logs!.results.isEmpty
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        PNGAssetsImages.noProducts,
                        width: 195,
                        height: 180,
                      ),
                      10.ph,
                      Center(
                        child: CommonProximaNovaTextWidget(
                            text: "No Products",
                            fontWeight: FontWeight.bold,
                            color: ApplicationColours.headingColor),
                      ),
                    ],
                  )
                : RefreshIndicator(
                    color: ApplicationColours.mainColor,
                    onRefresh: () async {
                      context.read<LoadMoreDishSearchCubit>().fetchSearchDishes(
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
                            (logs.paginationSearchDishModel.isLastPage
                                ? 0
                                : 1), // Replace with your actual data
                        itemBuilder: (context, index) {
                          if (index < logs.results.length) {
                            final orderDetails = logs.results[index];
                            return DishesViewCardWidget(
                              onTapOnCard: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            RestaurantViewScreen(
                                                arguments: orderDetails
                                                    .seoUrlForMobile)));
                              },
                              itemAvailable: orderDetails.itemAvailability,
                              image: orderDetails.image,
                              crossredPrice:
                                  orderDetails.displayActualPrice.toString(),
                              itemName: orderDetails.displayItemName,
                              noOfOrders: orderDetails.ordersCount.toString(),
                              price: orderDetails.applicablePrice.toString(),
                              rating: orderDetails.avgRating,
                              restaurantName: orderDetails.restaurantName,
                              serves: orderDetails.serves,
                              timings: orderDetails.availableToTime,
                              foodType: orderDetails.foodType,
                              description: orderDetails.description,
                            );
                          } else if (logs
                              .paginationSearchDishModel.isLastPage) {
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
