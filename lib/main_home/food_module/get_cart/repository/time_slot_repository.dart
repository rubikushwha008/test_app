import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/get_cart/model/time_slot_model.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';

class TimeSlotRepository extends FoodBaseApi {
  final authPref = AuthenticationTokenSharedPref();
  Future<TimeSlotModel> fetchTimeSlots(String date, String vendorId) async {
    try {
      FormData data = FormData.fromMap({
        'access_token': await authPref.getAccessToken(),
        'date': date,
        'vendor_id': vendorId
      });
      print(data.fields);
      final dio = dioClient();
      return await dio
          .post('/Restaurants/time_slots', data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          return TimeSlotModel.fromJson(response.data);
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      print("catch erre $e");
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      }
      rethrow;
    }
  }
}
