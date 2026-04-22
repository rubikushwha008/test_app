import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/Load_more_restaurants/logic/test_resto_cubit.dart';
import 'package:willcartfood/main_home/food_module/Load_more_restaurants/logic/test_resto_state.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/screen/restaurant_view.dart';
import 'package:willcartfood/main_home/food_module/food_home/widgets/restaurent_card_widget.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

class TestRestoScreen extends StatefulWidget {
  const TestRestoScreen({super.key});

  @override
  State<TestRestoScreen> createState() => _TestRestoScreenState();
}

class _TestRestoScreenState extends State<TestRestoScreen> {
  final businessListScrollController = ScrollController();
  String businessDealCategoryId = "0";

  @override
  void initState() {
    super.initState();

    // Initial fetch
    context.read<BusinessListCubit>().fetchResto(
          businessDealCategoryId: businessDealCategoryId,
        );

    // Setup scroll listener properly
    _setupScrollListener();
  }

  @override
  void dispose() {
    businessListScrollController.dispose();
    super.dispose();
  }

  void _setupScrollListener() {
    businessListScrollController.addListener(() {
      if (_shouldLoadMore()) {
        context.read<BusinessListCubit>().fetchResto(
              loadMoreData: true,
              businessDealCategoryId: businessDealCategoryId,
            );
      }
    });
  }

  bool _shouldLoadMore() {
    // Get current state to check loading status
    final state = context.read<BusinessListCubit>().state;

    if (state.dataLoading ||
        state.restResponseModel?.paginationModel.isLastPage == true) {
      return false;
    }

    if (!businessListScrollController.hasClients) return false;

    final maxScroll = businessListScrollController.position.maxScrollExtent;
    final currentScroll = businessListScrollController.position.pixels;

    // Load more when 90% scrolled, with a minimum threshold
    final threshold = maxScroll * 0.9;

    return currentScroll >= threshold &&
        maxScroll > 100; // Ensure we have meaningful scroll
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 135,
        leadingWidth: 0,
        titleSpacing: 15,
        backgroundColor: ApplicationColours.backColor,
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                15.ph,
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        color: const Color(0xffECECEC),
                        borderRadius: BorderRadius.circular(6)),
                    height: 30,
                    width: 30,
                    child: const Icon(
                      Icons.chevron_left,
                      color: ApplicationColours.darkColor,
                    ),
                  ),
                ),
                14.ph,
                const Text(
                  'All Near By Restaurants',
                  style: TextStyle(
                    color: ApplicationColours.blackColor,
                    fontSize: 20,
                    fontFamily: ApplicationFont.manropeFontFamily,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                4.ph,
                const SizedBox(
                  width: 204,
                  child: Text(
                    'Taste the delicious and classy biryani at your\nfavorite spot to make day special.',
                    style: TextStyle(
                      color: ApplicationColours.blackColor,
                      fontSize: 8,
                      fontFamily: ApplicationFont.manropeFontFamily,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                25.ph
              ],
            ),
            const Flexible(
              child: Padding(
                padding: EdgeInsets.only(top: 28),
                child: Image(
                  image: AssetImage(
                    'assets/images/briyani.png',
                  ),
                  width: 150,
                  height: 102,
                ),
              ),
            ),
          ],
        ),
        elevation: 0,
      ),
      body: BlocBuilder<BusinessListCubit, TestRestoListState>(
        builder: (context, restoListState) {
          final logs = restoListState.restResponseModel;
          final isLoadingMore = restoListState.dataLoading && logs != null;
          final hasMoreData = logs?.paginationModel.isLastPage == false;

          if (restoListState.error != null) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/food_restaurant/image123.png',
                    width: 200,
                  ),
                  Text(restoListState.error!),
                ],
              ),
            );
          }

          // Combined loading states
          else if (restoListState.dataLoading && logs == null) {
            return _buildLoadingShimmer();
          } else if (logs == null) {
            return _buildLoadingShimmer();
          } else if (logs.results.isEmpty) {
            return _buildEmptyState();
          } else {
            return RefreshIndicator(
              color: ApplicationColours.mainColor,
              onRefresh: () async {
                context.read<BusinessListCubit>().fetchResto(
                      businessDealCategoryId: businessDealCategoryId,
                    );
              },
              child: ListView.builder(
                controller: businessListScrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: logs.results.length + (hasMoreData ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index < logs.results.length) {
                    final resto = logs.results[index];
                    return RestaurantDataWidget(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                RestaurantViewScreen(arguments: resto.seoUrl),
                          ),
                        );
                      },
                      displayImage: resto.displayImage,
                      restaurantName: resto.restaurantName,
                      cuisineTypes: resto.cuisineTypes,
                      rating: resto.rating.toString(),
                      locationName: resto.locationName,
                      fromTime: resto.fromTime,
                      toTime: resto.toTime,
                      displayAddress: resto.displayAddress,
                      isOpened: resto.isOpened,
                      minDeliveryTime: resto.minDeliveryTime,
                      nextAvailability: resto.nextAvailability,
                      ordersCount: resto.ordersCount.toString(),
                      offAmount: resto.discountOffer,
                      offAmountUpto: resto.discountAmoutUpto,
                      isOnline: resto.isOnline,
                    );
                  } else {
                    return hasMoreData
                        ? Padding(
                            padding: EdgeInsets.symmetric(vertical: 16.0),
                            child: Center(
                              child: CircularProgressIndicator(
                                color: ApplicationColours.mainColor,
                              ),
                            ),
                          )
                        : const SizedBox.shrink();
                  }
                },
              ),
            );
          }
        },
      ),
    );
  }

  Widget _buildLoadingShimmer() {
    return ListView.builder(
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        child: orderShimmer(
          height: 100,
          width: MediaQuery.of(context).size.width,
        ),
      ),
      itemCount: 6,
      shrinkWrap: true,
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 200,
            height: 131.77,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/food_restaurant/image123.png'),
              ),
            ),
          ),
          14.ph,
          Text(
            'Oops!',
            style: TextStyle(
              color: ApplicationColours.mainColor,
              fontSize: 20,
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.w600,
            ),
          ),
          const Text(
            'Currently no restaurants found on your near by location!',
            style: TextStyle(
              color: ApplicationColours.darkColor,
              fontSize: 10,
              fontFamily: ApplicationFont.manropeFontFamily,
              fontWeight: FontWeight.w500,
            ),
          ),
          40.ph,
        ],
      ),
    );
  }
}
