import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/cms_data_cubit.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen> {
  @override
  void initState() {
    context.read<CmsDataCubit>().fetchCmsInfo();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          titleSpacing: 0,
          backgroundColor: ApplicationColours.backgroundColor,
          elevation: 0,
          automaticallyImplyLeading: false,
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
            'About Us',
            style: TextStyle(
              color: ApplicationColours.headingColor,
              fontSize: 16,
              fontFamily: ApplicationFont.manropeFontFamily,
              fontWeight: FontWeight.w700,
            ),
          )),
      body: BlocBuilder<CmsDataCubit, CmsDataState>(
        builder: (context, cmsDataState) {
          if (cmsDataState.aboutUsDataLoading) {
            return const ThemeSpinner();
          } else if (cmsDataState.aboutUserror != null) {
            return CommonProximaNovaTextWidget(
                text: cmsDataState.aboutUserror!);
          } else {
            if (cmsDataState.aboutUsResponse != null) {
              final cmsdata = cmsDataState.aboutUsResponse!.page;
              return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                  ),
                  child: SingleChildScrollView(
                    child: HtmlWidget(cmsdata.description),
                  ));
            } else {
              return const ThemeSpinner();
            }
          }
        },
      ),
    );
  }
}
