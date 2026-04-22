part of 'ride_confirm_cubit.dart';

class RideConfirmState extends Equatable {
  // final String? confirmRideId;
  final String errorMessage;
  final bool? loadSuccess;
  final RideConfirmModel? confirmRideDetails;
  final Stream<List<Marker>> confirmMarkers;
  final List<LatLng> confirmPolylineCoordinates;
  // final double? fromLat;
  // final double? fromLng;
  final bool? addressSuccessLoad;
  final String tripStatus;
  final bool rideRateLoad;
  final bool? rideRateSuccess;
  final GetTipListModel? tipListData;
  final FollowRulesModel? followListData;

  final bool? tipAppliedSuccess;
  final bool tipAppliedLoad;
  final bool? followRulesApplied;

  final bool? cancelRideLoad;
  final bool? cancelRideSuccess;

  List<String> selectedRules = [];

  final double deliveryBoyLat;
  final double deliveryBoyLon;

  final TextEditingController changeLocationController;
  final SearchAddressDataModel? changeLocationAddress;
  final NewFareModel? newFareData;
  final String deliveryBoyAddress;
  final bool changeAddressSelected;
  final bool changeAddressLoad;
  final bool confirmChangeLoad;
  final bool? confirmChangeSuccess;

  final String isWalletPartPaymentUsed;
  final String isWalletChecked;
  final String walletPartPayment;
  final bool paymentSuccess;
  final bool paymentLoad;

  final bool sosLoad;
  final String sosType;
  RideConfirmState(
      {
      // this.confirmRideId,
      this.errorMessage = '',
      this.confirmRideDetails,
      this.loadSuccess = false,
      required this.confirmMarkers,
      this.confirmPolylineCoordinates = const [],
      // this.fromLat,
      // this.fromLng,
      this.addressSuccessLoad = false,
      this.tripStatus = '',
      this.rideRateLoad = false,
      this.rideRateSuccess = false,
      this.tipAppliedLoad = false,
      this.tipListData,
      this.followListData,
      this.tipAppliedSuccess,
      this.followRulesApplied,
      this.cancelRideLoad = false,
      this.cancelRideSuccess = false,
      this.selectedRules = const [],
      this.deliveryBoyLat = 0.0,
      this.deliveryBoyLon = 0.0,
      required this.changeLocationController,
      this.changeLocationAddress,
      this.newFareData,
      this.deliveryBoyAddress = '',
      this.changeAddressSelected = false,
      this.changeAddressLoad = false,
      this.confirmChangeLoad = false,
      this.isWalletPartPaymentUsed = 'no',
      this.isWalletChecked = 'no',
      this.walletPartPayment = '',
      this.paymentSuccess = false,
      this.paymentLoad = false,
      this.confirmChangeSuccess = false,
      this.sosLoad = false,
      this.sosType = ''});

  @override
  List<Object?> get props => [
        // confirmRideId,
        errorMessage,
        confirmRideDetails,
        loadSuccess,
        confirmMarkers,
        confirmPolylineCoordinates,
        // fromLat,
        // fromLng,
        addressSuccessLoad,
        tripStatus,
        rideRateLoad,
        rideRateSuccess,
        tipListData,
        followListData,
        tipAppliedSuccess,
        tipAppliedLoad,
        followRulesApplied,
        cancelRideLoad,
        cancelRideSuccess,
        selectedRules,
        deliveryBoyLat,
        deliveryBoyLon,
        changeLocationController,
        changeLocationAddress,
        newFareData,
        deliveryBoyAddress,
        changeAddressSelected,
        changeAddressLoad,
        confirmChangeLoad,
        isWalletPartPaymentUsed,
        isWalletChecked,
        walletPartPayment,
        paymentSuccess,
        paymentLoad,
        confirmChangeSuccess,
        sosLoad,
        sosType
      ];

  RideConfirmState copyWith(
      {
      // String? confirmRideId,
      String? errorMessage,
      RideConfirmModel? confirmRideDetails,
      bool? loadSuccess,
      Stream<List<Marker>>? confirmMarkers,
      List<LatLng>? confirmPolylineCoordinates,
      // double? fromLng,
      // double? fromLat,

      bool? addressSuccessLoad,
      String? tripStatus,
      bool? rideRateLoad,
      bool? rideRateSuccess,
      GetTipListModel? tipListData,
      FollowRulesModel? followListData,
      bool? tipAppliedLoad,
      bool? tipAppliedSuccess,
      bool? followRulesApplied,
      bool? cancelRideLoad,
      bool? cancelRideSuccess,
      List<String>? selectedRules,
      double? deliveryBoyLon,
      double? deliveryBoyLat,
      TextEditingController? changeLocationController,
      SearchAddressDataModel? changeLocationAddress,
      NewFareModel? newFareData,
      String? deliveryBoyAddress,
      bool? changeAddressSelected,
      bool? changeAddressLoad,
      bool? confirmChangeLoad,
      bool? confirmChangeSuccess,
      String? isWalletPartPaymentUsed,
      String? isWalletChecked,
      String? walletPartPayment,
      bool? paymentSuccess,
      bool? paymentLoad,
      bool? sosLoad,
      String? sosType}) {
    return RideConfirmState(
        // confirmRideId: confirmRideId ?? '',
        errorMessage: errorMessage ?? '',
        confirmRideDetails: confirmRideDetails ?? this.confirmRideDetails,
        loadSuccess: loadSuccess ?? false,
        confirmMarkers: confirmMarkers ?? this.confirmMarkers,
        confirmPolylineCoordinates:
            confirmPolylineCoordinates ?? this.confirmPolylineCoordinates,
        // fromLng: fromLng ?? this.fromLng,
        // fromLat: fromLat ?? this.fromLat,
        addressSuccessLoad: addressSuccessLoad ?? this.addressSuccessLoad,
        tripStatus: tripStatus ?? this.tripStatus,
        rideRateLoad: rideRateLoad ?? this.rideRateLoad,
        rideRateSuccess: rideRateSuccess ?? this.rideRateSuccess,
        tipListData: tipListData ?? this.tipListData,
        followListData: followListData ?? this.followListData,
        tipAppliedSuccess: tipAppliedSuccess ?? this.tipAppliedSuccess,
        tipAppliedLoad: tipAppliedLoad ?? this.tipAppliedLoad,
        followRulesApplied: followRulesApplied ?? this.followRulesApplied,
        cancelRideLoad: cancelRideLoad ?? false,
        cancelRideSuccess: cancelRideSuccess ?? false,
        selectedRules: selectedRules ?? this.selectedRules,
        deliveryBoyLat: deliveryBoyLat ?? this.deliveryBoyLat,
        deliveryBoyLon: deliveryBoyLon ?? this.deliveryBoyLon,
        changeLocationController:
            changeLocationController ?? this.changeLocationController,
        changeLocationAddress:
            changeLocationAddress ?? this.changeLocationAddress,
        newFareData: newFareData ?? this.newFareData,
        deliveryBoyAddress: deliveryBoyAddress ?? this.deliveryBoyAddress,
        changeAddressSelected:
            changeAddressSelected ?? this.changeAddressSelected,
        changeAddressLoad: changeAddressLoad ?? this.changeAddressLoad,
        confirmChangeSuccess: confirmChangeSuccess,
        confirmChangeLoad: confirmChangeLoad ?? this.confirmChangeLoad,
        isWalletPartPaymentUsed:
            isWalletPartPaymentUsed ?? this.isWalletPartPaymentUsed,
        isWalletChecked: isWalletChecked ?? this.isWalletChecked,
        walletPartPayment: walletPartPayment ?? this.walletPartPayment,
        paymentSuccess: paymentSuccess ?? false,
        paymentLoad: paymentLoad ?? this.paymentLoad,
        sosLoad: sosLoad ?? false,
        sosType: sosType ?? '');
  }
}
