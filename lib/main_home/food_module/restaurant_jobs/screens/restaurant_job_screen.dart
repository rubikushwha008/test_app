// ignore_for_file: unnecessary_null_comparison, file_names

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/career_view/screens/CareerView.dart';
import 'package:willcartfood/main_home/food_module/restaurant_jobs/logic/JobPostsModelCubit/JobPostsModel_cubit.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/back_button_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';

class RestaurantJobScreen extends StatelessWidget {
  final Map args;
  const RestaurantJobScreen({Key? key, required this.args}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var jobcount;
    return SafeArea(
      child: Scaffold(
        backgroundColor: ApplicationColours.whiteColor,
        appBar: PreferredSize(
          preferredSize: const Size(double.infinity, 183),
          child: AppBar(
            backgroundColor: ApplicationColours.backColor,
            elevation: 0,
            shape: const OutlineInputBorder(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
                borderSide: BorderSide.none),
            automaticallyImplyLeading: false,
            toolbarHeight: 190,
            leadingWidth: 0,
            titleSpacing: 15,
            title: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                23.3.ph,
                BackBtn.backButton(context),
                12.5.ph,
                Container(
                  height: 110,
                  decoration: BoxDecoration(
                      color: ApplicationColours.whiteColor,
                      borderRadius: BorderRadius.circular(9)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                10.ph,
                                Text(
                                  args['restaurantName'],
                                  style: const TextStyle(
                                    color: ApplicationColours.darkColor,
                                    fontSize: 16,
                                    fontFamily:
                                        ApplicationFont.manropeFontFamily,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                5.ph,
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CircleAvatar(
                                      backgroundColor:
                                          ApplicationColours.mainColor,
                                      radius: 6,
                                      child: const Icon(
                                        Icons.star,
                                        color: ApplicationColours.whiteColor,
                                        size: 8,
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 6,
                                    ),
                                    Text(
                                      args['ratting'],
                                      style: const TextStyle(
                                        color: Color(0xFF616161),
                                        fontSize: 12,
                                        fontFamily:
                                            ApplicationFont.manropeFontFamily,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                                7.ph,
                              ],
                            ),
                            const Spacer(),
                            // const Image(
                            //   image: AssetImage(
                            //     'assets/home_page/Now Hiring.png',
                            //   ),
                            //   width: 60,
                            //   height: 57.69,
                            // ),
                            10.pw
                          ],
                        ),
                        SizedBox(
                          width: 144,
                          child: Text(
                            args['address'],
                            style: const TextStyle(
                              color: Color(0xFF3A3A3A),
                              fontSize: 10,
                              fontFamily: ApplicationFont.manropeFontFamily,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 7,
                        ),
                        SizedBox(
                          width: 95,
                          height: 10,
                          child: Text.rich(
                            TextSpan(
                              children: [
                                const TextSpan(
                                  text: 'Start Date: ',
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 10, 10, 10),
                                    fontSize: 10,
                                    fontFamily:
                                        ApplicationFont.manropeFontFamily,
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                                TextSpan(
                                  text: args['fromTime'],
                                  style: TextStyle(
                                    color: ApplicationColours.mainColor,
                                    fontSize: 10,
                                    fontFamily:
                                        ApplicationFont.manropeFontFamily,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Spacer(),
                        SizedBox(
                          width: 95,
                          height: 10,
                          child: Text.rich(
                            TextSpan(
                              children: [
                                const TextSpan(
                                  text: 'End Date: ',
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 10, 10, 10),
                                    fontSize: 10,
                                    fontFamily:
                                        ApplicationFont.manropeFontFamily,
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                                TextSpan(
                                  text: args['toTime'].toString(),
                                  style: TextStyle(
                                    color: ApplicationColours.mainColor,
                                    fontSize: 10,
                                    fontFamily:
                                        ApplicationFont.manropeFontFamily,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        7.ph
                      ],
                    ),
                  ),
                ),
                25.ph,
              ],
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              const ListTile(
                leading: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Popular Jobs',
                        style: TextStyle(
                          color: ApplicationColours.darkColor,
                          fontSize: 16,
                          fontFamily: ApplicationFont.manropeFontFamily,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                // trailing: Icon(
                //   Icons.search,
                //   color: ApplicationColours.mainColor,
                // ),
              ),
              BlocProvider<JobPostsModelCubit>(
                create: (context) =>
                    JobPostsModelCubit(page: '1', vendorId: args['res_id']),
                child: BlocBuilder<JobPostsModelCubit, JobPostsModelState>(
                  builder: (context, state) {
                    if (state is JobPostsModelLoadedState) {
                      return ListView.builder(
                        itemCount: state.restaurantData.data.results.length,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5),
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => CareerViewScreen(
                                            args: state.restaurantData.data
                                                .results[index].id)));
                              },
                              child: Container(
                                decoration: ShapeDecoration(
                                  color: ApplicationColours.whiteColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  shadows: const [
                                    BoxShadow(
                                      color: Color(0x3F000000),
                                      blurRadius: 4,
                                      offset: Offset(0, 0),
                                      spreadRadius: 0,
                                    )
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        state.restaurantData.data.results[index]
                                            .title,
                                        style: const TextStyle(
                                          color: ApplicationColours.darkColor,
                                          fontSize: 14,
                                          fontFamily:
                                              ApplicationFont.manropeFontFamily,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 5,
                                      ),
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.location_on,
                                            color: Color(
                                              0xff7EC245,
                                            ),
                                            size: 16,
                                          ),
                                          const SizedBox(
                                            width: 4,
                                          ),
                                          Text(
                                            state.restaurantData.data
                                                .results[index].location,
                                            style: const TextStyle(
                                              color:
                                                  ApplicationColours.darkColor,
                                              fontSize: 10,
                                              fontFamily: ApplicationFont
                                                  .manropeFontFamily,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          )
                                        ],
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5),
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.credit_card_sharp,
                                              color: Color(
                                                0xff7EC245,
                                              ),
                                              size: 16,
                                            ),
                                            const SizedBox(
                                              width: 4,
                                            ),
                                            Text(
                                              state.restaurantData.data
                                                  .results[index].exp,
                                              style: const TextStyle(
                                                color: ApplicationColours
                                                    .darkColor,
                                                fontSize: 10,
                                                fontFamily: ApplicationFont
                                                    .manropeFontFamily,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.shopping_bag_outlined,
                                            color: Color(
                                              0xff7EC245,
                                            ),
                                            size: 16,
                                          ),
                                          const SizedBox(
                                            width: 4,
                                          ),
                                          Text(
                                            state.restaurantData.data
                                                .results[index].salary,
                                            style: const TextStyle(
                                              color:
                                                  ApplicationColours.darkColor,
                                              fontSize: 10,
                                              fontFamily: ApplicationFont
                                                  .manropeFontFamily,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          )
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          const Spacer(),
                                          const Text(
                                            'Apply this Job',
                                            style: TextStyle(
                                              color: Color(0xFF7EC245),
                                              fontSize: 10,
                                              fontFamily: ApplicationFont
                                                  .manropeFontFamily,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          Icon(
                                            Icons.arrow_right_alt,
                                            color: ApplicationColours.mainColor,
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    } else {
                      return ListView.builder(
                        itemCount: 4,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5),
                            child: Container(
                              decoration: ShapeDecoration(
                                color: ApplicationColours.whiteColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                shadows: const [
                                  BoxShadow(
                                    color: Color(0x3F000000),
                                    blurRadius: 4,
                                    offset: Offset(0, 0),
                                    spreadRadius: 0,
                                  )
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    buildSimmer1(height: 19, width: 119),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    buildSimmer1(height: 14, width: 91),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 5),
                                      child:
                                          buildSimmer1(height: 14, width: 59),
                                    ),
                                    buildSimmer1(height: 14, width: 59),
                                    Row(
                                      children: [
                                        const Spacer(),
                                        buildSimmer1(height: 14, width: 80),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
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
