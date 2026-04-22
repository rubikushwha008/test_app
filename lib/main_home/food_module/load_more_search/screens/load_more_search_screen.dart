import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/food_common_widgets/search_food_widget.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/logic/cubit/load_more_dish_search_cubit.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/logic/cubit/load_more_search_cubit.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/screens/dish_search_screen.dart';
import 'package:willcartfood/main_home/food_module/load_more_search/screens/search_resto_screen.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';

class LoadMoreSearchScreen extends StatefulWidget {
  const LoadMoreSearchScreen({super.key});

  @override
  State<LoadMoreSearchScreen> createState() => _LoadMoreSearchScreenState();
}

class _LoadMoreSearchScreenState extends State<LoadMoreSearchScreen>
    with TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  int _currentIndex = 0; // Index to keep track of the selected segment
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ApplicationColours.whiteColor,
      appBar: AppBar(
        toolbarHeight: 70,
        titleSpacing: 5,
        backgroundColor: ApplicationColours.backgroundColor,
        elevation: 3,
        automaticallyImplyLeading: false,
        leading: Padding(
          padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 12),
          child: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xffECECEC),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(
                Icons.chevron_left,
                color: ApplicationColours.darkColor,
              ),
            ),
          ),
        ),
        // leading: null,
        title: Padding(
            padding: const EdgeInsets.only(top: 0.0, right: 8),
            child: SearchFoodWidget(
                hint: "Search Food, Restaurant and more",
                onChanged: (value) {
                  setState(() {
                    _searchController.text = value;
                  });
                  if (_searchController.text.length > 2) {
                    if (_currentIndex == 0) {
                      context
                          .read<LoadMoreDishSearchCubit>()
                          .fetchSearchDishes(searchKey: _searchController.text);
                    } else {
                      context.read<LoadMoreSearchCubit>().fetchSearchResto(
                            searchKey: _searchController.text,
                          );
                    }
                  }
                })),

        bottom: _searchController.text.length < 2
            ? const PreferredSize(
                preferredSize: Size.fromHeight(0), child: SizedBox.shrink())
            : PreferredSize(
                preferredSize: const Size.fromHeight(50),
                child: Container(
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.grey, // Choose your border color
                        width: 1.0, // Choose your border width
                      ),
                    ),
                  ),
                  child: TabBar(
                    physics: const ScrollPhysics(),
                    isScrollable: false,
                    controller: _tabController,
                    unselectedLabelColor: Colors.black,
                    unselectedLabelStyle: const TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                    ),
                    indicatorColor: ApplicationColours.mainColor,
                    indicatorSize: TabBarIndicatorSize.label,
                    indicatorWeight: 4,
                    indicatorPadding:
                        const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                    labelColor: ApplicationColours.mainColor,
                    labelStyle: TextStyle(
                      fontSize: 14,
                      color: ApplicationColours.mainColor,
                      fontWeight: FontWeight.w700,
                    ),
                    onTap: (tabIndex) {
                      setState(() {
                        _currentIndex = tabIndex;
                      });
                      switch (tabIndex) {
                        case 0:
                          context
                              .read<LoadMoreDishSearchCubit>()
                              .fetchSearchDishes(
                                  searchKey: _searchController.text);

                          break;
                        case 1:
                          context.read<LoadMoreSearchCubit>().fetchSearchResto(
                                searchKey: _searchController.text,
                              );

                          break;
                      }
                    },
                    tabs: const [
                      Tab(
                        child: Text(
                          "Dishes",
                        ),
                      ),
                      Tab(
                        child: Text("Restaurants"),
                      ),
                    ],
                  ),
                ),
              ),
      ),
      body: _searchController.text.length < 2
          ? const Center(
              child: Icon(
                Icons.search,
                size: 100.0,
                color: Colors.grey,
              ),
            )
          : DefaultTabController(
              initialIndex: 1,
              length: 2,
              child: TabBarView(
                physics: const NeverScrollableScrollPhysics(),
                controller: _tabController,
                children: [
                  DishSearchScreen(
                    searchKey: _searchController.text,
                  ),
                  RestaurentSearchScreen(
                    searchKey: _searchController.text,
                  ),
                ],
              ),
            ),
    );
  }
}
