import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/widgets.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';

class BannerShimmer extends StatelessWidget {
  const BannerShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
      itemCount: 3,
      options: CarouselOptions(
        height: 140,
        viewportFraction: 1,
        aspectRatio: 16 / 9,
        autoPlay: true,
      ),
      itemBuilder: (context, index, realIndex) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: orderShimmer(
              height: 100,
              width: MediaQuery.of(context).size.width,
            ),
          ),
        );
      },
    );
  }
}
