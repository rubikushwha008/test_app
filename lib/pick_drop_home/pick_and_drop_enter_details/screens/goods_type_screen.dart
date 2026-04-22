import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../utility/constant/application_colours.dart';
import '../../../widgets/common_text_widget.dart';
import '../../../widgets/theme_elevated_button.dart';
import '../../../widgets/theme_spinner.dart';
import '../../../widgets/theme_text_field.dart';
import '../logic/pick_drop_details/cubit/pick_and_drop_details_cubit.dart';

class GoodsTypesScreen extends StatefulWidget {
  const GoodsTypesScreen({super.key});

  @override
  State<GoodsTypesScreen> createState() => _GoodsTypesScreenState();
}

class _GoodsTypesScreenState extends State<GoodsTypesScreen> {
  final TextEditingController _otherTextController = TextEditingController();

  @override
  void initState() {
    context.read<PickAndDropDetailsCubit>().fetchGoodsTypeList();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        /*    final state = context.read<PickAndDropDetailsCubit>().state;
        final goods = state.goodsDataResponseModel!.goodsDataItemModel;
        final selectedItemId = state.selectedIndex;
        final selectedItemText = goods[selectedItemId].title;
        final otherText = _otherTextController.text.trim();
        final selectedData = otherText.isNotEmpty && selectedItemText == 'Others'
            ? otherText
            : selectedItemText;

        context.read<PickAndDropDetailsCubit>().setGoodsType(goods: selectedData);
*/
        return true;
      },
      child: BlocBuilder<PickAndDropDetailsCubit, PickAndDropDetailsState>(
        builder: (context, pickAndDropDetailsState) {
          return Scaffold(
            resizeToAvoidBottomInset: true,
            backgroundColor: ApplicationColours.whiteColor,
            appBar: AppBar(
                backgroundColor: ApplicationColours.backgroundColor,
                elevation: 0,
                automaticallyImplyLeading: false,
                titleSpacing: 0,
                leading: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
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
                title: const CommonProximaNovaTextWidget(
                  text: 'Goods Type Documents',
                  color: ApplicationColours.blackColor,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                )),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            floatingActionButton: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: ThemeElevatedButton(
                buttonName: 'Continue',
                onPressed: () {
                  final goods = pickAndDropDetailsState
                      .goodsDataResponseModel!.goodsDataItemModel;
                  final selectedItemId = pickAndDropDetailsState.selectedIndex;
                  final selectedItemText = goods[selectedItemId].title;
                  final otherText = _otherTextController.text.trim();
                  final selectedData =
                      otherText.isNotEmpty && selectedItemText == 'Others'
                          ? otherText
                          : selectedItemText;
                  pickAndDropDetailsState.selectedIndex;

                  // Optionally, you can also reset the goods type state
                  BlocProvider.of<PickAndDropDetailsCubit>(context)
                      .setGoodsType(
                    goods: selectedData.toString(),
                  );

                  Navigator.pop(context);
                },
              ),
            ),
            body: BlocBuilder<PickAndDropDetailsCubit, PickAndDropDetailsState>(
              builder: (context, pickAndDropDetailsState) {
                if (pickAndDropDetailsState.goodsLoad ||
                    pickAndDropDetailsState.goodsDataResponseModel == null) {
                  return const Center(child: ThemeSpinner());
                } else if (pickAndDropDetailsState.goodsError != null) {
                  return Center(
                    child: Text(pickAndDropDetailsState.goodsError!),
                  );
                } else {
                  if (pickAndDropDetailsState.goodsDataResponseModel != null) {
                    final goods = pickAndDropDetailsState
                        .goodsDataResponseModel!.goodsDataItemModel;
                    return SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            ListView.builder(
                              itemCount: goods.length,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (BuildContext context, int index) {
                                final item = goods[index];

                                final isSelected = index ==
                                    pickAndDropDetailsState.selectedIndex;

                                return InkWell(
                                  onTap: () {
                                    context
                                        .read<PickAndDropDetailsCubit>()
                                        .selectItem(index);

                                    if (item.title == 'Others') {
                                      _otherTextController.clear();
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 14),
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 6),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(14),
                                      boxShadow: [
                                        BoxShadow(
                                          color: isSelected
                                              ? ApplicationColours.greenColor
                                                  .withOpacity(0.35)
                                              : Colors.black.withOpacity(0.08),
                                          blurRadius: 12,
                                          offset: const Offset(0, 6),
                                        ),
                                      ],
                                      border: Border.all(
                                        color: isSelected
                                            ? ApplicationColours.greenColor
                                            : Colors.transparent,
                                        width: 1.2,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        CommonProximaNovaTextWidget(
                                          text: item.title,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                        AnimatedContainer(
                                          duration:
                                              const Duration(milliseconds: 200),
                                          height: 20,
                                          width: 20,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: isSelected
                                                ? ApplicationColours.greenColor
                                                : Colors.transparent,
                                            border: Border.all(
                                              color:
                                                  ApplicationColours.greenColor,
                                            ),
                                          ),
                                          child: isSelected
                                              ? const Icon(Icons.check,
                                                  size: 14, color: Colors.white)
                                              : null,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            if (pickAndDropDetailsState.selectedIndex ==
                                goods.length - 1)
                              ThemeTextFormField(
                                controller: _otherTextController,
                                hint: 'Enter other goods type',
                                maxLines: 5,
                              ),
                            const SizedBox(
                              height: 70,
                            ),
                          ],
                        ),
                      ),
                    );
                  } else {
                    return const SizedBox.shrink();
                  }
                }
              },
            ),
          );
        },
      ),
    );
  }
}
