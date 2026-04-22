import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/internet/logic/cubit/internet_check_cubit.dart';
import 'package:willcartfood/internet/screens/no_internet.dart';
import 'package:willcartfood/main_home/food_module/Load_more_restaurants/logic/test_resto_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/screen/restaurant_view.dart';
import 'package:willcartfood/main_home/food_module/food_common_widgets/search_food_widget.dart';
import 'package:willcartfood/main_home/food_module/food_home/widgets/restaurent_card_widget.dart';
import 'package:willcartfood/main_home/food_module/load_more_filter_restaurents/logic/cubit/filter_resto_load_more_cubit.dart';
import 'package:willcartfood/main_home/food_module/load_more_filter_restaurents/repository/filter_resto_load_more_repository.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/dotted_line_widget.dart';
import 'package:willcartfood/widgets/liner_load_widget.dart';
import 'package:willcartfood/widgets/outlined_custom_button_widget.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';

import '../../common_food/Widgets/network_image.dart';

class FilterRestoLoadMoreScreen extends StatefulWidget {
  final String id;
  final String title;
  final String image;
  const FilterRestoLoadMoreScreen(
      {super.key, required this.id, required this.title, required this.image});

  @override
  State<FilterRestoLoadMoreScreen> createState() =>
      _FilterRestoLoadMoreScreenState();
}

class _FilterRestoLoadMoreScreenState extends State<FilterRestoLoadMoreScreen> {
  final filterListScrollController = ScrollController();
  DateTime? previousEventTime;
  double previousScrollOffset = 0;

  late FilterRestoLoadMoreCubit filterRestoLoadMoreCubit;
  final TextEditingController _searchController = TextEditingController();

  int currentFilterIndex = 0;

  @override
  void initState() {
    filterRestoLoadMoreCubit = FilterRestoLoadMoreCubit(
        context.read<FilterRestoLoadMoreRespository>());
    super.initState();
  }

  bool firstTime = true;
  @override
  void didChangeDependencies() {
    if (firstTime) {
      firstTime = false;
      filterRestoLoadMoreCubit.fetchFilterResto(cuisines: widget.id);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        filterListScrollController.addListener(() {
          filterListScrollController.position.isScrollingNotifier
              .addListener(() {
            if (filterListScrollController.position.maxScrollExtent ==
                filterListScrollController.offset) {
              filterRestoLoadMoreCubit.fetchFilterResto(
                loadMoreData: true,
                deliveryType: sorteddeliverytypeItem,
                cuisines: widget.id,
                foodType: sortedfoodtypeItem,
                sort: sortedItem,
              );
            }

            //Find the scrolling speed
            final currentScrollOffset =
                filterListScrollController.position.pixels;
            final currentTime = DateTime.now();

            previousEventTime = currentTime;
            previousScrollOffset = currentScrollOffset;
          });
        });
      });
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InternetCheckCubit, InternetCheckState>(
      builder: (context, internetCheckState) {
        if (internetCheckState.disconnected) {
          return const NoInterNetScreen();
        } else {
          return MultiBlocProvider(
            providers: [
              BlocProvider.value(value: filterRestoLoadMoreCubit),
            ],
            child: PopScope(
              canPop: true,
              onPopInvoked: (didPop) {
                print("I am Hereeeeee");
                context
                    .read<BusinessListCubit>()
                    .fetchResto(businessDealCategoryId: '0');
                // businessListCubit.fetchResto(
                //   businessDealCategoryId: '0',
                // );
              },
              child: Scaffold(
                backgroundColor: ApplicationColours.whiteColor,
                appBar: AppBar(
                  automaticallyImplyLeading: false,
                  toolbarHeight: 100,
                  leadingWidth: 0,
                  backgroundColor: ApplicationColours.mainColor,
                  title: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.start,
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
                          CommonProximaNovaTextWidget(
                            text: widget.title,
                            color: ApplicationColours.whiteColor,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                          4.ph,
                          const SizedBox(
                            width: 220,
                            child: Text(
                              'Taste the delicious and classy biryani at your\nfavorite spot to make the day special.',
                              style: TextStyle(
                                color: ApplicationColours.whiteColor,
                                fontSize: 8,
                                fontFamily: ApplicationFont.manropeFontFamily,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          25.ph
                        ],
                      ),
                    ],
                  ),
                  actions: [
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                              image: NetworkImage(widget.image),
                              fit: BoxFit.cover)),
                    ),
                    const SizedBox(
                      width: 15,
                    )
                  ],
                  elevation: 0,
                  bottom: PreferredSize(
                    preferredSize: const Size.fromHeight(90),
                    child: Container(
                      height: 90,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 5, horizontal: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                //const Spacer(),
                                OutlinedCustomButton(
                                  child: 'Filter',
                                  color: const Color(0xff5E5E5E),
                                  onPressed: () {
                                    FocusScope.of(context).unfocus();
                                    setState(() {
                                      currentFilterIndex = 0;
                                    });
                                    buildShowModalBottomSheet(
                                        context, widget.id);
                                  },
                                  icon: const AssetImage(
                                      'assets/images/Filter.png'),
                                  size: 14,
                                ),
                                OutlinedCustomButton(
                                  child: 'Sort by',
                                  color: const Color(0xff5E5E5E),
                                  onPressed: () {
                                    FocusScope.of(context).unfocus();
                                    setState(() {
                                      currentFilterIndex = 0;
                                    });
                                    buildShowModalBottomSheet(
                                        context, widget.id);
                                  },
                                  // icon: const AssetImage('assets/images/Drop white.png'),
                                  size: 9,
                                ),
                                OutlinedCustomButton(
                                  child: 'Veg/Non Veg',
                                  color: const Color(0xff5E5E5E),
                                  onPressed: () {
                                    FocusScope.of(context).unfocus();
                                    setState(() {
                                      currentFilterIndex = 1;
                                    });
                                    buildShowModalBottomSheet(
                                        context, widget.id);
                                  },
                                ),
                                OutlinedCustomButton(
                                  child: 'Delivery Type',
                                  color: const Color(0xff5E5E5E),
                                  onPressed: () {
                                    FocusScope.of(context).unfocus();
                                    setState(() {
                                      currentFilterIndex = 2;
                                    });
                                    buildShowModalBottomSheet(
                                        context, widget.id);
                                  },
                                ),
                                // const Spacer(),
                              ],
                            ),
                          ),
                          5.ph,
                          Padding(
                              padding: const EdgeInsets.only(
                                  left: 10.0, right: 10.0),
                              child: SearchFoodWidget(
                                hint: 'Search Food, Restaurant and more',
                                onChanged: (value) {
                                  _searchController.text = value;
                                  filterRestoLoadMoreCubit.fetchFilterResto(
                                      cuisines: widget.id,
                                      searchKey: _searchController.text);
                                },
                              )),
                        ],
                      ),
                    ),
                  ),
                ),
                body: RefreshIndicator(
                  onRefresh: () async {
                    FocusScope.of(context).unfocus();
                    _searchController.text = "";
                    sortedItem = "";
                    sortedfoodtypeItem = "";
                    sorteddeliverytypeItem = "";
                    sortIndex = -1;
                    foodtypeIndex = -1;
                    deliveryTypeIndex = -1;
                    filterRestoLoadMoreCubit.fetchFilterResto(
                      cuisines: widget.id,
                    );
                  },
                  color: ApplicationColours.mainColor,
                  child: BlocBuilder<FilterRestoLoadMoreCubit,
                      FilterRestoLoadMoreState>(
                    builder: (context, filterRestoLoadMoreState) {
                      if (filterRestoLoadMoreState.error != null) {
                        return Text(filterRestoLoadMoreState.error!);
                      } else if (filterRestoLoadMoreState.dataLoading) {
                        return ListView.builder(
                          itemBuilder: (context, index) => Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 2, vertical: 2),
                                  child: buildSimmer1(
                                    height: 100,
                                    width: 127,
                                  ),
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      buildSimmer1(
                                        height: 20,
                                        width: 120,
                                      ),
                                      8.ph,
                                      buildSimmer1(
                                        height: 15,
                                        width: 120,
                                      ),
                                      8.ph,
                                      buildSimmer1(
                                        height: 10,
                                        width: 120,
                                      ),
                                      8.ph,
                                      buildSimmer1(
                                        height: 8,
                                        width: 120,
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          itemCount: 6,
                          shrinkWrap: true,
                        );
                      } else if (filterRestoLoadMoreState
                              .filterRestoResponseDataModel ==
                          null) {
                        return ListView.builder(
                          itemBuilder: (context, index) => Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 2, vertical: 2),
                                  child: buildSimmer1(
                                    height: 100,
                                    width: 127,
                                  ),
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      buildSimmer1(
                                        height: 20,
                                        width: 120,
                                      ),
                                      8.ph,
                                      buildSimmer1(
                                        height: 15,
                                        width: 120,
                                      ),
                                      8.ph,
                                      buildSimmer1(
                                        height: 10,
                                        width: 120,
                                      ),
                                      8.ph,
                                      buildSimmer1(
                                        height: 8,
                                        width: 120,
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          itemCount: 6,
                          shrinkWrap: true,
                        );
                      } else {
                        final logs = filterRestoLoadMoreState
                            .filterRestoResponseDataModel;
                        return logs!.results.isEmpty
                            ? Center(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                        width: 200,
                                        height: 131.77,
                                        decoration: const BoxDecoration(
                                            image: DecorationImage(
                                          image: AssetImage(
                                              'assets/food_restaurant/image123.png'),
                                        ))),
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
                                      'No Restaurants found',
                                      style: TextStyle(
                                        color: ApplicationColours.darkColor,
                                        fontSize: 10,
                                        fontFamily:
                                            ApplicationFont.manropeFontFamily,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    40.ph,
                                  ],
                                ),
                              )
                            : ListView.builder(
                                physics: const BouncingScrollPhysics(),
                                padding: const EdgeInsets.all(3),
                                shrinkWrap: true,
                                controller: filterRestoLoadMoreState
                                            .dataLoading ||
                                        filterRestoLoadMoreState.error != null
                                    ? null
                                    : filterListScrollController,
                                itemCount: logs.results.length + 1,
                                itemBuilder: (context, index) {
                                  if (index < logs.results.length) {
                                    final resto = logs.results[index];
                                    return RestaurantDataWidget(
                                      onTap: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    RestaurantViewScreen(
                                                        arguments:
                                                            resto.seoUrl)));
                                      },
                                      displayImage: resto.displayImage,
                                      restaurantName: resto.restaurantName,
                                      cuisineTypes: resto.cuisineTypes,
                                      rating: resto.rating.toString(),
                                      // distance: resto.distance,
                                      locationName: resto.locationName,
                                      fromTime: resto.fromTime,
                                      toTime: resto.toTime,
                                      offAmount: resto.discountOffer,
                                      offAmountUpto: resto.discountAmoutUpto,
                                      displayAddress: resto.displayAddress,
                                      isOpened: resto.isOpened,
                                      minDeliveryTime: resto.minDeliveryTime,
                                      nextAvailability: resto.nextAvailability,
                                      ordersCount: resto.ordersCount.toString(),
                                      isOnline: resto.isOnline,
                                    );
                                  } else if (logs
                                      .filerRestoPaginationModel.isLastPage) {
                                    return const SizedBox.shrink();
                                  } else {
                                    return const LinerLoadWidget();
                                  }
                                },
                              );
                      }
                    },
                  ),
                ),
              ),
            ),
          );
        }
      },
    );
  }

  List FiltersList = ["Sort", "Veg/Non Veg", "Delivery Type"];
  List sortList = [
    "Low to High Cost",
    "High to Low Cost",
    "Delivery Time",
    "High Rating"
  ];

  List foodTypeList = ["Veg", "Non Veg"];
  List DeliveryTypeList = ["Selfpick", "Delivery"];
  String sortedItem = "";
  String sortedfoodtypeItem = "";
  String sorteddeliverytypeItem = "";

  int sortIndex = -1;
  int foodtypeIndex = -1;
  int deliveryTypeIndex = -1;

  Future<void> buildShowModalBottomSheet(BuildContext context, String id) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xffF1F0F5),
      shape: const OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15), topRight: Radius.circular(15))),
      builder: (BuildContext context) {
        return StatefulBuilder(
            builder: (BuildContext context, StateSetter mystate) {
          return SizedBox(
              height: MediaQuery.of(context).size.height * 0.5,
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 19, right: 16, top: 9),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Filter',
                          style: TextStyle(
                              color: ApplicationColours.darkColor,
                              fontSize: 20,
                              fontFamily: 'Manrope',
                              fontWeight: FontWeight.w700,
                              height: 2),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: InkWell(
                            overlayColor: MaterialStateColor.resolveWith(
                                (states) => Colors.transparent),
                            child: Container(
                              width: 25,
                              height: 25,
                              decoration: const ShapeDecoration(
                                color: ApplicationColours.whiteColor,
                                shape: OvalBorder(),
                                shadows: [
                                  BoxShadow(
                                    color: Color(0x3F000000),
                                    blurRadius: 4,
                                    offset: Offset(0, 0),
                                    spreadRadius: 0,
                                  )
                                ],
                              ),
                              child: const Icon(
                                Icons.close,
                                size: 16,
                              ),
                            ),
                            onTap: () {
                              Navigator.pop(context);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  14.ph,
                  CustomPaint(
                      painter: DottedLinePainter(
                        color: const Color(0xff9A9A9A),
                      ),
                      child: const SizedBox(
                        height: 1,
                        width: double.infinity,
                      )),
                  // 10.ph,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        // color: Colors.amber,
                        width: MediaQuery.of(context).size.width * 0.45,
                        height: MediaQuery.of(context).size.height * 0.32,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 15),
                          child: ListView.builder(
                            itemCount: FiltersList.length,
                            itemBuilder: (context, index) {
                              return InkWell(
                                onTap: () {
                                  mystate(() {
                                    currentFilterIndex = index;
                                  });
                                },
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12),
                                  child: Text(
                                    FiltersList[index],
                                    style: TextStyle(
                                      color: currentFilterIndex == index
                                          ? Colors.green
                                          : Colors.black,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      Container(
                        height: MediaQuery.of(context).size.height * 0.32,
                        color: Colors.grey.shade300,
                        width: 1.5,
                      ),
                      SizedBox(
                          width: MediaQuery.of(context).size.width * 0.53,
                          height: MediaQuery.of(context).size.height * 0.32,
                          // color: Colors.blueGrey,
                          child: currentFilterIndex == 0
                              ? Padding(
                                  padding: const EdgeInsets.only(left: 10),
                                  child: ListView.builder(
                                    itemCount: sortList.length,
                                    itemBuilder: (context, index) {
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12),
                                        child: InkWell(
                                          onTap: () {
                                            mystate(() {
                                              sortIndex = index;
                                              if (sortIndex == 0) {
                                                sortedItem = "low_to_high";
                                              } else if (sortIndex == 1) {
                                                sortedItem = "high_to_low";
                                              } else if (sortIndex == 2) {
                                                sortedItem = "delivery_time";
                                              } else if (sortIndex == 3) {
                                                sortedItem = "rating";
                                              }
                                            });
                                          },
                                          child: Row(
                                            children: [
                                              CircleAvatar(
                                                radius: 9,
                                                backgroundColor:
                                                    Colors.grey.shade300,
                                                child: CircleAvatar(
                                                  backgroundColor:
                                                      const Color(0xffF1F0F5),
                                                  radius: 8,
                                                  child: CircleAvatar(
                                                      radius: 5,
                                                      backgroundColor:
                                                          sortIndex == index
                                                              ? ApplicationColours
                                                                  .mainColor
                                                              : const Color(
                                                                  0xffF1F0F5)),
                                                ),
                                              ),
                                              5.pw,
                                              Text(
                                                sortList[index],
                                                style: const TextStyle(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                )
                              : currentFilterIndex == 1
                                  ? Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: ListView.builder(
                                        itemCount: foodTypeList.length,
                                        itemBuilder: (context, index) {
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12),
                                            child: InkWell(
                                              onTap: () {
                                                mystate(() {
                                                  foodtypeIndex = index;
                                                  if (foodtypeIndex == 0) {
                                                    sortedfoodtypeItem = "Veg";
                                                  } else if (foodtypeIndex ==
                                                      1) {
                                                    sortedfoodtypeItem =
                                                        "Non Veg";
                                                  }
                                                });
                                              },
                                              child: Row(
                                                children: [
                                                  CircleAvatar(
                                                    radius: 9,
                                                    backgroundColor:
                                                        Colors.grey.shade300,
                                                    child: CircleAvatar(
                                                      backgroundColor:
                                                          const Color(
                                                              0xffF1F0F5),
                                                      radius: 8,
                                                      child: CircleAvatar(
                                                          radius: 5,
                                                          backgroundColor:
                                                              foodtypeIndex ==
                                                                      index
                                                                  ? ApplicationColours
                                                                      .mainColor
                                                                  : const Color(
                                                                      0xffF1F0F5)),
                                                    ),
                                                  ),
                                                  5.pw,
                                                  Text(
                                                    foodTypeList[index],
                                                    style: const TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    )
                                  : currentFilterIndex == 2
                                      ? Padding(
                                          padding:
                                              const EdgeInsets.only(left: 10),
                                          child: ListView.builder(
                                            itemCount: DeliveryTypeList.length,
                                            itemBuilder: (context, index) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 12),
                                                child: InkWell(
                                                  onTap: () {
                                                    mystate(() {
                                                      deliveryTypeIndex = index;
                                                      if (deliveryTypeIndex ==
                                                          0) {
                                                        sorteddeliverytypeItem =
                                                            "selfpick";
                                                      } else if (deliveryTypeIndex ==
                                                          1) {
                                                        sorteddeliverytypeItem =
                                                            "delivery";
                                                      }
                                                    });
                                                  },
                                                  child: Row(
                                                    children: [
                                                      CircleAvatar(
                                                        radius: 9,
                                                        backgroundColor: Colors
                                                            .grey.shade300,
                                                        child: CircleAvatar(
                                                          backgroundColor:
                                                              const Color(
                                                                  0xffF1F0F5),
                                                          radius: 8,
                                                          child: CircleAvatar(
                                                              radius: 5,
                                                              backgroundColor: deliveryTypeIndex ==
                                                                      index
                                                                  ? ApplicationColours
                                                                      .mainColor
                                                                  : const Color(
                                                                      0xffF1F0F5)),
                                                        ),
                                                      ),
                                                      5.pw,
                                                      Text(
                                                        DeliveryTypeList[index],
                                                        style: const TextStyle(
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        )
                                      : const SizedBox.shrink())
                    ],
                  ),
                  Container(
                    height: 2,
                    width: double.infinity,
                    color: Colors.grey.shade300,
                  ),
                  2.ph,
                  Row(
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.47,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: MaterialButton(
                            elevation: 0,
                            color: ApplicationColours.whiteColor,
                            onPressed: () {
                              mystate(() {
                                sortIndex = -1;
                                foodtypeIndex = -1;
                                deliveryTypeIndex = -1;
                                sortedItem = "";
                                sorteddeliverytypeItem = "";
                                sortedfoodtypeItem = "";
                              });
                              setState(() {
                                sortIndex = -1;
                                foodtypeIndex = -1;
                                deliveryTypeIndex = -1;
                                sortedItem = "";
                                sorteddeliverytypeItem = "";
                                sortedfoodtypeItem = "";
                              });
                              // Navigator.pop(context);
                            },
                            shape: OutlineInputBorder(
                              borderSide: BorderSide(
                                  width: 1.5, color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            // minWidth: 170,
                            height: 44,
                            child: Text(
                              'Clear Filter',
                              style: TextStyle(
                                  color: ApplicationColours.mainColor),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: MaterialButton(
                            color: ApplicationColours.mainColor,
                            height: 40,
                            onPressed: () {
                              filterRestoLoadMoreCubit.fetchFilterResto(
                                deliveryType: sorteddeliverytypeItem,
                                foodType: sortedfoodtypeItem,
                                sort: sortedItem,
                                cuisines: id,
                              );

                              Navigator.pop(context);
                            },
                            shape: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            // minWidth: 170,
                            child: const Text(
                              'Apply',
                              style: TextStyle(
                                  color: ApplicationColours.whiteColor),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ));
        });
      },
    );
  }
}
