// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:willcartfood/onboarding/models/onboarding_model.dart';
import 'package:willcartfood/widgets/onboarding_page_view_widget.dart';

class OnboardingWidget extends StatelessWidget {
  final List<OnboardingModel> onBoardingModel;
  final PageController _pageController = PageController(initialPage: 0);

  OnboardingWidget({super.key, required this.onBoardingModel});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: PageView(
        physics: const ClampingScrollPhysics(),
        controller: _pageController,
        onPageChanged: (int index) {},
        children: List.generate(
          onBoardingModel.length,
          (index) => ListView(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 5,
                  vertical: 10,
                ),
                child: OnBoardindPageView(
                  page: onBoardingModel[index],
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: SmoothPageIndicator(
                  controller: _pageController,
                  count: onBoardingModel.length,
                  effect: const WormEffect(
                    paintStyle: PaintingStyle.fill,
                    strokeWidth: 2,
                    radius: 10,
                    spacing: 8,
                    dotHeight: 8,
                    dotWidth: 8,
                    dotColor: Colors.grey,
                    activeDotColor: Colors.black,
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
