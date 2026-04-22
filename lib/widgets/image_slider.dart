import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/model/restaurant_model.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/screen/restaurant_view.dart';
import 'package:willcartfood/main_home/food_module/food_home/logic/home_banners/cubit/food_home_banners_cubit.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';

class ImageSliders extends StatelessWidget {
  Color dotIndicatorColor;
  Color defaultDotIndicatorColor;
  Color backgroundColor;
  int imageLength;
  String seoUrl;
  List image;
  double imageBottomLeft;
  double imageBottomRight;
  double imageTopRight;
  double imageTopLeft;
  double cardBottomLeft;
  double cardBottomRight;
  double cardTopRight;
  double cardTopLeft;
  double height;
  double width;
  double viewportFraction;
  double imageHorizontalPadding;
  double imageVerticalPadding;
  double imageLeftPadding;
  bool internetImage;

  ImageSliders({
    Key? key,
    required this.imageLength,
    required this.image,
    required this.seoUrl,
    required this.height,
    required this.width,
    this.dotIndicatorColor = ApplicationColours.darkColor,
    this.internetImage = false,
    this.defaultDotIndicatorColor = Colors.green,
    this.backgroundColor = ApplicationColours.whiteColor,
    this.imageBottomLeft = 0.0,
    this.imageBottomRight = 0.0,
    this.imageTopRight = 0.0,
    this.imageTopLeft = 0.0,
    this.cardBottomLeft = 0.0,
    this.cardBottomRight = 0.0,
    this.cardTopRight = 0.0,
    this.cardTopLeft = 0.0,
    this.viewportFraction = 1.0,
    this.imageHorizontalPadding = 0.0,
    this.imageVerticalPadding = 0.0,
    this.imageLeftPadding = 0.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List myList = [];
    myList.addAll(image);
    final blocProvider = context.read<ImageSliderCubit>();
    print("images list : ${myList}");
    int changeValue = 0;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(cardBottomLeft),
          bottomRight: Radius.circular(cardBottomRight),
        ),
        color: backgroundColor,
      ),
      height: height,
      width: width,
      child: Column(
        children: [
          SizedBox(
            height: height - 20,
            child: PageView.builder(
              controller: PageController(
                viewportFraction: viewportFraction,
              ),
              clipBehavior: Clip.antiAliasWithSaveLayer,
              padEnds: false,
              itemCount: imageLength,
              onPageChanged: (value) {
                changeValue = value;
                blocProvider.addSlide(value);
              },
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    // Navigator.push(
                    //     context,
                    //     MaterialPageRoute(
                    //         builder: (context) =>
                    //             RestaurantViewScreen(arguments: seoUrl)));
                  },
                  child: Padding(
                    padding: EdgeInsets.only(
                        left: index == 0 ? imageLeftPadding : 0, right: 0),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: imageHorizontalPadding,
                          vertical: imageVerticalPadding),
                      child: Container(
                        height: 250,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(imageBottomLeft),
                              bottomRight: Radius.circular(imageBottomRight),
                              topRight: Radius.circular(imageTopRight),
                              topLeft: Radius.circular(imageTopLeft),
                            ),
                            image: DecorationImage(
                                image: internetImage == false
                                    ? NetworkImage(myList[index].image)
                                        as ImageProvider<Object>
                                    : AssetImage(image[index])
                                        as ImageProvider<Object>,
                                fit: BoxFit.cover)),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          BlocBuilder<ImageSliderCubit, int>(
            builder: (context, state) {
              return Center(
                  child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (int i = 0; i < imageLength; i++) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: Container(
                        height: changeValue == i ? 8 : 6,
                        width: changeValue == i ? 8 : 6,
                        decoration: BoxDecoration(
                            color: changeValue == i
                                ? dotIndicatorColor
                                : defaultDotIndicatorColor,
                            borderRadius: BorderRadius.circular(15)),
                      ),
                    ),
                  ]
                ],
              ));
            },
          ),
        ],
      ),
    );
  }
}

class RestaurantOfferBanners extends StatelessWidget {
  Color dotIndicatorColor;
  Color defaultDotIndicatorColor;
  Color backgroundColor;
  int imageLength;
  List<TestOfferBanner> image;
  double imageBottomLeft;
  double imageBottomRight;
  double imageTopRight;
  double imageTopLeft;
  double cardBottomLeft;
  double cardBottomRight;
  double cardTopRight;
  double cardTopLeft;
  double height;
  double width;
  double viewportFraction;
  double imageHorizontalPadding;
  double imageVerticalPadding;
  double imageLeftPadding;
  bool internetImage;

  RestaurantOfferBanners({
    Key? key,
    required this.imageLength,
    required this.image,
    required this.height,
    required this.width,
    this.dotIndicatorColor = ApplicationColours.darkColor,
    this.internetImage = false,
    this.defaultDotIndicatorColor = Colors.green,
    this.backgroundColor = ApplicationColours.whiteColor,
    this.imageBottomLeft = 0.0,
    this.imageBottomRight = 0.0,
    this.imageTopRight = 0.0,
    this.imageTopLeft = 0.0,
    this.cardBottomLeft = 0.0,
    this.cardBottomRight = 0.0,
    this.cardTopRight = 0.0,
    this.cardTopLeft = 0.0,
    this.viewportFraction = 1.0,
    this.imageHorizontalPadding = 0.0,
    this.imageVerticalPadding = 0.0,
    this.imageLeftPadding = 0.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List myList = [];
    myList.addAll(image);
    final blocProvider = context.read<ImageSliderCubit>();
    int changeValue = 0;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(cardBottomLeft),
          bottomRight: Radius.circular(cardBottomRight),
        ),
        color: backgroundColor,
      ),
      height: height,
      width: width,
      child: Column(
        children: [
          SizedBox(
            height: height - 20,
            child: PageView.builder(
              controller: PageController(
                viewportFraction: viewportFraction,
              ),
              clipBehavior: Clip.antiAliasWithSaveLayer,
              padEnds: false,
              itemCount: imageLength,
              onPageChanged: (value) {
                changeValue = value;
                blocProvider.addSlide(value);
              },
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(
                      left: index == 0 ? imageLeftPadding : 0, right: 0),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: imageHorizontalPadding,
                        vertical: imageVerticalPadding),
                    child: Container(
                      height: 150,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(imageBottomLeft),
                            bottomRight: Radius.circular(imageBottomRight),
                            topRight: Radius.circular(imageTopRight),
                            topLeft: Radius.circular(imageTopLeft),
                          ),
                          image: DecorationImage(
                              image: NetworkImage(image[index].image)
                                  as ImageProvider<Object>,
                              fit: BoxFit.fill)),
                    ),
                  ),
                );
              },
            ),
          ),
          BlocBuilder<ImageSliderCubit, int>(
            builder: (context, state) {
              return Center(
                  child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (int i = 0; i < imageLength; i++) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: Container(
                        height: changeValue == i ? 8 : 6,
                        width: changeValue == i ? 8 : 6,
                        decoration: BoxDecoration(
                            color: changeValue == i
                                ? dotIndicatorColor
                                : defaultDotIndicatorColor,
                            borderRadius: BorderRadius.circular(15)),
                      ),
                    ),
                  ]
                ],
              ));
            },
          ),
        ],
      ),
    );
  }
}
