part of 'delivery_boy_tracking_cubit.dart';

 class DeliveryBoyTrackingState extends Equatable {
   final String? errorMessage;
  final bool dataLoading;
  final bool loadSucess;

  final DeliveryBoyTrackingModel? deliveryBoyTrackingModel;
   final double? deliveryBoyLat;
  final double? deliveryBoyLon;
  final Stream<List<Marker>>? confirmMarkers;
  final List<LatLng> confirmPolylineCoordinates;


  const DeliveryBoyTrackingState({
    this.errorMessage,
    this.dataLoading = false,
    this.loadSucess = false,

    this.deliveryBoyTrackingModel,
    this.deliveryBoyLat,
      this.deliveryBoyLon,
      required this.confirmMarkers,
      this.confirmPolylineCoordinates = const [],


  });

  @override
  List<Object?> get props => [errorMessage, dataLoading,loadSucess, deliveryBoyTrackingModel,deliveryBoyLat,
        deliveryBoyLon,
        confirmMarkers,
        confirmPolylineCoordinates
      ];

  DeliveryBoyTrackingState copyWith(
      {
      // String? confirmRideId,
      String? errorMessage,
      bool? dataLoading,
      bool? loadSucess,

      DeliveryBoyTrackingModel? deliveryBoyTrackingModel,
      double? deliveryBoyLon,
      double? deliveryBoyLat,
      Stream<List<Marker>>? confirmMarkers,
      List<LatLng>? confirmPolylineCoordinates,


      }) {
    return DeliveryBoyTrackingState(
        errorMessage: errorMessage ?? '',
        dataLoading: dataLoading ?? false,
        loadSucess: loadSucess ?? false,

        deliveryBoyTrackingModel: deliveryBoyTrackingModel??this.deliveryBoyTrackingModel,
        deliveryBoyLat: deliveryBoyLat ?? this.deliveryBoyLat,
        deliveryBoyLon: deliveryBoyLon ?? this.deliveryBoyLon,
        confirmMarkers: confirmMarkers ?? this.confirmMarkers,
        confirmPolylineCoordinates:
          confirmPolylineCoordinates ?? this.confirmPolylineCoordinates,

       );
  
}}

