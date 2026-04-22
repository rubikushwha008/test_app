import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/cms_data_cubit.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

class TermsAndConditionsScreen extends StatefulWidget {
  const TermsAndConditionsScreen({super.key});
  static const routeName = 'termsandcondictions';

  @override
  State<TermsAndConditionsScreen> createState() =>
      _TermsAndConditionsScreenState();
}

class _TermsAndConditionsScreenState extends State<TermsAndConditionsScreen> {
  @override
  void initState() {
    context.read<CmsDataCubit>().fetchTermsAndCondiInfo();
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
            'Terms and Conditions',
            style: TextStyle(
              color: ApplicationColours.headingColor,
              fontSize: 16,
              fontFamily: ApplicationFont.manropeFontFamily,
              fontWeight: FontWeight.w700,
            ),
          )),
      body: BlocBuilder<CmsDataCubit, CmsDataState>(
        builder: (context, cmsDataState) {
          if (cmsDataState.termsDataLoading) {
            return const ThemeSpinner();
          } else if (cmsDataState.termserror != null) {
            return CommonProximaNovaTextWidget(text: cmsDataState.termserror!);
          } else {
            final cmsdata = cmsDataState.termsAndCondiResponseModel!.page;
            return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                ),
                child: SingleChildScrollView(
                  child: HtmlWidget(cmsdata.description),
                ));
          }
        },
      ),
    );
  }
}
