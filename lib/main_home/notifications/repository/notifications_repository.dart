import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/notifications/models/load_more_notifications_model.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';

class NotificationsRepository extends FoodBaseApi {
  NotificationsRepository();
  final authPref = AuthenticationTokenSharedPref();

  ///notification list
  //  Future<NotificationsDataNewResponseModel> featchNotifications(
  //     {int page = 1,
  //   required String seenStatus,
  // }) async {
  //   try {
  //     final accesstoken = await authPref.getAccessToken();
  //     return await makeIsolateApiCallWithInternetCheck(
  //       (Map<String, dynamic> params) async {
  //         final accessToken = params['access_token']! as String;
  //         return _featchNotificationsIsolate(
  //           accessToken: accessToken,
  //           page: page,
  //           seenStatus: seenStatus,

  //         );
  //       },
  //       {
  //         'access_token': accesstoken,
  //       },
  //     );
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<NotificationsDataNewResponseModel> featchNotifications({
    int page = 1,
    required String seenStatus,
  }) async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,
        'seen_status': seenStatus,
        'start': page,
        'limit': 10,
      });
      final dio = dioClient();
      return await dio
          .post("customer/Notifications", data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          var results = response.data['data'];
          return NotificationsDataNewResponseModel.fromJson(results);
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        }
      }
      rethrow;
    }
  }

  ///notification single view
  //  Future<bool> singleViewNotifications({required String id}) async {
  //   try {

  //     return await makeIsolateApiCallWithInternetCheck(
  //       (Map<String, dynamic> params) async {
  //         final accessToken = params['access_token']! as String;
  //         return _singleViewNotificationsIsolate(
  //           accessToken: accessToken,
  //           id: id,
  //         );
  //       },
  //       {
  //         'access_token': accesstoken,
  //       },
  //     );
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<bool> singleViewNotifications({required String id}) async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,
        'id': id,
      });
      final dio = dioClient();
      return await dio
          .post("customer/Notifications/mark_as_read_single", data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          return response.data['err_code'] == "valid";
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        }
      }
      rethrow;
    }
  }

  ///notification markAsReadAll
  // Future<bool> markAsReasAllNotifications() async {
  //   try {
  //     final accesstoken = await authPref.getAccessToken();
  //     return await makeIsolateApiCallWithInternetCheck(
  //       (Map<String, dynamic> params) async {
  //         final accessToken = params['access_token']! as String;
  //         return _markAsReasAllNotificationsIsolate(
  //           accessToken: accessToken,
  //         );
  //       },
  //       {
  //         'access_token': accesstoken,
  //       },
  //     );
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<bool> markAsReasAllNotifications() async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,
      });
      final dio = dioClient();
      return await dio
          .post("customer/Notifications/mark_as_read_all", data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          return response.data['err_code'] == "valid";
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        }
      }
      rethrow;
    }
  }
}
