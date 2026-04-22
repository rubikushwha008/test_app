import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:willcartfood/main_home/food_module/food_common_widgets/banners_slider_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';

class MainHomeShimmerWidget extends StatelessWidget {
  const MainHomeShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ShimmerBannerWidget(),
        20.ph,
        Expanded(
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: 4, // Update itemCount
            semanticChildCount: 2,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              mainAxisExtent: MediaQuery.of(context).size.height * 0.26,
              crossAxisCount: 2,
            ),

            itemBuilder: (context, index) {
              return orderShimmer(
                height: MediaQuery.of(context).size.height * 0.26,
                width: MediaQuery.of(context).size.width,
              );
            },
          ),
        ),
      ],
    );
  }
}
