import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/cms_data_cubit.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

class CancelPolicyScreen extends StatefulWidget {
  final String type;
  const CancelPolicyScreen({super.key, required this.type});

  @override
  State<CancelPolicyScreen> createState() => _CancelPolicyScreenState();
}

class _CancelPolicyScreenState extends State<CancelPolicyScreen> {
  @override
  void initState() {
    if (widget.type == 'cancel') {
      context.read<CmsDataCubit>().fetchCancelPolicyInfo();
    } else {
      context.read<CmsDataCubit>().featchPricingPolicy();
    }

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
            widget.type == 'cancel'
                ? 'Cancellation & Refund Policy'
                : 'Shipping & Delivery Policy',
            style: const TextStyle(
              color: ApplicationColours.darkColor,
              fontSize: 16,
              fontFamily: ApplicationFont.manropeFontFamily,
              fontWeight: FontWeight.w700,
            ),
          )),
      body: BlocBuilder<CmsDataCubit, CmsDataState>(
        builder: (context, cmsDataState) {
          if (cmsDataState.cancelDataLoading) {
            return const ThemeSpinner();
          } else if (cmsDataState.cancelerror != null) {
            return CommonProximaNovaTextWidget(text: cmsDataState.cancelerror!);
          } else {
            if (cmsDataState.cancelPolicyResponseModel != null) {
              final cmsdata = cmsDataState.cancelPolicyResponseModel!.page;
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
