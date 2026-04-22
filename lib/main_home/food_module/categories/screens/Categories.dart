import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/animations/grid_animation.dart';
import 'package:willcartfood/main_home/food_module/food_home/logic/cubit/food_categories_cubit.dart';
import 'package:willcartfood/main_home/food_module/food_home/repository/food_home_repository.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';

import '../../common_food/Widgets/network_image.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriessState();
}

class _CategoriessState extends State<CategoriesScreen> {
  late FoodCategoriesCubit foodCategoriesCubit;

  @override
  void initState() {
    foodCategoriesCubit =
        FoodCategoriesCubit(context.read<FoodHomeRepository>());
    foodCategoriesCubit.fetchHomeCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: foodCategoriesCubit),
      ],
      child: Scaffold(
          backgroundColor: ApplicationColours.whiteColor,
          appBar: PreferredSize(
              preferredSize: const Size(double.infinity, 135),
              child: AppBar(
                automaticallyImplyLeading: false,
                toolbarHeight: 135,
                leadingWidth: 0,
                titleSpacing: 15,
                backgroundColor: ApplicationColours.mainColor,
                title: Column(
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
                      'Categories',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontFamily: ApplicationFont.manropeFontFamily,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    4.ph,
                    const SizedBox(
                      width: 245,
                      child: Text(
                        'Taste the delicious and classy foods at your\nfavorite spot to make day special.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontFamily: ApplicationFont.manropeFontFamily,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    14.ph,
                  ],
                ),
                elevation: 0,
              )),
          body: const SameCategoriesData()),
    );
  }

  // ignore: non_constant_identifier_names
  CategoriesData(
      {required double size, required String image, required String name}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipOval(
          child: NetworkImageWidget(
            image: image,
            width: 65,
            height: 65,
          ),
        ),
        6.ph,
        Text(
          name,
          style: const TextStyle(
            color: ApplicationColours.darkColor,
            fontSize: 10,
            fontFamily: ApplicationFont.manropeFontFamily,
            fontWeight: FontWeight.w500,
          ),
        )
      ],
    );
  }
}

class SameCategoriesData extends StatelessWidget {
  const SameCategoriesData({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(top: 23),
        child: BlocBuilder<FoodCategoriesCubit, FoodCategoriesState>(
          builder: (context, state) {
            if (state.foodCategoriesResponseModel != null) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 40),
                child: GridAnimationBuilder(
                  myList: state.foodCategoriesResponseModel!.categoryData,
                  size: 34,
                  listItemAll: true,
                ),
              );
            } else {
              return GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: 24,
                padding: const EdgeInsets.symmetric(horizontal: 15),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 12,
                  mainAxisExtent: 90,
                  childAspectRatio: 100,
                  maxCrossAxisExtent: 80,
                ),
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      buildSimmer(
                          child: const CircleAvatar(
                        radius: 35,
                      )),
                      6.ph,
                      buildSimmer1(width: 35, height: 7),
                    ],
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }
}
