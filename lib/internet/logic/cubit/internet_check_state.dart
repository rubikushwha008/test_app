part of 'internet_check_cubit.dart';







class InternetCheckState extends Equatable {
  final bool loading;
  final bool connected;
  final bool disconnected;
  final InternetConnectionType internetConnectionType;

  InternetCheckState({
    this.loading = false,
    this.connected = false,
    this.disconnected = false,
    required this.internetConnectionType,
  });

  @override
  List<Object> get props {
    return [
      loading,
      connected,
      disconnected,
      internetConnectionType,
    ];
  }

  InternetCheckState copyWith({
    bool? loading,
    bool? connected,
    bool? disconnected,
    InternetConnectionType? internetConnectionType,
  }) {
    return InternetCheckState(
      loading: loading ?? false,
      connected: connected ?? false,
      disconnected: disconnected ?? false,
      internetConnectionType:
          internetConnectionType ?? InternetConnectionType.none,
    );
  }
}
