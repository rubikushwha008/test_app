part of 'ride_booking_home_cubit.dart';



class RideBookingHomeState extends Equatable {
  final bool dataLoading;
  final String? error;
  final RideBookHomeResponseModel rideBookHomeResponseModel;

  const RideBookingHomeState({
    this.dataLoading = false,
    this.error,
    required this.rideBookHomeResponseModel,
  });

  @override
  List<Object?> get props => [dataLoading, error, rideBookHomeResponseModel];

  RideBookingHomeState copyWith({
    bool? dataLoading,
    String? error,
    RideBookHomeResponseModel? rideBookHomeResponseModel,
  }) {
    return RideBookingHomeState(
      dataLoading: dataLoading ?? false,
      error: error,
      rideBookHomeResponseModel:
          rideBookHomeResponseModel ?? this.rideBookHomeResponseModel,
    );
  }
}


