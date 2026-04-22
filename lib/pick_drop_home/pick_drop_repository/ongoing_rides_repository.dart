// import 'package:dio/dio.dart';

// import '../../authentication/auth_shared_preference/authentication_token_shared_pref.dart';
// import '../../utility/api_manager/config/base_api.dart';
// import '../pick_and_drop_enter_details/models/ongoing_rides_model.dart';

// class OngoingRidesRepository extends FoodBaseApi {
//   OngoingRidesRepository();

//   final authPref = AuthenticationTokenSharedPref();

//   Future<List<OngoingRideDetailsModel>> featchPickDropOngoingOrders(
//       String type) async {
//     try {
//       final accessToken = await authPref.getAccessToken();
//       FormData data = FormData.fromMap({
//         'access_token': accessToken,
//         //  'type': type,
//       });
//       print({
//         'access_token': accessToken,
//         //  'type': type,
//       });
//       final dio = dioClient();
//       return await dio
//           .post("cab/ride/ongoing_rides", data: data)
//           .then((response) {
//         print(response.data);
//         print("cab/ride/ongoing_rides");
//         if (response.data['err_code'] == "valid") {
//           print(response.data);
//           return OngoingRideDetailsResponseModel.fromMap(response.data)
//               .ongoingRideDetailsModel;
//         } else {
//           return OngoingRideDetailsResponseModel.emptyList()
//               .ongoingRideDetailsModel;
//         }
//       });
//     } catch (e) {
//       print(e);
//       if (e is DioException) {
//         if (e.response?.statusCode == 500) {
//           throw ("Unable to connect to the server at this time. Please try again");
//         }
//       }
//       rethrow;
//     }
//   }
// }
