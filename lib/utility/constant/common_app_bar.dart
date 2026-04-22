// ignore_for_file: public_member_api_docs, sort_constructors_first, use_build_context_synchronously
import 'package:clarity_flutter/clarity_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:willcartfood/authentication/screens/sign_up_screen.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/featch_profile_data_cubit.dart';
import 'package:willcartfood/main_home/accounts/screens/eddit_profile.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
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
  final List<Widget>? actions;
  final Color? backgroundColor;
  final Color? leadingColor;
  final bool? centerTitle;
  final double? titleSpacing;
  final Widget? bottom;
  const CommonAppBar({
    super.key,
    this.title,
    this.elevation,
    this.appBarHeight,
    this.onPop,
    this.supportTap,
    this.ontapOnNotifications,
    this.backButton,
    this.showBackButton = true,
    this.actions,
    this.flexibleSpace,
    this.backgroundColor,
    this.leadingColor,
    this.titleSpacing = 0,
    this.centerTitle = false,
    this.enableBackButtonBackground = false,
    this.bottom,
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
        actions: [
          InkWell(
            onTap: supportTap,
            child: Container(
                height: 30,
                width: 30,
                decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: ApplicationColours.blackColor,
                        blurRadius: 2.0,
                      ),
                    ]),
                child: SvgPicture.asset(SVGAssetsImages.supportIcon)),
          ),
          InkWell(
            onTap: ontapOnNotifications,
            child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 6),
                height: 30,
                width: 30,
                decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: ApplicationColours.blackColor,
                        blurRadius: 2.0,
                      ),
                    ]),
                child: SvgPicture.asset(SVGAssetsImages.notificationIcon)),
          ),
          BlocConsumer<FeatchProfileDataCubit, FeatchProfileDataState>(
            // listenWhen: (previous, current) =>
            //     previous.profileDataModel != current.profileDataModel,
            listener: (context, state) async {
              final profileData = state.profileDataModel;

              if (profileData.mobile.isEmpty) return;

              final prefs = await SharedPreferences.getInstance();
              final isSet = prefs.getBool('clarity_user_set') ?? false;

              if (!isSet) {
                Clarity.setCustomUserId(profileData.mobile);
                await prefs.setBool('clarity_user_set', true);
              }
            },
            builder: (context, featchProfileDataState) {
              if (featchProfileDataState.dataLoading) {
                return Container(
                    margin: const EdgeInsets.only(right: 10),
                    height: 30,
                    width: 30,
                    decoration: const BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.circle,
                    ),
                    child: const ThemeSpinner(
                      color: ApplicationColours.whiteColor,
                      size: 20,
                    ));
              } else if (featchProfileDataState.error != null) {
                return InkWell(
                  onTap: () {
                    ThemeToast.errorToast(
                        'Something went worng${featchProfileDataState.error}');
                    // GoRouter.of(context).pushNamed(SignUpScreen.routeName);
                  },
                  child: Container(
                      margin: const EdgeInsets.only(right: 10),
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        color: ApplicationColours.mainColor,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.error,
                        color: Colors.white,
                      )),
                );
              } else {
                final profileData = featchProfileDataState.profileDataModel;

                String formattedName = '';
                if (profileData.customerName.isNotEmpty) {
                  final nameParts = profileData.customerName.split(' ');
                  if (nameParts.length == 1) {
                    // If only one word, take the first letter
                    formattedName = nameParts[0][0].toUpperCase();
                  } else {
                    // If multiple words, take the first letter of each word
                    formattedName =
                        nameParts.map((part) => part[0].toUpperCase()).join('');
                  }
                  // Take only the first two characters
                  if (formattedName.length > 1) {
                    formattedName = formattedName.substring(0, 2);
                  }
                }

                return InkWell(
                  onTap: () {
                    if (profileData.mobile == 'guest user') {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => SignUpScreen()));
                      //GoRouter.of(context).pushNamed(SignUpScreen.routeName);
                    } else {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => EditProfileScreen(
                                  userName: featchProfileDataState
                                      .profileDataModel.customerName,
                                  phoneNumber: featchProfileDataState
                                      .profileDataModel.mobile,
                                  emailAddress: featchProfileDataState
                                      .profileDataModel.email)));
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 10),
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: ApplicationColours.mainColor,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: featchProfileDataState.profileDataModel.image != ''
                          ? ClipRRect(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(50)),
                              child: NetworkImageWidget(
                                  height: 30,
                                  width: 30,
                                  image: featchProfileDataState
                                      .profileDataModel.image,
                                  fit: BoxFit.cover),
                            )
                          : CommonProximaNovaTextWidget(
                              text: formattedName,
                              color: ApplicationColours.whiteColor,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                    ),
                  ),
                );
              }
            },
          ),
        ],
        bottom: bottom != null
            ? PreferredSize(
                preferredSize: Size.fromHeight(AppBar().preferredSize.height),
                child: bottom!,
              )
            : null,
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
          //GoRouter.of(context).pop();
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
