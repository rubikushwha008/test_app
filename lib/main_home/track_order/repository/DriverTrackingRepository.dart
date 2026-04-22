import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';

import '../model/DriverTrackingModel.dart';
import '../model/delivery_boy_tracking_model.dart';

class DriverTrackingRepository extends FoodBaseApi {
  DriverTrackingRepository();
  final authPref = AuthenticationTokenSharedPref();

  Future<DeliveryBoyTrackingModel> loadDriverLocationData(
      {required String refId}) async {
    try {
      final updateMap = <String, dynamic>{
        'access_token': await authPref.getAccessToken(),
        'ref_id': refId,
      };
      FormData data = FormData.fromMap(updateMap);
      final dio = dioClient();
      return await dio
          .post('/customer/Get_deliveryboy_latlong', data: data)
          .then((response) {
        print('*************************');
        print(data.fields);
        print(response.data);

        print(jsonEncode(response.data));
        print('*************************');
        if (response.data['err_code'] == "valid") {
          // var deliveryboy = response.data['deliveryboy_location'];
          // var customer = response.data['customer_location'];
          // print(customer);

          return DeliveryBoyTrackingModel.fromJson(response.data);

          // return DriverTrackingModel(errCode: 'valid', title: '', deliveryboyLocation: DeliveryboyLocation(latitude: response.data['customer_location']['delivery_lat'],longitude: response.data['customer_location']
          //             ['delivery_lng']), customerLocation: CustomerLocation(deliveryLat: response.data['deliveryboy_location']
          //             ['latitude'], deliveryLng: response.data['deliveryboy_location']
          //             ['longitude']));
          // return response.data['message'];
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        } else {
          throw ("Unable to update token");
        }
      } else {
        rethrow;
      }
    }
  }
}
