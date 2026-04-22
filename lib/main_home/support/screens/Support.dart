// ignore_for_file: file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/over_scroll_off_widget.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';
import 'package:url_launcher/url_launcher.dart';

import '../logic/support_data_cubit.dart';
import '../logic/support_data_state.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ApplicationColours.backgroundColor,
        appBar: AppBar(
            backgroundColor: ApplicationColours.backgroundColor,
            elevation: 0,
            automaticallyImplyLeading: false,
            titleSpacing: 0,
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              child: InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xffECECEC),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Icon(
                    Icons.chevron_left,
                    color: ApplicationColours.darkColor,
                  ),
                ),
              ),
            ),
            title: Text(
              'Support',
              style: TextStyle(
                color: ApplicationColours.headingColor,
                fontSize: 16,
                fontFamily: ApplicationFont.manropeFontFamily,
                fontWeight: FontWeight.w700,
              ),
            )),
        body: BlocProvider<SupportCubit>(
            create: (context) => SupportCubit(),
            child: BlocBuilder<SupportCubit, SupportApiState>(
                builder: (context, state) {
              if (state is SupportApiLoadedState) {
                return OverScrollOff(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          50.ph,
                          Image.asset(
                            PNGAssetsImages.support,
                            width: double.infinity,
                            height: 211.67,
                          ),
                          25.45.ph,
                          const Center(
                            child: Text(
                              'We are here to help so please get\ninto touch with us.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: ApplicationColours.darkColor,
                                fontSize: 18,
                                fontFamily: ApplicationFont.manropeFontFamily,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          26.ph,
                          InkWell(
                            onTap: () {
                              launch("tel:${state.Supportdata.contactNumber}");
                            },
                            child: buildContainer(
                                icon: PNGAssetsImages.supportCall,
                                title: 'Phone Number',
                                subTitle: state.Supportdata.contactNumber),
                          ),
                          12.ph,
                          InkWell(
                            onTap: () {
                              final Uri emailLaunchUri = Uri(
                                scheme: 'mailto',
                                path: state.Supportdata.contactEmail,
                              );
                              launchUrl(emailLaunchUri);
                            },
                            child: buildContainer(
                                icon: PNGAssetsImages.supportEmail,
                                title: 'Email',
                                subTitle: state.Supportdata.contactEmail),
                          ),
                          12.ph,
                          buildContainer(
                              icon: PNGAssetsImages.supportLocation,
                              title: 'Location',
                              subTitle: state.Supportdata.address),
                        ],
                      ),
                    ),
                  ),
                );
              }

              return const Center(
                child: ThemeSpinner(),
              );
            })));
  }

  Container buildContainer(
      {required String icon, required String title, required String subTitle}) {
    return Container(
      width: double.infinity,
      height: 75,
      decoration: ShapeDecoration(
        color: ApplicationColours.whiteColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        shadows: const [
          BoxShadow(
            color: Color(0x3F000000),
            blurRadius: 4,
            offset: Offset(0, 0),
            spreadRadius: 0,
          )
        ],
      ),
      child: Row(
        children: [
          10.pw,
          Container(
            width: 60,
            height: 60,
            decoration: ShapeDecoration(
              color: const Color(0xFFfcebcc),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9)),
            ),
            child: SizedBox(
              width: 20,
              height: 20,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                child: Image.asset(
                  icon,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          10.pw,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: ApplicationColours.darkColor,
                  fontSize: 12,
                  fontFamily: ApplicationFont.manropeFontFamily,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                subTitle,
                style: const TextStyle(
                  color: Color(0xFF6A6A6A),
                  fontSize: 14,
                  fontFamily: ApplicationFont.manropeFontFamily,
                  fontWeight: FontWeight.w400,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
