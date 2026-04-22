part of 'location_by_prediction_cubit.dart';

class LocationByPredictionState extends Equatable {
  final List<RideLocationByAddressModel> addressSugegstions;
  final bool showBlankScreen;
  final bool isLoading;
  const LocationByPredictionState(
      {this.addressSugegstions = const [],
      this.isLoading = false,
      this.showBlankScreen = false});

  @override
  List<Object> get props => [addressSugegstions, isLoading, showBlankScreen];

  LocationByPredictionState copyWith({
    List<RideLocationByAddressModel>? addressSugegstions,
    bool? isLoading,
    bool? showBlankScreen,
  }) {
    return LocationByPredictionState(
      addressSugegstions: addressSugegstions ?? this.addressSugegstions,
      isLoading: isLoading ?? false,
      showBlankScreen: showBlankScreen ?? false,
    );
  }
}
