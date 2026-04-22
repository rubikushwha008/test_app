import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/animated_hide_widget.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';

class BannerSliderWidget extends StatelessWidget {
  final int length;
  final int currentIndex;
  final BoxFit? fit;
  final Function(int index, CarouselPageChangedReason reason)? onPageChanged;
  final String image;
  const BannerSliderWidget(
      {super.key,
      required this.length,
      required this.currentIndex,
      required this.onPageChanged,
      required this.image,
      this.fit});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider.builder(
          itemCount: length,
          options: CarouselOptions(
            height: 154,
            viewportFraction: 1,
            aspectRatio: 16 / 9,
            autoPlay: true,
            onPageChanged: onPageChanged,
          ),
          itemBuilder: (context, index, realIndex) {
            return AnimatedHideWidget(
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: NetworkImageWidget(
                    image: image,
                    width: double.infinity,
                    fit: fit,
                  )),
            );
          },
        ),
        const SizedBox(height: 10),
        AnimatedSmoothIndicator(
          activeIndex: currentIndex,
          count: length,
          effect: const WormEffect(
            dotColor: Colors.grey,
            activeDotColor: ApplicationColours.blackColor,
            dotHeight: 8,
            dotWidth: 8,
          ),
        ),
      ],
    );
  }
}

class BannerSliderPickWidget extends StatelessWidget {
  final int length;
  final int currentIndex;
  final Function(int index, CarouselPageChangedReason reason)? onPageChanged;
  final String image;
  const BannerSliderPickWidget(
      {super.key,
      required this.length,
      required this.currentIndex,
      required this.onPageChanged,
      required this.image});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider.builder(
          itemCount: length,
          options: CarouselOptions(
            height: 154,
            viewportFraction: 1,
            aspectRatio: 16 / 9,
            autoPlay: true,
            onPageChanged: onPageChanged,
          ),
          itemBuilder: (context, index, realIndex) {
            return AnimatedHideWidget(
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: NetworkImageWidget(
                    image: image,
                    fit: BoxFit.contain,
                    width: double.infinity,
                  )),
            );
          },
        ),
        AnimatedSmoothIndicator(
          activeIndex: currentIndex,
          count: length,
          effect: const WormEffect(
            dotColor: Colors.grey,
            activeDotColor: ApplicationColours.blackColor,
            dotHeight: 8,
            dotWidth: 8,
          ),
        ),
      ],
    );
  }
}

class ShimmerBannerWidget extends StatelessWidget {
  const ShimmerBannerWidget({super.key});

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
