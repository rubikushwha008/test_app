part of 'main_home_dashboard_cubit.dart';

class MainHomeDashboardState extends Equatable {
  final bool dataLoading;
  final String? error;
  final MainHomeModel mainHomeResponseModel;

  const MainHomeDashboardState({
    this.dataLoading = false,
    this.error,
    required this.mainHomeResponseModel,
  });

  @override
  List<Object?> get props => [dataLoading, error, mainHomeResponseModel];

  MainHomeDashboardState copyWith({
    bool? dataLoading,
    String? error,
    MainHomeModel? mainHomeResponseModel,
  }) {
    return MainHomeDashboardState(
      dataLoading: dataLoading ?? false,
      error: error,
      mainHomeResponseModel:
          mainHomeResponseModel ?? this.mainHomeResponseModel,
    );
  }
}
