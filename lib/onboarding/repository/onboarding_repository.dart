// import 'package:dio/dio.dart';
// import 'package:willcartfood/onboarding/models/onboarding_model.dart';
// import 'package:willcartfood/utility/api_manager/config/base_api.dart';

// class OnBoardingRepository extends FoodBaseApi {
//   Future<List<OnboardingModel>> fetchOnBoardingData() async {
//     try {
//       final dio = dioClient();
//       final response = await dio.post('Onboarding_banners');

//       final data = response.data;

//       if (data['err_code'] == "valid") {
//         print('1111');
//         return onboardingModelFromMap(data);
//       } else {
//         throw data['message'];
//       }
//     } catch (e) {
//       if (e is DioException) {
//         if (e.response?.statusCode == 500) {
//           throw Exception('Server error');
//         } else {
//           throw Exception('Unable to fetch data');
//         }
//       } else {
//         rethrow;
//       }
//     }
//   }
// }

import 'package:dio/dio.dart';
import 'package:willcartfood/onboarding/models/onboarding_model.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';
import 'package:willcartfood/utility/api_manager/helper/isolate_api_call_internet_checker.dart';

class OnBoardingRepository extends FoodBaseApi {
  Future<List<OnboardingModel>> fetchOnBoardingData() async {
    try {
      final dio = dioClient();

      // Call makeIsolateApiCallWithInternetCheck here
      return await makeIsolateApiCallWithInternetCheck(
        (Map<String, dynamic> params) async {
          final dio = params['dio'] as Dio;

          final response = await dio.post('Onboarding_banners');

          final data = response.data;

          if (data['err_code'] == "valid") {
            print('1111');
            return onboardingModelFromMap(data);
          } else {
            throw data['message'];
          }
        },
        {'dio': dio},
      );
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw Exception('Server error');
        } else {
          throw Exception('Unable to fetch data');
        }
      } else {
        rethrow;
      }
    }
  }
}
