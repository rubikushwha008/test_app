import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/cms_data_cubit.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

class PravicyPolicyScreen extends StatefulWidget {
  const PravicyPolicyScreen({super.key});

  @override
  State<PravicyPolicyScreen> createState() => _PravicyPolicyScreenState();
}

class _PravicyPolicyScreenState extends State<PravicyPolicyScreen> {
  @override
  void initState() {
    context.read<CmsDataCubit>().fetchPrevicyPolicyInfo();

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
            'Privacy Policy',
            style: TextStyle(
              color: ApplicationColours.headingColor,
              fontSize: 16,
              fontFamily: ApplicationFont.manropeFontFamily,
              fontWeight: FontWeight.w700,
            ),
          )),
      body: BlocBuilder<CmsDataCubit, CmsDataState>(
        builder: (context, cmsDataState) {
          if (cmsDataState.privacyDataLoading) {
            return const ThemeSpinner();
          } else if (cmsDataState.privacyerror != null) {
            return CommonProximaNovaTextWidget(
                text: cmsDataState.privacyerror!);
          } else {
            if (cmsDataState.privacyPolicyResponseModel != null) {
              final cmsdata = cmsDataState.privacyPolicyResponseModel;
              return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                  ),
                  child: SingleChildScrollView(
                    child: HtmlWidget(cmsdata!.page.description),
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
