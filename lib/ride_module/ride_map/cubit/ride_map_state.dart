part of 'ride_map_cubit.dart';

class RideMapState extends Equatable {
  final bool isLoading;
  final bool? tripSuccessLoaded;
  final List<Marker> markers;
  final String errorMessage;
  final List<LatLng> polylineCoordinates;
  final AvailableVehicleModel? selectedTripType;
  final PickUpNearByRidersResponseModel? rideMapTrips;
  final bool hitRideProceedSucess;
  final bool? hitRideProceedLoad;
  final String? forWhom;
  final TextEditingController? forWhomName;
  final TextEditingController? forWhomMobile;
  // final String? scheduleType;
  final TextEditingController? rideDateController;
  final TextEditingController? rideTimeController;
  final bool rideConfirmLoader;
  final bool? rideConfirmSuccessLoader;
  final String? rideId;
  final String confirmMessage;
  final String isFuture;

  const RideMapState(
      {required this.isLoading,
      this.tripSuccessLoaded = false,
      this.markers = const [],
      this.errorMessage = '',
      this.polylineCoordinates = const [],
      this.selectedTripType,
      this.rideMapTrips,
      this.hitRideProceedSucess = false,
      this.hitRideProceedLoad = false,
      this.forWhom,
      this.forWhomName,
      this.forWhomMobile,
      // this.scheduleType,
      this.isFuture = 'no',
      this.rideDateController,
      this.rideTimeController,
      this.rideConfirmLoader=false,
      this.rideConfirmSuccessLoader,
      this.rideId,
      this.confirmMessage = ''});

  @override
  List<Object?> get props => [
        isLoading,
        tripSuccessLoaded,
        markers,
        errorMessage,
        polylineCoordinates,
        selectedTripType,
        rideMapTrips,
        hitRideProceedSucess,
        hitRideProceedLoad,
        forWhom,
        forWhomName,
        forWhomMobile,
        // scheduleType,
        rideDateController,
        rideTimeController,
        rideConfirmLoader,
        rideConfirmSuccessLoader,
        rideId,
        confirmMessage,
        isFuture
      ];

  RideMapState copyWith(
      {bool? isLoading,
      bool? tripSuccessLoaded,
      List<Marker>? markers,
      String? errorMessage,
      List<LatLng>? polylineCoordinates,
      AvailableVehicleModel? selectedTripType,
      PickUpNearByRidersResponseModel? rideMapTrips,
      bool? hitRideProceedLoad,
      bool? hitRideProceedSucess,
      String? forWhom,
      TextEditingController? forWhomName,
      TextEditingController? forWhomMobile,
      // String? scheduleType,
      TextEditingController? rideDateController,
      TextEditingController? rideTimeController,
      bool? rideConfirmLoader,
      bool? rideConfirmSuccessLoader,
      String? rideId,
      String? confirmMessage,
      String? isFuture}) {
    return RideMapState(
        isLoading: isLoading ?? this.isLoading,
        tripSuccessLoaded: tripSuccessLoaded ?? this.tripSuccessLoaded,
        markers: markers ?? this.markers,
        errorMessage: errorMessage ?? this.errorMessage,
        polylineCoordinates: polylineCoordinates ?? this.polylineCoordinates,
        selectedTripType: selectedTripType ?? this.selectedTripType,
        rideMapTrips: rideMapTrips ?? this.rideMapTrips,
        hitRideProceedSucess: hitRideProceedSucess ?? this.hitRideProceedSucess,
        hitRideProceedLoad: hitRideProceedLoad ?? this.hitRideProceedLoad,
        forWhom: forWhom ?? this.forWhom,
        forWhomName: forWhomName ?? this.forWhomName,
        forWhomMobile: forWhomMobile ?? this.forWhomMobile,
        // scheduleType: scheduleType ?? this.scheduleType,
        rideDateController: rideDateController ?? this.rideDateController,
        rideTimeController: rideTimeController ?? this.rideTimeController,
        rideConfirmLoader: rideConfirmLoader ?? false,
        rideConfirmSuccessLoader: rideConfirmSuccessLoader ?? false,
        rideId: rideId ?? this.rideId,
        confirmMessage: confirmMessage ?? '',
        isFuture: isFuture ?? this.isFuture);
  }
}
