part of 'ride_polyline_cubit.dart';

class RidePolylineState extends Equatable {
  final List<LatLng> polylineCoordinates;
  final bool isLoading;
  final String? errorMessage;

  const RidePolylineState({
    required this.polylineCoordinates,
    this.isLoading = false,
    this.errorMessage,
  });

  @override
  List<Object> get props => [];

  RidePolylineState copyWith({
    List<LatLng>? polylineCoordinates,
    bool? isLoading,
    String? errorMessage,
  }) {
    return RidePolylineState(
      polylineCoordinates: polylineCoordinates ?? this.polylineCoordinates,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
