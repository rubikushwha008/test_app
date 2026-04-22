import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:willcartfood/onboarding/models/onboarding_model.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

class OnBoardindPageView extends StatelessWidget {
  final OnboardingModel page;
  const OnBoardindPageView({
    super.key,
    required this.page,
  });

  @override
  Widget build(BuildContext context) {
    final mqSize = MediaQuery.sizeOf(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: CachedNetworkImage(
              imageUrl: page.image,
              height: mqSize.height * 0.50,
              width: double.infinity,
              fit: BoxFit.scaleDown,
              placeholder: (context, url) => ThemeSpinner(
                color: Colors.grey.shade200,
              ),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
          ),
          SizedBox(height: mqSize.height * 0.03),
          Center(
            child: Text(
              page.title,
              style: const TextStyle(
                color: Color(0xFF2C2C2C),
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(height: mqSize.height * 0.01),
          Center(
            child: HtmlWidget(
              '''
              <div style="text-align: center;">
                ${page.description}
              </div>
              ''',
              // page.description,
              textStyle: const TextStyle(
                color: Color(0xFF2C2C2C),
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
              // textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: mqSize.height * 0.04),
        ],
      ),
    );
  }
}
