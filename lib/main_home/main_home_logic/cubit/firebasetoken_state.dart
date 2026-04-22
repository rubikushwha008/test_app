part of 'firebasetoken_cubit.dart';

 class FirebasetokenState extends Equatable {
  final bool dataLoading;
  final bool isTokenUpdated;
  final String? error;
  const FirebasetokenState({
    this.dataLoading = false,
    this.isTokenUpdated = false,

    this.error,
  });

  @override
  List<Object?> get props => [dataLoading, isTokenUpdated, error];

  FirebasetokenState copyWith({
    bool? dataLoading,
    bool? isTokenUpdated,

    String? error,
  }) {
    return FirebasetokenState(
      dataLoading: dataLoading ?? false,
      isTokenUpdated: dataLoading ?? false,
      error: error,
    );
  }
}


