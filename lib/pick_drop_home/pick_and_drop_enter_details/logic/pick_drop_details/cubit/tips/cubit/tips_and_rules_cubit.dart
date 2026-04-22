import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../../../../../../ride_module/ride_confirm/model/follow_rule_model.dart';
import '../../../../../../../ride_module/ride_confirm/model/ride_tip_list_model.dart';
import '../../../../../../../utility/constant/application_colours.dart';
import '../../../../../models/pick_up_confirm_ride_details_data_model.dart';
import '../../../../../repository/pick_drop_ride_confirm_repository.dart';

part 'tips_and_rules_state.dart';

class TipsAndRulesCubit extends Cubit<TipsAndRulesState> {
  final PickDropRideConfirmRepository pickDropRideConfirmRepository;

  TipsAndRulesCubit(this.pickDropRideConfirmRepository)
      : super(TipsAndRulesState(tipMoneyController: TextEditingController()));

  void setRules(bool? isChecked, dynamic title, id, tip) {
    // Ensure selectedRules is modifiable
    List<String> updatedSelectedRules = List.from(state.selectedRules);

    if (isChecked!) {
      updatedSelectedRules.add(title.toString()); // Convert dynamic to string
    } else {
      updatedSelectedRules
          .remove(title.toString()); // Convert dynamic to string
    }

    print(updatedSelectedRules);
    emit(state.copyWith(selectedRules: updatedSelectedRules, errorMessage: ''));
    updateTipRules(id, tip);
  }

  getFollowRulesList(String type) async {
    print('11111111111111111');
    try {
      final rulesData =
          await pickDropRideConfirmRepository.getFollowRulesList(type);
      emit(state.copyWith(followListData: rulesData));
    } catch (e) {
      emit(state.copyWith(
        errorMessage: "Api Issue: ${e.toString()}",
      ));
    }
  }

  getTipList(String type) async {
    try {
      final tipData = await pickDropRideConfirmRepository.getTipList(type);
      tipData.data.add(TipData(id: 'other', tipAmount: 'other'));
      emit(state.copyWith(tipListData: tipData));
    } catch (e) {
      emit(state.copyWith(
        errorMessage: "Api Issue: ${e.toString()}",
      ));
    }
  }

  Future<String> updateTipRules(id, tip) async {
    String selectedRulesString =
        state.selectedRules.join(", "); // Get the first element of the list
    try {
      emit(state.copyWith(tipAppliedSuccess: true));

      final ratingMessage = await pickDropRideConfirmRepository.updateTipRules(
          id, tip, selectedRulesString);
      Fluttertoast.showToast(
        msg: ratingMessage,
        backgroundColor: ApplicationColours.mainColor,
        textColor: ApplicationColours.whiteColor,
        fontSize: 15,
      );
      emit(state.copyWith(tipAppliedSuccess: false));
      if (tip == '0') {
        final List<TipData> updatedTipList = List.from(state.tipListData!.data);
        for (var tip in updatedTipList) {
          tip.isSelected = false;
        }
        final GetTipListModel updatedTipListModel = GetTipListModel(
          errCode: state.tipListData!.errCode,
          data: updatedTipList,
          tip: state.tipListData!.tip,
        );
        emit(state.copyWith(tipListData: updatedTipListModel));
      }
      return ratingMessage;
    } catch (e) {
      emit(state.copyWith(
        errorMessage: "Api Issue: ${e.toString()}",
      ));
      return "Api Issue: ${e.toString()}";
    }
  }

  //  void selectTip(int index) {
  //   // Update the selected tip index in the state
  //   emit(state.copyWith(selectedTipIndex: index));
  // }
  void selectTip(int index) {
    final List<TipData> updatedTipList = List.from(state.tipListData!.data);

    // Deselect all tips
    for (var tip in updatedTipList) {
      tip.isSelected = false;
    }

    // Select the new tip
    if (index >= 0 && index < updatedTipList.length) {
      updatedTipList[index].isSelected = true;
    }

    final GetTipListModel updatedTipListModel = GetTipListModel(
      errCode: state.tipListData!.errCode,
      data: updatedTipList,
      tip: state.tipListData!.tip,
    );
    final selectedTip = updatedTipList[index];
    print('selectedTip.id >>>>${selectedTip.id}');

    emit(state.copyWith(
      tipListData: updatedTipListModel,
      selectedTipIndex: index,
      isOtherSelected: selectedTip.id == 'other' ? true : false,
    ));
  }
}

/*void selectTip(int index) {
  final List<TipData> updatedTipList = List.from(state.tipListData!.data);

  // Deselect all tips
  updatedTipList.forEach((tip) {
    tip.isSelected = false;
  });

  // Select the new tip
  if (index >= 0 && index < updatedTipList.length) {
    updatedTipList[index].isSelected = true;

    final selectedTip = updatedTipList[index];

    if (selectedTip.id == 'other') {
      // If "other" is selected, set isOtherSelected to true and emit the state
      emit(state.copyWith(
        tipListData: state.tipListData?.copyWith(data: updatedTipList),
        selectedTipIndex: index,
        isOtherSelected: true,
      ));
    } else {
      // If a tip other than "other" is selected, set isOtherSelected to false and emit the state
      emit(state.copyWith(
        tipListData: state.tipListData?.copyWith(data: updatedTipList),
        selectedTipIndex: index,
        isOtherSelected: false,
      ));
    }
  }
}
 */
