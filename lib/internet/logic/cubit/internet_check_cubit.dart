import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/internet/models/internet_enum.dart';

part 'internet_check_state.dart';

class InternetCheckCubit extends Cubit<InternetCheckState> {
  final bool enableInitialConnectionCheck;
  InternetCheckCubit({this.enableInitialConnectionCheck = false})
      : super(InternetCheckState(
          loading: true,
          internetConnectionType: InternetConnectionType.none,
        )) {
    monitorInternetConnection(enableInitialConnectionCheck);
  }
  final connectivity = Connectivity();
  late StreamSubscription _connectivityStreamSubscription;

  void checkConnectivity(List<ConnectivityResult> connectivityResults) {
    if (connectivityResults.contains(ConnectivityResult.wifi)) {
      emitInternetConnected(InternetConnectionType.wifi);
    } else if (connectivityResults.contains(ConnectivityResult.mobile)) {
      emitInternetConnected(InternetConnectionType.mobile);
    } else {
      emitInternetDisconnected();
    }
  }

  Future<StreamSubscription<List<ConnectivityResult>>>
      monitorInternetConnection(bool enableInitialConnectionCheck) async {
    if (enableInitialConnectionCheck) {
      final initialConnectionStatus = await connectivity.checkConnectivity();
      checkConnectivity(initialConnectionStatus);
    }

    return _connectivityStreamSubscription =
        connectivity.onConnectivityChanged.listen(
      (connectivityResults) {
        checkConnectivity(connectivityResults);
      },
    );
  }

  void emitInternetConnected(InternetConnectionType internetConnectionType) {
    emit(state.copyWith(loading: true));
    emit(state.copyWith(
      connected: true,
      internetConnectionType: internetConnectionType,
    ));
  }

  void emitInternetDisconnected() {
    emit(state.copyWith(loading: true));
    emit(state.copyWith(disconnected: true));
  }

  @override
  Future<void> close() {
    _connectivityStreamSubscription.cancel();
    return super.close();
  }

  @pragma('vm:entry-point')

  /// Check for internet connectivity
  Future<bool> isInternetAvailable() async {
    var connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult == ConnectivityResult.none) {
      return false;
    }
    return true;
  }
}
