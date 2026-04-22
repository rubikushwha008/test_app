import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/cms_data_cubit.dart';
import 'package:willcartfood/main_home/accounts/widgets/faqs_list_widget.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

class FaqsDataScreen extends StatefulWidget {
  const FaqsDataScreen({super.key});

  @override
  State<FaqsDataScreen> createState() => _FaqsDataScreenState();
}

class _FaqsDataScreenState extends State<FaqsDataScreen> {
  @override
  void initState() {
    context.read<CmsDataCubit>().fetchFaqsInfo();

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
            'Faqs',
            style: TextStyle(
              color: ApplicationColours.headingColor,
              fontSize: 16,
              fontFamily: ApplicationFont.manropeFontFamily,
              fontWeight: FontWeight.w700,
            ),
          )),
      body: BlocBuilder<CmsDataCubit, CmsDataState>(
        builder: (context, cmsDataState) {
          if (cmsDataState.dataLoading) {
            return const ThemeSpinner();
          } else if (cmsDataState.error != null) {
            return Center(
                child: CommonProximaNovaTextWidget(text: cmsDataState.error!));
          } else {
            final faqs = cmsDataState.faqResponseModel.data;
            final message = cmsDataState.faqResponseModel.message;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonProximaNovaTextWidget(
                    text: message,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: ApplicationColours.blackColor,
                  ),
                  Expanded(
                    child: ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: faqs.length,
                        itemBuilder: (context, index) {
                          return FAQsWidget(
                            faqContent: faqs[index].answer,
                            showContent: cmsDataState.currentIndex == index
                                ? false
                                : true,
                            title: faqs[index].question,
                            viewContent: () {
                              context
                                  .read<CmsDataCubit>()
                                  .updateCurrentIndex(index);
                            },
                          );
                        }),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
