// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/logic/restaurant_data_test/restaurant_data_test_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/repository/food_categories_test_repository.dart';
import 'package:willcartfood/main_home/food_module/restaurant_jobs/screens/restaurant_job_screen.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/image_slider.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';
import '../logic/api_bloc/api_cubit.dart';

class AboutRestaurantScreen extends StatefulWidget {
  final String args;
  AboutRestaurantScreen({Key? key, required this.args}) : super(key: key);

  @override
  State<AboutRestaurantScreen> createState() => _AboutRestaurantScreenState();
}

class _AboutRestaurantScreenState extends State<AboutRestaurantScreen> {
  // List imageList = [
  late RestaurantDataTestCubit restaurantDataTestCubit;
  late AboutRestaurantCubit aboutRestaurantCubit;

  @override
  void initState() {
    // TODO: implement initState
    restaurantDataTestCubit =
        RestaurantDataTestCubit(FoodCategoriesTestRepository());
    aboutRestaurantCubit = AboutRestaurantCubit(seoUrl: widget.args);
    restaurantDataTestCubit.fetchRestaurantData(widget.args, 'mobile');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: restaurantDataTestCubit),
        BlocProvider.value(value: aboutRestaurantCubit)
      ],
      child: Scaffold(
        backgroundColor: ApplicationColours.whiteColor,
        appBar: AppBar(
          toolbarHeight: 183,
          titleSpacing: 15,
          leadingWidth: double.infinity,
          automaticallyImplyLeading: false,
          shape: const OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(25),
                bottomLeft: Radius.circular(25)),
          ),
          leading: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                    top: 18.5, right: 15, left: 15, bottom: 13),
                child: Row(
                  children: [
                    // Navigator.pop(context)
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
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Container(
                  decoration: BoxDecoration(
                    color: ApplicationColours.mainColor,
                    borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(25),
                        bottomRight: Radius.circular(25)),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                        color: ApplicationColours.whiteColor,
                        borderRadius: BorderRadius.circular(15)),
                    child: BlocBuilder<RestaurantDataTestCubit,
                        RestaurantDataTestState>(
                      builder: (context, state) {
                        print(
                            "printing arguments from previous scrreen in about page: ${widget.args}");
                        if (state.restaurantAddressData != null) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        10.ph,
                                        Text(
                                          state.restaurantAddressData!
                                              .resturantData.restaurantName,
                                          style: const TextStyle(
                                            color: ApplicationColours.darkColor,
                                            fontSize: 16,
                                            fontFamily: ApplicationFont
                                                .manropeFontFamily,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        if (double.parse(state
                                                .restaurantAddressData!
                                                .resturantData
                                                .rating) >
                                            0)
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 3.5),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  Icons.star,
                                                  color: ApplicationColours
                                                      .orangeColor,
                                                  size: 14,
                                                ),
                                                5.pw,
                                                Text(
                                                  state.restaurantAddressData!
                                                      .resturantData.rating,
                                                  style: const TextStyle(
                                                    color: Color(0xFF616161),
                                                    fontSize: 12,
                                                    fontFamily: ApplicationFont
                                                        .manropeFontFamily,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                const SizedBox(
                                                  width: 4,
                                                ),
                                                if (state
                                                        .restaurantAddressData!
                                                        .resturantData
                                                        .numOfRatings
                                                        .toString() !=
                                                    '0')
                                                  Text(
                                                    '( ${state.restaurantAddressData!.resturantData.numOfRatings.toString()} ratings )',
                                                    style: const TextStyle(
                                                      color: Color(0xFF616161),
                                                      fontSize: 11,
                                                      fontFamily: ApplicationFont
                                                          .manropeFontFamily,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  )
                                              ],
                                            ),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  width: MediaQuery.of(context).size.width,
                                  child: Text(
                                    state.restaurantAddressData!.resturantData
                                        .cuisineTypes,
                                    style: const TextStyle(
                                      color: Color(0xFF3A3A3A),
                                      fontSize: 10,
                                      fontFamily:
                                          ApplicationFont.manropeFontFamily,
                                      fontWeight: FontWeight.w300,
                                      height: 1.5,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 3,
                                  ),
                                ),
                                5.ph,
                                Container(
                                  decoration: BoxDecoration(
                                      color: const Color(0xfff3f3f3),
                                      borderRadius: BorderRadius.circular(5)),
                                  child: Padding(
                                    padding: const EdgeInsets.all(5.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.watch_later_outlined,
                                          color: state.restaurantAddressData!
                                                      .resturantData.isOpened ==
                                                  "Open"
                                              ? ApplicationColours.darkColor
                                              : ApplicationColours.mainColor,
                                          size: 12,
                                        ),
                                        5.pw,
                                        SizedBox(
                                          width: 95,
                                          height: 10,
                                          child: Padding(
                                            padding:
                                                const EdgeInsets.only(top: 1.0),
                                            child: Text(
                                              state
                                                          .restaurantAddressData!
                                                          .resturantData
                                                          .isOpened ==
                                                      "Open"
                                                  ? "Closes at ${state.restaurantAddressData!.resturantData.nextAvailability}"
                                                  : "Opens at ${state.restaurantAddressData!.resturantData.nextAvailability}",
                                              style: TextStyle(
                                                color: state
                                                            .restaurantAddressData!
                                                            .resturantData
                                                            .isOpened ==
                                                        "Open"
                                                    ? ApplicationColours
                                                        .darkColor
                                                    : ApplicationColours
                                                        .mainColor,
                                                fontSize: 8,
                                                fontFamily: ApplicationFont
                                                    .manropeFontFamily,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                10.ph,
                              ],
                            ),
                          );
                        } else {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        buildSimmer1(height: 22, width: 136),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 3.5),
                                          child: buildSimmer1(
                                              height: 16, width: 118),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                buildSimmer1(height: 14, width: 114),
                                5.ph,
                                buildSimmer1(height: 16, width: 120),
                                10.ph
                              ],
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
          backgroundColor: ApplicationColours.mainColor,
          elevation: 0,
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BlocBuilder<RestaurantDataTestCubit, RestaurantDataTestState>(
                builder: (context, state) {
                  if (state.restaurantAddressData != null) {
                    List myList = [];
                    print(
                        "about images length :${state.restaurantAddressData!.resturantData.gallery.length}");
                    for (int i = 0;
                        i <
                            state.restaurantAddressData!.resturantData.gallery
                                .length;
                        i++) {
                      myList.add(state
                          .restaurantAddressData!.resturantData.gallery[i]);
                    }
                    if (state.restaurantAddressData!.resturantData.gallery
                            .length >
                        0) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          11.ph,
                          // const Padding(
                          //   padding: EdgeInsets.symmetric(horizontal: 15),
                          //   child: Text(
                          //     "About Restaurant",
                          //     style: TextStyle(
                          //         fontWeight: FontWeight.bold, fontSize: 14),
                          //   ),
                          // ),
                          ImageSliders(
                            internetImage: false,
                            imageVerticalPadding: 10,
                            imageLength: state.restaurantAddressData!
                                .resturantData.gallery.length,
                            seoUrl: state
                                .restaurantAddressData!.resturantData.seoUrl,
                            image: myList,
                            height: 188,
                            width: double.infinity,
                            defaultDotIndicatorColor: const Color(0xffE0E0E0),
                            dotIndicatorColor: ApplicationColours.mainColor,
                            imageBottomLeft: 10,
                            imageBottomRight: 10,
                            imageTopLeft: 10,
                            imageTopRight: 10,
                            imageHorizontalPadding: 6,
                            viewportFraction: 1,
                            imageLeftPadding: 12,
                          ),
                        ],
                      );
                    } else {
                      return SizedBox.shrink();
                    }
                  } else {
                    return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        child:
                            buildSimmer1(height: 188, width: double.infinity));
                  }
                },
              ),
              10.ph,
              BlocProvider(
                create: (context) => AboutRestaurantCubit(seoUrl: widget.args),
                child: BlocBuilder<AboutRestaurantCubit, ApiState>(
                  builder: (context, state) {
                    if (state is ApiLoadedState) {
                      return Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Icon(
                                          Icons.location_on,
                                          color: ApplicationColours.mainColor,
                                          size: 18,
                                        ),
                                        7.pw,
                                        Text(
                                          "Location",
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                              color: ApplicationColours
                                                  .headingColor),
                                        ),
                                      ],
                                    ),
                                    InkWell(
                                      onTap: () async {
                                        print("object");
                                        if (await Permission
                                            .location.isGranted) {
                                          await MapLauncher.showMarker(
                                            mapType: MapType.google,
                                            coords: Coords(
                                                double.parse(state
                                                    .aboutRestaurantModel
                                                    .data!
                                                    .latitude
                                                    .toString()),
                                                double.parse(state
                                                    .aboutRestaurantModel
                                                    .data!
                                                    .longitude
                                                    .toString())),
                                            title: state.aboutRestaurantModel
                                                .data!.displayAddress,
                                            description: "Delivery Point",
                                          );
                                        } else {
                                          await Permission.location.request();
                                        }
                                      },
                                      child: Card(
                                        color: ApplicationColours.mainColor,
                                        child: const Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 5),
                                          child: Text(
                                            "Directions",
                                            style: TextStyle(
                                                fontSize: 9,
                                                color: ApplicationColours
                                                    .whiteColor),
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                5.ph,
                                Padding(
                                  padding: const EdgeInsets.only(left: 28),
                                  child: Text(
                                    state.aboutRestaurantModel.data
                                            ?.displayAddress ??
                                        " ",
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                ),
                                const Divider(),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.access_time_rounded,
                                      color: ApplicationColours.mainColor,
                                      size: 20,
                                    ),
                                    3.pw,
                                    Text(
                                      "Timings",
                                      style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color:
                                              ApplicationColours.headingColor),
                                    ),
                                  ],
                                ),
                                6.ph,
                              ],
                            ),
                          ),
                          ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: state.aboutRestaurantModel.data
                                ?.businessHours?.length,
                            itemBuilder: (context, index) => Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 3, horizontal: 38),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    state
                                            .aboutRestaurantModel
                                            .data
                                            ?.businessHours?[index]
                                            .displayTimings ??
                                        "Not Here",
                                    style: const TextStyle(
                                      color: ApplicationColours.darkColor,
                                      fontSize: 10,
                                      fontFamily:
                                          ApplicationFont.manropeFontFamily,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    state
                                            .aboutRestaurantModel
                                            .data
                                            ?.businessHours?[index]
                                            .displayWeekName ??
                                        "Not Here",
                                    style: const TextStyle(
                                      color: ApplicationColours.darkColor,
                                      fontSize: 10,
                                      fontFamily:
                                          ApplicationFont.manropeFontFamily,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    } else {
                      return Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    buildSimmer1(height: 28, width: 80),
                                    buildSimmer1(height: 19, width: 65),
                                  ],
                                ),
                                5.ph,
                                Padding(
                                  padding: const EdgeInsets.only(left: 30),
                                  child: buildSimmer1(height: 28, width: 248),
                                ),
                                const Divider(),
                                buildSimmer1(height: 19, width: 80),
                                6.ph,
                              ],
                            ),
                          ),
                          ListView.builder(
                            itemCount: 7,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 3, horizontal: 38),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    buildSimmer1(height: 10, width: 50),
                                    const Spacer(),
                                    buildSimmer1(height: 10, width: 50),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
