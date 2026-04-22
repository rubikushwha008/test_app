// ignore_for_file: must_be_immutable

part of 'tips_and_rules_cubit.dart';

class TipsAndRulesState extends Equatable {
  final String? errorMessage;
  final bool? loadSuccess;
  final bool? addressSuccessLoad;
  final bool? rideRateSuccess;
  final String? tripStatus;
  final GetTipListModel? tipListData;
  final FollowRulesModel? followListData;
  final bool tipAppliedSuccess;
  final bool? followRulesApplied;
  final PickUPRideConfirmDataModel? pickUPRideConfirmDataModel;
  final int? selectedTipIndex;
  final bool? isOtherSelected;
  final TextEditingController tipMoneyController;

  List<String> selectedRules = [];
  TipsAndRulesState({
    this.errorMessage,
    this.loadSuccess,
    this.addressSuccessLoad = false,
    this.rideRateSuccess = false,
    this.tripStatus = '',
    this.tipListData,
    this.followListData,
    this.tipAppliedSuccess = false,
    this.followRulesApplied,
    this.selectedRules = const [],
    this.pickUPRideConfirmDataModel,
    this.selectedTipIndex,
    this.isOtherSelected = false,
    required this.tipMoneyController,
  });

  @override
  List<Object?> get props => [
        errorMessage,
        loadSuccess,
        addressSuccessLoad,
        rideRateSuccess,
        tripStatus,
        tipListData,
        followListData,
        tipAppliedSuccess,
        followRulesApplied,
        selectedRules,
        pickUPRideConfirmDataModel,
        selectedTipIndex,
        isOtherSelected,
        tipMoneyController,
      ];
  TipsAndRulesState copyWith({
    String? errorMessage,
    String? confirmRideId,
    bool? loadSuccess,
    bool? addressSuccessLoad,
    bool? rideRateSuccess,
    GetTipListModel? tipListData,
    FollowRulesModel? followListData,
    bool? tipAppliedSuccess,
    String? tripStatus,
    bool? followRulesApplied,
    List<String>? selectedRules,
    PickUPRideConfirmDataModel? pickUPRideConfirmDataModel,
    int? selectedTipIndex,
    bool? isOtherSelected,
    TextEditingController? tipMoneyController,
  }) {
    return TipsAndRulesState(
      errorMessage: errorMessage,
      loadSuccess: loadSuccess ?? false,
      addressSuccessLoad: addressSuccessLoad ?? this.addressSuccessLoad,
      rideRateSuccess: rideRateSuccess ?? this.rideRateSuccess,
      tipListData: tipListData ?? this.tipListData,
      followListData: followListData ?? this.followListData,
      tipAppliedSuccess: tipAppliedSuccess ?? this.tipAppliedSuccess,
      tripStatus: tripStatus ?? this.tripStatus,
      followRulesApplied: followRulesApplied ?? this.followRulesApplied,
      selectedRules: selectedRules ?? this.selectedRules,
      pickUPRideConfirmDataModel:
          pickUPRideConfirmDataModel ?? this.pickUPRideConfirmDataModel,
      selectedTipIndex: selectedTipIndex ?? this.selectedTipIndex,
      isOtherSelected: isOtherSelected ?? this.isOtherSelected,
      tipMoneyController: tipMoneyController ?? this.tipMoneyController,
    );
  }
}
