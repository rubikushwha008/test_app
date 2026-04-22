part of 'test_pick_and_drop_confirm_cubit.dart';

class TestPickAndDropConfirmState extends Equatable {
  final bool? dataLoaing;
  final bool? loadSuccess;
  final PickUPRideConfirmDataModel? pickUPRideConfirmDataModel;
  final double? deliveryBoyLat;
  final double? deliveryBoyLon;
  final int i;

  
  const TestPickAndDropConfirmState({this.dataLoaing = false,
    this.loadSuccess = false,
    this.pickUPRideConfirmDataModel,
    this.deliveryBoyLat,
    this.deliveryBoyLon,
    required this.i,
  });

  @override
  List<Object?> get props => [dataLoaing, loadSuccess,
        pickUPRideConfirmDataModel,
        deliveryBoyLat,
        deliveryBoyLon,
        i,
      ];

  TestPickAndDropConfirmState copyWith({
    bool? dataLoaing,
    bool? loadSuccess,
    PickUPRideConfirmDataModel? pickUPRideConfirmDataModel,
    double? deliveryBoyLat,
    double? deliveryBoyLon,
    int? i,
  }) {
    return TestPickAndDropConfirmState(
      dataLoaing: dataLoaing ?? false,
      loadSuccess: loadSuccess ?? false,
       pickUPRideConfirmDataModel:
          pickUPRideConfirmDataModel ?? this.pickUPRideConfirmDataModel,
          deliveryBoyLat: deliveryBoyLat?? this.deliveryBoyLat,
          deliveryBoyLon: deliveryBoyLon ?? this.deliveryBoyLon,
          i:i??this.i,
    );
  }
}
