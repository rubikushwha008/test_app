import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/screen/restaurant_view.dart';
import 'package:willcartfood/main_home/food_module/food_home/widgets/restaurent_card_widget.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

import '../../../../widgets/back_button_widget.dart';
import '../logic/offers_view_cubit.dart';
import '../logic/offers_view_state.dart';

class OfferDetails extends StatelessWidget {
  final String args;
  const OfferDetails({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: Padding(
            padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 13),
            child: BackBtn.backButton(context),
          ),
          titleSpacing: 0,
          elevation: 0,
          backgroundColor: const Color(0xffffffff),
          title: const Text(
            'Offers',
            style: TextStyle(
              color: ApplicationColours.darkColor,
              fontSize: 16,
              fontFamily: ApplicationFont.manropeFontFamily,
              fontWeight: FontWeight.w600,
            ),
          )),
      body: BlocProvider<OffersBannersViewModelCubit>(
          create: (context) => OffersBannersViewModelCubit(offerid: args),
          child:
              BlocBuilder<OffersBannersViewModelCubit, OffersBannersViewState>(
                  builder: (context, state) {
            if (state is OffersBannersViewModelLoadedState) {
              return RefreshIndicator(
                onRefresh: () async {
                  OffersBannersViewModelCubit(offerid: args);
                },
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      NetworkImageWidget(
                        image: state.offersbannersViewData.bannerImage,
                        height: 161,
                        width: double.infinity,
                        fit: BoxFit.fill,
                      ),
                      ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: state.offersbannersViewData.data.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return RestaurantDataWidget(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            RestaurantViewScreen(
                                                arguments: state
                                                    .offersbannersViewData
                                                    .data[index]
                                                    .seoUrlForMobile!)));
                              },
                              displayImage: state.offersbannersViewData
                                  .data[index].displayImage,
                              restaurantName: state.offersbannersViewData
                                  .data[index].restaurantName,
                              cuisineTypes: state.offersbannersViewData
                                  .data[index].cuisineTypes,
                              rating: state
                                  .offersbannersViewData.data[index].rating
                                  .toString(),
                              // distance: state
                              //     .offersbannersViewData.data[index].distance
                              //     .toString(),
                              locationName: state.offersbannersViewData
                                  .data[index].locationName,
                              fromTime: state
                                  .offersbannersViewData.data[index].fromTime
                                  .toString(),
                              toTime: state
                                  .offersbannersViewData.data[index].toTime
                                  .toString(),
                              displayAddress: state.offersbannersViewData
                                  .data[index].displayAddress,
                              isOpened: state
                                  .offersbannersViewData.data[index].isOpened,
                              minDeliveryTime: state.offersbannersViewData
                                  .data[index].minDeliveryTime
                                  .toString(),
                              nextAvailability: state.offersbannersViewData
                                  .data[index].nextAvailability,
                              ordersCount: state
                                  .offersbannersViewData.data[index].ordersCount
                                  .toString(),
                              isOnline: state
                                  .offersbannersViewData.data[index].isOnline!);
                        },
                      )
                    ],
                  ),
                ),
              );
            }
            return const Center(
              child: ThemeSpinner(),
            );
          })),
    );
  }
}
