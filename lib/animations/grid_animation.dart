import 'package:flutter/material.dart';
import 'package:willcartfood/main_home/food_module/load_more_filter_restaurents/screens/load_more_filter_resto_screen.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/bounce_animation_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

import '../main_home/food_module/common_food/Widgets/network_image.dart';

// ignore: must_be_immutable
class GridAnimationBuilder extends StatefulWidget {
  GridAnimationBuilder(
      {super.key, required this.myList, this.size, required this.listItemAll});
  double? size;
  List myList;
  bool listItemAll;
  @override
  State<GridAnimationBuilder> createState() => _GridAnimationBuilderState();
}

class _GridAnimationBuilderState extends State<GridAnimationBuilder>
    with SingleTickerProviderStateMixin {
  AnimationController? animationController;
  bool multiple = true;

  @override
  void initState() {
    animationController = AnimationController(
        duration: const Duration(milliseconds: 400), vsync: this);
    super.initState();
  }

  Future<bool> getData() async {
    await Future<dynamic>.delayed(const Duration(milliseconds: 0));
    return true;
  }

  @override
  void dispose() {
    animationController?.dispose();
    super.dispose();
  }

  int itemCount = 0;
  @override
  Widget build(BuildContext context) {
    if (!widget.listItemAll) {
      if (widget.myList.length > 16) {
        itemCount = 16;
      } else {
        itemCount = widget.myList.length;
      }
    } else {
      itemCount = widget.myList.length;
    }

    return FutureBuilder<bool>(
      future: getData(),
      builder: (BuildContext context, AsyncSnapshot<bool> snapshot) {
        if (!snapshot.hasData) {
          return const SizedBox();
        } else {
          return FutureBuilder<bool>(
            future: getData(),
            builder: (BuildContext context, AsyncSnapshot<bool> snapshot) {
              if (!snapshot.hasData) {
                return const SizedBox();
              } else {
                return GridView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.only(top: 0, left: 12, right: 12),
                  physics: const NeverScrollableScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 16.0,
                    crossAxisSpacing: 8.0,
                    childAspectRatio: .8,
                  ),
                  children: List<Widget>.generate(
                    itemCount,
                    (int index) {
                      final int count = widget.myList.length;
                      final Animation<double> animation =
                          Tween<double>(begin: 0.0, end: 1.0).animate(
                        CurvedAnimation(
                          parent: animationController!,
                          curve: Interval((1 / count) * index, 1.0,
                              curve: Curves.fastOutSlowIn),
                        ),
                      );
                      animationController?.forward();
                      return AnimatedBuilder(
                        animation: animationController!,
                        builder: (BuildContext context, Widget? child) {
                          if (!widget.listItemAll) {
                            if (index < 16) {
                              return buildFadeTransition(
                                  animation, context, index);
                            }
                            return Container();
                          } else {
                            return buildFadeTransition(
                                animation, context, index);
                          }
                        },
                      );
                    },
                  ),
                );
              }
            },
          );
        }
      },
    );
  }

  FadeTransition buildFadeTransition(
      Animation<double> animation, BuildContext context, int index) {
    return FadeTransition(
      opacity: animation,
      child: Transform(
        transform:
            Matrix4.translationValues(0.0, 50 * (1.0 - animation.value), 0.0),
        child: BouncingWidget(
          add: true,
          child: InkWell(
            overlayColor:
                MaterialStateColor.resolveWith((states) => Colors.transparent),
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => FilterRestoLoadMoreScreen(
                          id: widget.myList[index].id,
                          title: widget.myList[index].name,
                          image: widget.myList[index].image)));
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipOval(
                  child: NetworkImageWidget(
                    image: widget.myList[index].image,
                    width: 65,
                    height: 65,
                  ),
                ),
                5.ph,
                Text(
                  widget.myList[index].name ?? "Not Name",
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  style: const TextStyle(
                    overflow: TextOverflow.ellipsis,
                    color: ApplicationColours.darkColor,
                    fontSize: 10,
                    fontFamily: ApplicationFont.manropeFontFamily,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
