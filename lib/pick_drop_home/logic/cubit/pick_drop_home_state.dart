part of 'pick_drop_home_cubit.dart';


 class PickDropHomeState extends Equatable {
  final bool dataLoading;

  final String? error;

  final PickAndDropHomeResponseModel pickAndDropHomeResponseModel;
  
  const PickDropHomeState({
    this.dataLoading = false,

    this.error,

    required this.pickAndDropHomeResponseModel,
  });

  @override
  List<Object?> get props => [dataLoading, error,pickAndDropHomeResponseModel,
       
      ];

  PickDropHomeState copyWith({
    bool? dataLoading,

    String? error,
    PickAndDropHomeResponseModel? pickAndDropHomeResponseModel,
  }) {
    return PickDropHomeState(
      dataLoading: dataLoading ?? false,


      error: error,
      pickAndDropHomeResponseModel:
          pickAndDropHomeResponseModel ?? this.pickAndDropHomeResponseModel,

    );
  }
}





