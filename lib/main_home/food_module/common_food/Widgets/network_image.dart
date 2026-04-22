import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:willcartfood/widgets/shimmer.dart';

import '../../../../utility/constant/application_colours.dart';

class NetworkImageWidget extends StatelessWidget {
  final String image;
  final double? height;
  final double? width;
  final BoxFit? fit;
  const NetworkImageWidget(
      {super.key, required this.image, this.height, this.width, this.fit});

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      width: width,
      fit: fit ?? BoxFit.cover,
      height: height,
      imageUrl: image.toString(),
      progressIndicatorBuilder: (context, url, downloadProgress) =>
          //     Shimmer.fromColors(
          //   baseColor: const Color(0xffF8F8FF),
          //   highlightColor: const Color(0xcae7e7ee),
          //   child: Container(
          //     color: Colors.white,
          //   ),
          // ),
          Container(
        decoration: BoxDecoration(color: ApplicationColours.mainColor),
        child: Image.asset(
          'assets/images/trans_logo.png',
          fit: BoxFit.cover,
        ),
      ),
      errorWidget: (context, url, error) => Container(
        decoration: BoxDecoration(color: ApplicationColours.mainColor),
        child: Image.asset(
          'assets/images/trans_logo.png',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
