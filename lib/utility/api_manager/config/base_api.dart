import 'dart:async';

import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/logic/authentication_bloc/authentication_bloc.dart';
import 'package:willcartfood/authentication/repository/auth_repository.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiHeaders.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/widgets/cart_data_widget.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';

// class BaseApi {
//   static BaseOptions _options() {
//     String basicAuth =
//         'Basic ${base64Encode(utf8.encode('$apiusername:$apipassword'))}';
//     return BaseOptions(
//       baseUrl: "$baseUrl/",
//       connectTimeout: const Duration(seconds: 60),
//       receiveTimeout: const Duration(seconds: 60),
//       headers: {
//         'Authorization': basicAuth,
//       },
//       responseType: ResponseType.json,
//       contentType: Headers.jsonContentType,
//     );
//   }

//   Dio dioClient() {
//     final dio = Dio(_options());

//     // print the api call log data
//     dio.interceptors.add(PrettyDioLogger(
//       requestHeader: true,
//       requestBody: true,
//       responseBody: true,
//       responseHeader: false,
//       error: true,
//       compact: true,
//       maxWidth: 90,
//     ));
//     return dio;
//   }
// }

//  final res = await dio.delete(
//           url,
//           data: postData,
//           options: Options(

//             followRedirects: false,
//             // will not throw errors
//             validateStatus: (status) => true,
//             headers: headers,
//           ),
//         );

class FoodBaseApi {
  static BaseOptions _options() {
    return BaseOptions(
      baseUrl: "$baseUrl/",
      receiveDataWhenStatusError: true,
      connectTimeout: const Duration(seconds: 300),
      receiveTimeout: const Duration(seconds: 300),
      responseType: ResponseType.json,
      contentType: Headers.jsonContentType,

      // validateStatus: (status) {
      //   return status != null &&
      //       (status >= 200 && status < 300 || status == 500);
      // },
      //followRedirects: false,
    );
  }

  Dio dioClient() {
    Dio dio = Dio(_options());
    // dio.interceptors.add(PrettyDioLogger(
    //   requestHeader: true,
    //   requestBody: true,
    //   responseBody: true,
    //   responseHeader: false,
    //   error: true,
    //   compact: true,
    //   maxWidth: 90,
    // ));

    return dio;
  }

  // Dio dioClient() {
  //   Dio dio = Dio(_options());

  //   // Add interceptor to check user status before each request
  //   // dio.interceptors.add(InterceptorsWrapper(
  //   //   onRequest:
  //   //       (RequestOptions options, RequestInterceptorHandler handler) async {
  //   //     // Check user status before each request
  //   //     try {
  //   //       final accesstoken = await authPref.getAccessToken();
  //   //       print("CHECKING $accesstoken");
  //   //       if (accesstoken != '') {
  //   //         if (!(await isUserActive())) {
  //   //           // Log out user if inactive
  //   //           logoutUser();
  //   //           // Throw DioError with appropriate message
  //   //         }
  //   //       }
  //   //     } catch (ex) {
  //   //       print("in catch $ex");
  //   //     }
  //   //     // Continue with the request if user is active
  //   //     return handler.next(options);
  //   //   },
  //   // ));

  //   return dio;
  // }

  Future<bool> isUserActive() async {
    Completer<bool> completer = Completer<bool>();

    try {
      final accesstoken = await authPref.getAccessToken();
      API api = API(
        url: '$baseUrl/customer/auto_logout',
      );

      api.postApi(
          ApiHeaders.autoLogout(
            accessToken: accesstoken,
          ), (response) async {
        if (response['message'] == "Valid User") {
          completer.complete(true);
        } else {
          completer.complete(false);
        }
      }, (error) {
        completer.complete(false);
      });
    } catch (ex) {
      completer.complete(false);
    }

    return completer.future;
  }

  void logoutUser() async {
    AuthenticationBloc(authRepository: AuthRepository()).add(const LoggedOut());
    // ThemeToast.errorToast("User inactive. Logging out...");
    print("User logged out");
    // Replace this with your actual implementation
  }
}
