part of 'tip_amount_test_cubit.dart';

class TipAmountTestState extends Equatable {
  final bool dataLoading;
  final String? error;
  final TipAmountModel? tipAmountModel;
  final TipAmountModel? donationModel;
  final String selectedDonation;
  final bool donationDataLoading;
  const TipAmountTestState(
      {this.dataLoading = false,
      this.error,
      this.tipAmountModel,
      this.donationModel,
      this.selectedDonation = '0',
      this.donationDataLoading = false});

  @override
  List<Object?> get props => [
        dataLoading,
        error,
        tipAmountModel,
        donationModel,
        selectedDonation,
        donationDataLoading
      ];

  TipAmountTestState copyWith(
      {bool? dataLoading,
      String? error,
      TipAmountModel? tipAmountModel,
      TipAmountModel? donationModel,
      String? selectedDonation,
      bool? donationDataLoading}) {
    return TipAmountTestState(
        dataLoading: dataLoading ?? false,
        error: error,
        tipAmountModel: tipAmountModel ?? this.tipAmountModel,
        donationModel: donationModel ?? this.donationModel,
        selectedDonation: selectedDonation ?? this.selectedDonation,
        donationDataLoading: donationDataLoading ?? false);
  }
}
