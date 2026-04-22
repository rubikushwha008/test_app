part of 'pick_drop_confirm_ride_cubit.dart';

class PickDropConfirmRideState extends Equatable {
  final String? confirmRideId;
  final String errorMessage;
  final bool? loadSuccess;
  final PickUPRideConfirmDataModel? pickUPRideConfirmDataModel;
  final ChangedAddressDataModel? changedAddressDataModel;
  final bool? changeSuccess;
  final bool changeLoading;
  final bool changeConfirmLoading;

  final String? changeError;
  final String? changeDeliveryBoyAddress;
  final NewFareModel? newFareModel;
  final String? tripStatus;
  final double deliveryBoyLat;
  final double? deliveryBoyPrevLat;
  final double deliveryBoyLon;
  final double? deliveryBoyPrevLon;
  final String? reachedText;

  //final List<Marker> confirmMarkers;
  final List<LatLng> confirmPolylineCoordinates;
  // final double? fromLat;
  // final double? fromLng;
  final bool? addressSuccessLoad;
  final bool? rideRateSuccess;
  final GetTipListModel? tipListData;
  final FollowRulesModel? followListData;
  final bool? tipAppliedSuccess;
  final bool? followRulesApplied;
  List<String> selectedRules = [];
  DeliveryBoyLocationData? deliveryBoyLocationData;
  final Stream<List<Marker>> confirmMarkersStream;

  final String isWalletPartPaymentUsed;
  final String isWalletChecked;
  final String walletPartPayment;
  final bool paymentSuccess;
  final bool paymentLoad;
  final bool cancelRideSuccess;

  PickDropConfirmRideState(
      {this.confirmRideId,
      this.errorMessage = '',
      this.loadSuccess = false,
      this.pickUPRideConfirmDataModel,
      this.changedAddressDataModel,
      this.changeSuccess = false,
      this.changeLoading = false,
      this.changeConfirmLoading = false,
      this.changeError,
      this.changeDeliveryBoyAddress,
      this.newFareModel,
      this.tripStatus = '',
      this.deliveryBoyLat = 0.0,
      this.deliveryBoyPrevLat,
      this.deliveryBoyLon = 0.0,
      this.deliveryBoyPrevLon,
      this.reachedText = '',

      //this.confirmMarkers = const [],
      this.confirmPolylineCoordinates = const [],
      // this.fromLat,
      // this.fromLng,
      this.addressSuccessLoad = false,
      this.rideRateSuccess = false,
      this.tipListData,
      this.followListData,
      this.tipAppliedSuccess,
      this.followRulesApplied,
      this.selectedRules = const [],
      this.deliveryBoyLocationData,
      required this.confirmMarkersStream,
      this.isWalletPartPaymentUsed = 'no',
      this.isWalletChecked = 'no',
      this.walletPartPayment = '',
      this.paymentSuccess = false,
      this.paymentLoad = false,
      this.cancelRideSuccess = false});

  @override
  List<Object?> get props => [
        confirmRideId,
        errorMessage,
        loadSuccess,
        pickUPRideConfirmDataModel,
        changedAddressDataModel,
        changeSuccess,
        changeLoading,
        changeConfirmLoading,
        changeError,
        changeDeliveryBoyAddress,
        newFareModel,
        tripStatus,
        deliveryBoyLat,
        deliveryBoyPrevLat,
        deliveryBoyLon,
        deliveryBoyPrevLon,
        reachedText,
        //confirmMarkers,
        confirmPolylineCoordinates,
        // fromLat,
        // fromLng,
        addressSuccessLoad,
        rideRateSuccess,
        tipListData,
        followListData,
        tipAppliedSuccess,
        followRulesApplied,
        selectedRules,
        deliveryBoyLocationData,
        confirmMarkersStream,
        isWalletPartPaymentUsed,
        isWalletChecked,
        walletPartPayment,
        paymentSuccess,
        paymentLoad,
        cancelRideSuccess
      ];

  PickDropConfirmRideState copyWith(
      {String? confirmRideId,
      String? errorMessage,
      bool? loadSuccess,
      PickUPRideConfirmDataModel? pickUPRideConfirmDataModel,
      ChangedAddressDataModel? changedAddressDataModel,
      bool? changeSuccess,
      bool? changeLoading,
      bool? changeConfirmLoading,
      String? changeError,
      String? changeDeliveryBoyAddress,
      NewFareModel? newFareModel,
      String? tripStatus,
      String? reachedText,
      double? deliveryBoyLat,
      double? deliveryBoyPrevLat,
      double? deliveryBoyLon,
      double? deliveryBoyPrevLon,
      //List<Marker>? confirmMarkers,
      List<LatLng>? confirmPolylineCoordinates,
      // double? fromLng,
      // double? fromLat,
      bool? addressSuccessLoad,
      bool? rideRateSuccess,
      GetTipListModel? tipListData,
      FollowRulesModel? followListData,
      bool? tipAppliedSuccess,
      bool? followRulesApplied,
      List<String>? selectedRules,
      DeliveryBoyLocationData? deliveryBoyLocationData,
      Stream<List<Marker>>? confirmMarkersStream,
      String? isWalletPartPaymentUsed,
      String? isWalletChecked,
      String? walletPartPayment,
      bool? paymentSuccess,
      bool? paymentLoad,
      bool? cancelRideSuccess}) {
    return PickDropConfirmRideState(
        confirmRideId: confirmRideId ?? '',
        errorMessage: errorMessage ?? "",
        loadSuccess: loadSuccess ?? false,
        pickUPRideConfirmDataModel:
            pickUPRideConfirmDataModel ?? this.pickUPRideConfirmDataModel,
        changedAddressDataModel:
            changedAddressDataModel ?? this.changedAddressDataModel,
        changeSuccess: changeSuccess ?? false,
        changeLoading: changeLoading ?? false,
        reachedText: reachedText ?? "",
        changeConfirmLoading: changeConfirmLoading ?? false,
        changeError: changeError,
        changeDeliveryBoyAddress:
            changeDeliveryBoyAddress ?? this.changeDeliveryBoyAddress,
        newFareModel: newFareModel ?? this.newFareModel,
        tripStatus: tripStatus ?? this.tripStatus,
        deliveryBoyLat: deliveryBoyLat ?? this.deliveryBoyLat,
        deliveryBoyPrevLat: deliveryBoyPrevLat ?? this.deliveryBoyPrevLat,
        deliveryBoyLon: deliveryBoyLon ?? this.deliveryBoyLon,
        deliveryBoyPrevLon: deliveryBoyPrevLon ?? this.deliveryBoyPrevLon,
        // confirmMarkers: confirmMarkers ?? this.confirmMarkers,
        confirmPolylineCoordinates:
            confirmPolylineCoordinates ?? this.confirmPolylineCoordinates,
        // fromLng: fromLng ?? this.fromLng,
        // fromLat: fromLat ?? this.fromLat,
        addressSuccessLoad: addressSuccessLoad ?? this.addressSuccessLoad,
        rideRateSuccess: rideRateSuccess ?? this.rideRateSuccess,
        tipListData: tipListData ?? this.tipListData,
        followListData: followListData ?? this.followListData,
        tipAppliedSuccess: tipAppliedSuccess ?? this.tipAppliedSuccess,
        followRulesApplied: followRulesApplied ?? this.followRulesApplied,
        selectedRules: selectedRules ?? this.selectedRules,
        deliveryBoyLocationData:
            deliveryBoyLocationData ?? this.deliveryBoyLocationData,
        confirmMarkersStream: confirmMarkersStream ?? this.confirmMarkersStream,
        isWalletPartPaymentUsed:
            isWalletPartPaymentUsed ?? this.isWalletPartPaymentUsed,
        isWalletChecked: isWalletChecked ?? this.isWalletChecked,
        walletPartPayment: walletPartPayment ?? this.walletPartPayment,
        paymentSuccess: paymentSuccess ?? false,
        paymentLoad: paymentLoad ?? this.paymentLoad,
        cancelRideSuccess: cancelRideSuccess ?? false);
  }
}
