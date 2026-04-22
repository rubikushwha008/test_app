import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';

class API {
  String url;
  bool cancel;
  API({required this.url, this.cancel = true});
  final Dio _dio = Dio();
  StreamSubscription<Response>? _requestSubscription;
  final bool _cancel = true;
  void _cancelRequest() {
    _requestSubscription?.cancel();
    _requestSubscription = null;
  }

  Future<void> getRequest(
    Map<String, String> queryParameters,
    Function(dynamic) onApiSuccess,
    Function(dynamic) onApiFailed,
  ) async {
    print('hello-1');
    _cancelRequest();
    print('hello-2');
    // final connectivityResult = await Connectivity().checkConnectivity();
    // if (connectivityResult == ConnectivityResult.none) {
    //   return;
    // }

    try {
      print('hello-3');
      final response = await _dio.get(
        url,
        queryParameters: queryParameters,
      );

      print(response);
      if (response.statusCode == 200) {
        print('hello-4');
        print("response.data :::::: ${response.data}");
        onApiSuccess(response.data);
      } else {
        print('hello-5');
        onApiFailed(
            "API request failed with status code: ${response.statusCode}");
      }
    } catch (error) {
      print('hello-6 : $queryParameters');
      print("url in error:::::: $error");
      onApiFailed("API request failed: $error");
    }
    //}
  }

  void postApi(
    Map<String, String> queryParameters,
    Function(Map<String, dynamic>) onApiSuccess,
    Function(String) onApiFailed, {
    bool isTrue = false,
  }) {
    if (_cancel) {
      _cancelRequest();
    }

    try {
      FormData formData = FormData.fromMap(queryParameters);
      if (isTrue) {
        _requestSubscription = _dio.post(url, data: formData).asStream().listen(
          (response) async {
            // final connectivityResult = await Connectivity().checkConnectivity();
            // if (connectivityResult == ConnectivityResult.none) {
            // return onApiFailed(
            //   Error(statusCode: 3, message: 'No internet connection')
            //       .toString(),
            // );
            // }
            // if (connectivityResult == ConnectivityResult.wifi ||
            // connectivityResult == ConnectivityResult.mobile) {
            if (response.statusCode == 200) {
              print(response.data);
              onApiSuccess(response.data);
            }
            // }
          },
          onError: (error) {
            if (error is SocketException) {
              return onApiFailed(
                Error(statusCode: 3, message: error.toString()).toString(),
              );
            } else {
              return onApiFailed('Unable to reach server'.toString());
            }
          },
          cancelOnError: true,
        );
      } else {
        print("url :::::: $url");
        // If isTrue is false, use queryParameters for the request
        _requestSubscription = _dio
            .post(
              url,
              queryParameters: queryParameters,
            )
            .asStream()
            .listen(
          (response) async {
            // final connectivityResult = await Connectivity().checkConnectivity();
            // if (connectivityResult == ConnectivityResult.none) {
            //   return onApiFailed(
            //     Error(statusCode: 3, message: 'No internet connection')
            //         .toString(),
            //   );
            // }
            // if (connectivityResult == ConnectivityResult.wifi ||
            //     connectivityResult == ConnectivityResult.mobile) {
            if (response.statusCode == 200) {
              onApiSuccess(response.data);
            }
            // }
          },
          onError: (error) {
            if (error is SocketException) {
              return onApiFailed(
                Error(statusCode: 3, message: error.toString()).toString(),
              );
            } else {
              return onApiFailed('Unable to reach server'.toString());
            }
          },
          cancelOnError: true,
        );
      }
    } catch (ex) {
      onApiFailed(Error(statusCode: 3, message: ex.toString()).toString());
    }
  }
}

class Error {
  int statusCode;
  String? message;

  Error({required this.statusCode, required this.message});
}
