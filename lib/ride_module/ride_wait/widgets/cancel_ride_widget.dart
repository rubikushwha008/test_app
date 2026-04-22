import 'package:flutter/material.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';

void cancelRideDialog(
    BuildContext context, void Function() onTap, void Function() onSearchTap) {
  showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.black.withOpacity(0.5),
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (BuildContext buildContext, Animation animation,
        Animation secondaryAnimation) {
      return PopScope(
        canPop: false,
        child: Center(
          child: Container(
            height: 160,
            width: MediaQuery.of(context).size.width,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(8)),
            child: Scaffold(
              body: Padding(
                padding: const EdgeInsets.only(
                    top: 15.0, left: 15.0, right: 15.0, bottom: 10.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: onTap,
                          child: const Icon(
                            Icons.close,
                            color: Colors.red,
                            size: 15,
                          ),
                        ),
                      ],
                    ),
                    const CommonProximaNovaTextWidget(
                      text:
                          'Sorry for Inconvenience!  No riders are available at your Location for some time Please look in some other time.',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                    20.ph,
                    Row(
                      children: [
                        // Expanded(
                        //     child: ElevatedButton(
                        //   style: ElevatedButton.styleFrom(
                        //     backgroundColor: Colors.white,
                        //     shadowColor: Colors.transparent,
                        //     minimumSize: const Size.fromHeight(42),
                        //     side: const BorderSide(
                        //         width: 1, // the thickness
                        //         color: Colors.black // the color of the border
                        //         ),
                        //     shape: RoundedRectangleBorder(
                        //       borderRadius: BorderRadius.circular(8),
                        //     ), // NEW
                        //   ),
                        //   onPressed: onTap,
                        //   child: const CommonProximaNovaTextWidget(
                        //       text: "Ok", color: Colors.black),
                        // )),
                        // 10.pw,
                        Expanded(
                            child: ThemeElevatedButton(
                          buttonName: "Search Again",
                          height: 42,
                          onPressed: onSearchTap,
                        ))
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
    transitionBuilder: (_, anim, __, child) {
      Tween<Offset> tween;
      if (anim.status == AnimationStatus.reverse) {
        tween = Tween(begin: const Offset(-1, 0), end: Offset.zero);
      } else {
        tween = Tween(begin: const Offset(1, 0), end: Offset.zero);
      }

      return SlideTransition(
        position: tween.animate(anim),
        child: FadeTransition(
          opacity: anim,
          child: child,
        ),
      );
    },
  );
}
