part of 'version_control_cubit.dart';

class VersionControlState extends Equatable {
  final bool dataLoading;
  final String? error;
  final VersionControlModel? versionControlData;
  const VersionControlState(
      {this.dataLoading = false, this.error = '', this.versionControlData});

  @override
  List<Object?> get props => [dataLoading, error, versionControlData];

  VersionControlState copyWith({
    bool? dataLoading,
    String? error,
    VersionControlModel? versionControlData,
  }) {
    return VersionControlState(
      dataLoading: dataLoading ?? false,
      error: error,
      versionControlData: versionControlData ?? this.versionControlData,
    );
  }
}
