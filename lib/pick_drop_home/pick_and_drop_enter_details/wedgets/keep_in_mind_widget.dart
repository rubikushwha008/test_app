import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';

import '../../../utility/constant/application_colours.dart';
import '../../../widgets/common_text_widget.dart';
import '../../../widgets/theme_spinner.dart';
import '../logic/pick_drop_details/cubit/pick_and_drop_details_cubit.dart';

class KeepInMindWidget extends StatelessWidget {
  const KeepInMindWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PickAndDropDetailsCubit, PickAndDropDetailsState>(
      builder: (context, state) {
        if (state.keepThingsError != null) {
          return Center(
            child: Text(state.keepThingsError!),
          );
        } else if (state.keepThingsLoad) {
          return const Center(
            child: ThemeSpinner(),
          );
        } else {
          if (state.thingsToKeepInMindResponseModel != null) {
            final things = state.thingsToKeepInMindResponseModel;
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFFFF4F4),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFFFFDADA),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.shield_outlined,
                        color: Color(0xFFD32F2F),
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      CommonProximaNovaTextWidget(
                        text: things!.title,
                        fontSize: 14,
                        color: const Color(0xFFD32F2F),
                        fontWeight: FontWeight.w700,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: things.noteKeepInModel.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            NetworkImageWidget(
                              image: things.noteKeepInModel[index].image,
                              height: 16,
                              width: 16,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: CommonProximaNovaTextWidget(
                                text: things.noteKeepInModel[index].note,
                                fontSize: 13,
                                color: const Color(0xFF8A1F1F),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          } else {
            return const SizedBox.shrink();
          }
        }
      },
    );
  }
}
