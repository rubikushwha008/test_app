import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/restaurant_coupons_model.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/restaurant_data_menu.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/model/restaurant_model.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';

class FoodCategoriesTestRepository extends FoodBaseApi {
  final authPref = AuthenticationTokenSharedPref();
  Future<RestaurantDataTestModel> fetchRestaurantAddress(seoUrl, mobile) async {
    try {
      final latitude = await authPref.getLatitude();
      final longitude = await authPref.getLongitude();
      final updateMap = <String, dynamic>{
        'latitude': latitude,
        'longitude': longitude,
        "seo_url": seoUrl,
        "source": "mobile",
      };

      FormData data = FormData.fromMap(updateMap);
      print(data.fields);
      final dio = dioClient();
      return await dio.post('/Restaurant_data', data: data).then((response) {
        print(response);
        if (response.data['err_code'] == "valid") {
          var results = response.data;
          return RestaurantDataTestModel.fromJson(results);
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        } else {
          throw ("Unable to get restaurants");
        }
      } else {
        rethrow;
      }
    }
  }

  Future<RestaurantCoupons> fetchCouponsData(seoUrl, mobile) async {
    try {
      final updateMap = <String, dynamic>{
        "seo_url": seoUrl,
        "source": "mobile_app",
      };

      FormData data = FormData.fromMap(updateMap);
      // print(data.fields);
      final dio = dioClient();
      return await dio.post('/Available_coupons', data: data).then((response) {
        print(response);
        if (response.data['err_code'] == "valid") {
          dynamic responseData = response.data;
          Map<String, dynamic> dataMap = responseData;

          return RestaurantCoupons.fromJson(dataMap);
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        } else {
          throw ("Unable to get restaurants");
        }
      } else {
        rethrow;
      }
    }
  }

  Future<RestaurantDataManu> fetchRestaurantMenu(seoUrl, mobile) async {
    try {
      final sessionId = await authPref.getSessionId();
      final updateMap = <String, dynamic>{
        "seo_url": seoUrl,
        "m_sess_cart_id": sessionId,
      };
      print(updateMap);

      FormData data = FormData.fromMap(updateMap);
      final dio = dioClient();
      return await dio
          .post('/Restaurant_data/menu', data: data)
          .then((response) {
        print(response);
        if (response.data['err_code'] == "valid") {
          dynamic responseData = response.data;
          Map<String, dynamic> dataMap = responseData;
          return RestaurantDataManu.fromJson(dataMap);
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        } else {
          throw ("Unable to get restaurants");
        }
      } else {
        rethrow;
      }
    }
  }

  Future<dynamic> getCartCountDetails() async {
    try {
      final mSesCartId = await authPref.getSessionId();
      final updateMap = <String, dynamic>{
        "m_sess_cart_id": mSesCartId?.toString()
      };
      FormData data = FormData.fromMap(updateMap);
      final dio = dioClient();
      return await dio
          .post('/cart/get_cart_details', data: data)
          .then((response) {
        print(jsonEncode(response.data));
        if (response.data['err_code'] == "valid") {
          return response.data;
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        } else {
          throw ("Unable to get suggested food stores");
        }
      } else {
        rethrow;
      }
    }
  }

  bool showLabelStatus(
    bool veg,
    bool nonVeg,
    bool other,
    List<FoodItem> foodItems,
  ) {
    // Count each type
    var vegItemsCount =
        foodItems.where((item) => item.foodType == 'Veg').length;
    var nonVegItemsCount =
        foodItems.where((item) => item.foodType == 'Non Veg').length;
    var otherItemsCount =
        foodItems.where((item) => item.foodType == 'Other').length;

    // Handle Veg only
    if (veg && !nonVeg && !other) {
      return vegItemsCount > 0;
    }

    // Handle Non-Veg only
    if (!veg && nonVeg && !other) {
      return nonVegItemsCount > 0;
    }

    // Handle Other only
    if (!veg && !nonVeg && other) {
      return otherItemsCount > 0;
    }

    // Handle Veg + Non-Veg
    if (veg && nonVeg && !other) {
      return vegItemsCount > 0 || nonVegItemsCount > 0;
    }

    // Handle Veg + Other
    if (veg && !nonVeg && other) {
      return vegItemsCount > 0 || otherItemsCount > 0;
    }

    // Handle Non-Veg + Other
    if (!veg && nonVeg && other) {
      return nonVegItemsCount > 0 || otherItemsCount > 0;
    }

    // Handle all (Veg + NonVeg + Other)
    if (veg && nonVeg && other) {
      return foodItems.isNotEmpty;
    }

    // Handle no selection → show all if any items exist
    if (!veg && !nonVeg && !other) {
      return foodItems.isNotEmpty;
    }

    // Fallback
    print('NOT MATCHED ANY CONDITION');
    return false;
  }
}
