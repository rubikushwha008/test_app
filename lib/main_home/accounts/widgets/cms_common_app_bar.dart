// ignore_for_file: public_member_api_docs, sort_constructors_first, use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';

class CmsCommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final double? elevation;
  final double? appBarHeight;
  final Widget? flexibleSpace;
  final Future<bool?> Function()? onPop;
  final Function()? supportTap;
  final Function()? backButton;
  final Function()? ontapOnNotifications;

  final bool showBackButton;
  final bool enableBackButtonBackground;

  final Color? backgroundColor;
  final Color? leadingColor;
  final bool? centerTitle;
  final double? titleSpacing;

  const CmsCommonAppBar({
    super.key,
    this.title,
    this.elevation,
    this.appBarHeight,
    this.onPop,
    this.supportTap,
    this.ontapOnNotifications,
    this.backButton,
    this.showBackButton = true,
    this.flexibleSpace,
    this.backgroundColor,
    this.leadingColor,
    this.titleSpacing = 0,
    this.centerTitle = false,
    this.enableBackButtonBackground = false,
  });

  @override
  Size get preferredSize =>
      Size.fromHeight(appBarHeight ?? AppBar().preferredSize.height);

  @override
  PreferredSizeWidget build(BuildContext context) => AppBar(
        elevation: elevation ?? 0,
        title: title,
        titleSpacing: titleSpacing,
        centerTitle: centerTitle,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarBrightness: Brightness.light,
          statusBarIconBrightness: Brightness.dark,
        ),
        backgroundColor: backgroundColor ?? Colors.transparent,
        automaticallyImplyLeading: showBackButton,
        leading: showBackButton
            ? IconButton(
                onPressed: backButton,
                icon: SvgPicture.asset(SVGAssetsImages.leftArrow))
            : null,
        flexibleSpace: flexibleSpace,
      );
}

class IOSBackButton extends StatelessWidget {
  final bool enableBackground;
  final Future<bool?> Function()? onPop;

  const IOSBackButton({
    super.key,
    this.enableBackground = true,
    this.onPop,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        bool allowPop = true;
        if (onPop != null) {
          await onPop!().then((value) {
            if (value != null) {
              allowPop = value;
            }
          });
        }
        if (allowPop) {
          Navigator.pop(context);
        }
      },
      child: enableBackground
          ? Container(
              margin: const EdgeInsets.all(10),
              height: 20,
              width: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey.shade200,
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.arrow_back_ios_new,
                size: 15,
                color: ApplicationColours.backColor,
              ),
            )
          : const Icon(
              Icons.arrow_back_ios_new,
              size: 20,
              color: ApplicationColours.backColor,
            ),
    );
  }
}
