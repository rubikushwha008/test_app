import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:willcartfood/internet/logic/cubit/internet_check_cubit.dart';

///Run the method if internet available
Future<R> makeIsolateApiCallWithInternetCheck<M, R>(
  FutureOr<R> Function(M) callback,
  M message,
) async {
  try {
    final isInternetAvailable =
        await InternetCheckCubit().isInternetAvailable();

    if (isInternetAvailable) {
      return await compute(callback, message);
    } else {
      throw ("No internet connection.");
    }
  } catch (e) {
    rethrow;
  }
}
