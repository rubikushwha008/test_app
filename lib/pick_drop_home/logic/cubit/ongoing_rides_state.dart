part of 'ongoing_rides_cubit.dart';

 class OngoingRidesState extends Equatable {
  final bool onGoingdataLoading;

  final String? onGoingError;


  final List<OngoingRideDetailsModel> ongoingRideDetailsModel;
  
  const OngoingRidesState({
    this.onGoingdataLoading = false,

    this.onGoingError,

    required this.ongoingRideDetailsModel,
  });

  @override
  List<Object?> get props => [onGoingdataLoading,onGoingError,
        ongoingRideDetailsModel
      ];

  OngoingRidesState copyWith({
    bool? onGoingdataLoading,

    String?onGoingError,
    List<OngoingRideDetailsModel>? ongoingRideDetailsModel,
  }) {
    return OngoingRidesState(

           onGoingdataLoading: onGoingdataLoading ?? false,

      onGoingError:onGoingError,
          ongoingRideDetailsModel:
          ongoingRideDetailsModel ?? this.ongoingRideDetailsModel,
    );
  }
}

