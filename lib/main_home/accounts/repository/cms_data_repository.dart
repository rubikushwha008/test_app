import 'dart:io';

import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/accounts/models/cancel_policy_model.dart';
import 'package:willcartfood/main_home/accounts/models/cms_data_model.dart';
import 'package:willcartfood/main_home/accounts/models/faqs_model.dart';
import 'package:willcartfood/main_home/accounts/models/previcy_policy.dart';
import 'package:willcartfood/main_home/accounts/models/terms_and_conditons_model.dart';
import 'package:willcartfood/main_home/food_module/get_cart/cart_hold_values.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
import 'package:willcartfood/version_control/models/version_control_model.dart';

class CmsDataRepository extends FoodBaseApi {
  CmsDataRepository();
  final authPref = AuthenticationTokenSharedPref();

  // Future<FaqResponseModel> featchFaqsData() async {
  //   try {
  //     return await makeIsolateApiCallWithInternetCheck(
  //       (Map<String, dynamic> params) async {

  //         return _featchFaqsDataIsolate();
  //       },
  //       {
  //         '': '',
  //       },
  //     );
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<FaqResponseModel> featchFaqsData() async {
    try {
      final dio = dioClient();
      return await dio.get("faqs").then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);
          return FaqResponseModel.fromMap(response.data);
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

  // Future<AboutUsResponse> featchAboutUsData() async {
  //   try {
  //     return await makeIsolateApiCallWithInternetCheck(
  //       (Map<String, dynamic> params) async {
  //         return _featchAboutUsDataIsolate();
  //       },
  //       {
  //         '': '',
  //       },
  //     );
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<AboutUsResponse> featchAboutUsData() async {
    try {
      final dio = dioClient();
      return await dio.get("cms/about_us").then((response) {
        if (response.data['err_code'] == "valid") {
          print(response.data);
          return AboutUsResponse.fromMap(response.data);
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

//  Future<TermsAndCondiResponseModel> featchTermsAndConditions() async {
//     try {
//       return await makeIsolateApiCallWithInternetCheck(
//         (Map<String, dynamic> params) async {
//           return _featchTermsAndConditionsIsolate();
//         },
//         {
//           '': '',
//         },
//       );
//     } catch (e) {
//       rethrow;
//     }
//   }

  Future<TermsAndCondiResponseModel> featchTermsAndConditions() async {
    try {
      final dio = dioClient();
      return await dio.get("cms/terms_and_conditions").then((response) {
        if (response.data['err_code'] == "valid") {
          return TermsAndCondiResponseModel.fromMap(response.data);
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

  // Future<PrivacyPolicyResponseModel> featchPrivacyPolicyConditions() async {
  //   try {
  //     return await makeIsolateApiCallWithInternetCheck(
  //       (Map<String, dynamic> params) async {
  //         return _featchPrivacyPolicyConditionsIsolate();
  //       },
  //       {
  //         '': '',
  //       },
  //     );
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<PrivacyPolicyResponseModel> featchPrivacyPolicyConditions() async {
    try {
      final dio = dioClient();
      return await dio.get("cms/privacy_policy").then((response) {
        if (response.data['err_code'] == "valid") {
          return PrivacyPolicyResponseModel.fromMap(response.data);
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

  // Future<CancelPolicyResponseModel> featchCancellationPolicy() async {
  //   try {
  //     return await makeIsolateApiCallWithInternetCheck(
  //       (Map<String, dynamic> params) async {
  //         return _featchCancellationPolicyIsolate();
  //       },
  //       {
  //         '': '',
  //       },
  //     );
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<CancelPolicyResponseModel> featchCancellationPolicy() async {
    try {
      final dio = dioClient();
      return await dio.get("cms/cancellation_policy").then((response) {
        if (response.data['err_code'] == "valid") {
          return CancelPolicyResponseModel.fromMap(response.data);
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

  Future<CancelPolicyResponseModel> featchPricingPolicy() async {
    try {
      final dio = dioClient();
      return await dio.get("cms/pricing").then((response) {
        if (response.data['err_code'] == "valid") {
          return CancelPolicyResponseModel.fromMap(response.data);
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

  Future<VersionControlModel> fetchVersionControlData() async {
    try {
      FormData data = FormData.fromMap({
        'platform_type': Platform.isAndroid ? 'android' : 'ios',
        'version':
            Platform.isAndroid ? userAndroidAppVersion : userIosAppVersion,
      });
      final dio = dioClient();
      return await dio.post("Version_control", data: data).then((response) {
        print(response);
        return VersionControlModel.fromJson(response.data);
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
