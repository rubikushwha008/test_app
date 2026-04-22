import 'package:dio/dio.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/food_home/models/best_selling_resto_model.dart';
import 'package:willcartfood/main_home/food_module/food_home/models/deals_model.dart';
import 'package:willcartfood/main_home/food_module/food_home/models/home_categories_model.dart';
import 'package:willcartfood/main_home/food_module/food_home/models/home_second_banners.dart';
import 'package:willcartfood/main_home/food_module/food_home/models/home_top_banners_model.dart';
import 'package:willcartfood/main_home/food_module/food_home/models/more_restaurents_model.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

import '../models/home_page_support_model.dart';
import '../models/membership_banner_model.dart';
import '../models/my_membership_model.dart';
import '../models/page_nation_model.dart';
import '../models/subscription_initiate_model.dart';
import '../models/subscription_list_model.dart';

class FoodHomeRepository extends FoodBaseApi {
  FoodHomeRepository();

  final authPref = AuthenticationTokenSharedPref();

  //get food home top banners

  Future<MembershipBannerModel> fetchMemberBanner() async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accessToken,
      });
      final dio = dioClient();
      return await dio
          .post('Membership/home_page_banner', data: data)
          .then((response) {
        print("Member Banner $response");
        if (response.data['err_code'] == "valid") {
          var results = response.data;
          return MembershipBannerModel.fromJson(results);
          // return response.data['message'];
        } else {
          if (response.data['error_type'] != "invalid_login") {
            ThemeToast.errorToast(response.data['message'].toString());
          }

          throw (response.data);
        }
      });
    } catch (e) {
      print("Member $e");
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      } else {
        rethrow;
      }
    }
  }

  Future<MyMembershipModel> myMembership() async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accessToken,
      });
      final dio = dioClient();
      return await dio.post('membership/my_plan', data: data).then((response) {
        print("Member subscription $response");
        if (response.data['err_code'] == "valid") {
          var results = response.data;
          return MyMembershipModel.fromJson(results);
          // return response.data['message'];
        } else {
          throw (response.data);
        }
      });
    } catch (e) {
      print("Member $e");
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      } else {
        rethrow;
      }
    }
  }

  Future<SubscriptionListModel> fetchSubscriptionList() async {
    try {
      final accessToken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accessToken,
      });
      final dio = dioClient();
      return await dio.post('membership', data: data).then((response) {
        print("Member subscription $response");
        if (response.data['err_code'] == "valid") {
          var results = response.data;
          return SubscriptionListModel.fromJson(results);
          // return response.data['message'];
        } else {
          if (response.data['error_type'] != "invalid_login") {
            ThemeToast.errorToast(response.data['message'].toString());
          }

          throw (response.data);
        }
      });
    } catch (e) {
      print("Member $e");
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      } else {
        rethrow;
      }
    }
  }

  Future<bool> removeMembership(id) async {
    try {
      final accessToken = await authPref.getAccessToken();
      final seSCartId = await authPref.getSessionId();
      FormData data = FormData.fromMap({
        'access_token': accessToken,
        'membership_plan_id': id,
        "m_sess_cart_id": seSCartId,
      });
      print("remove ${data.fields}");
      final dio = dioClient();
      return await dio
          .post('cart/remove_membership_plan', data: data)
          .then((response) {
        print("Remove subscription $response");
        if (response.data['err_code'] == "valid") {
          // var results = response.data;
          return true;
          // return response.data['message'];
        } else {
          ThemeToast.errorToast("Membership remove error");
          return false;
        }
      });
    } catch (e) {
      print("Member $e");
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      } else {
        rethrow;
      }
    }
  }

  Future<FoodHomeBannersTopListModel> featchFoodHomeTopBanners() async {
    try {
      final latitude = await authPref.getLatitude();
      final longitude = await authPref.getLongitude();
      FormData data = FormData.fromMap({
        'latitude': latitude,
        'longitude': longitude,
        'position': 'one',
      });
      final dio = dioClient();
      return await dio.post('home', data: data).then((response) {
        print("BANNER $response");
        if (response.data['err_code'] == "valid") {
          var results = response.data;
          return FoodHomeBannersTopListModel.fromMap(results);
          // return response.data['message'];
        } else {
          return FoodHomeBannersTopListModel(
              topBannersList: [], userappHomeScreen: '');
          // throw (response.data);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      } else {
        rethrow;
      }
    }
  }

  Future<HomePageSupportModel> fetchHomeSupport() async {
    try {
      final latitude = await authPref.getLatitude();
      final longitude = await authPref.getLongitude();
      FormData data = FormData.fromMap({
        'latitude': latitude,
        'longitude': longitude,
      });
      final dio = dioClient();
      return await dio
          .post('Home_page_support_number', data: data)
          .then((response) {
        print("Home Support $response");
        if (response.data['err_code'] == "valid") {
          var results = response.data;
          if (response.data['data'].isNotEmpty) {
            return HomePageSupportModel.fromJson(results);
          } else {
            return HomePageSupportModel(
                errCode: response.data['err_code'],
                data:
                    HomePageData(contactNumber: '', whatsappContactNumber: ''));
          }

          // return response.data['message'];
        } else {
          return HomePageSupportModel(
              errCode: response.data['err_code'],
              data: HomePageData(contactNumber: '', whatsappContactNumber: ''));
          // throw (response.data);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      } else {
        rethrow;
      }
    }
  }

  ///get food second banners

  Future<FoodHomeBannersSecondListModel> featchFoodHomeSecondBanners() async {
    try {
      final latitude = await authPref.getLatitude();
      final longitude = await authPref.getLongitude();
      FormData data = FormData.fromMap({
        'latitude': latitude,
        'longitude': longitude,
        'position': 'two',
      });
      final dio = dioClient();
      return await dio.post('Static_banners', data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          var results = response.data;
          return FoodHomeBannersSecondListModel.fromMap(results);
          // return response.data['message'];
        } else {
          throw (response.data);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else if (e.response?.statusCode == 508) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      } else {
        rethrow;
      }
    }
  }

  ///get food home categories

  Future<FoodCategoriesResponseModel> featchFoodHomeCategory() async {
    try {
      final accessToken = await authPref.getAccessToken();
      final latitude = await authPref.getLatitude();
      final longitude = await authPref.getLongitude();
      FormData data = FormData.fromMap({
        'access_token': accessToken,
        'latitude': latitude,
        'longitude': longitude,
      });
      final dio = dioClient();
      return await dio.post('Categories', data: data).then((response) {
        print('category home $response');
        if (response.data['err_code'] == "valid") {
          var results = response.data;
          return FoodCategoriesResponseModel.fromJson(results);
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else if (e.response?.statusCode == 508) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      } else {
        rethrow;
      }
    }
  }

  ///get home deals

  Future<DealsRestaurentHomeResponseModel> featchHomeDeals() async {
    try {
      final accessToken = await authPref.getAccessToken();
      final latitude = await authPref.getLatitude();
      final longitude = await authPref.getLongitude();
      FormData data = FormData.fromMap({
        'access_token': accessToken,
        'latitude': latitude,

        ///latitude,
        'longitude': longitude,

        ///longitude,
        'page': 1,
        'is_exclusive': 'yes',
      });

      final dio = dioClient();
      return await dio.post('items/by_tag', data: data).then((response) {
        print("items by tag $response");
        if (response.data['err_code'] == "valid") {
          var results = response.data['data'];
          return DealsRestaurentHomeResponseModel.fromJson(results);
          // return response.data['message'];
        } else {
          return DealsRestaurentHomeResponseModel(
              errCode: response.data['err_type'],
              results: [],
              title: response.data['title'],
              message: response.data['message'],
              image: response.data['image'],
              paginationTestModel:
                  PaginationTestModel(currentPage: 1, lastPage: 1));
          // throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else if (e.response?.statusCode == 508) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      } else {
        rethrow;
      }
    }
  }

  ///get home best selling

  Future<BestSellingRestaurentTestResponseModel> featchHomeBestSelling() async {
    try {
      final accessToken = await authPref.getAccessToken();
      final latitude = await authPref.getLatitude();
      final longitude = await authPref.getLongitude();
      FormData data = FormData.fromMap({
        'access_token': accessToken,
        'latitude': latitude,

        ///latitude,
        'longitude': longitude,
        'page': 1,

        ///longitude,
        'is_trending': 'yes',
      });
      final dio = dioClient();
      return await dio.post('items/by_tag', data: data).then((response) {
        if (response.data['err_code'] == "valid") {
          var results = response.data['data'];
          return BestSellingRestaurentTestResponseModel.fromJson(results);
          // return response.data['message'];
        } else {
          return BestSellingRestaurentTestResponseModel(results: []);
          // throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else if (e.response?.statusCode == 508) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Unable to connect to the server at this time. Please try again");
        }
      } else {
        rethrow;
      }
    }
  }

  ///load more restaurents

  Future<MoreRestaurentResponseModel> featchMoreHomeRestaurents(
      {int page = 1}) async {
    try {
      final accessToken = await authPref.getAccessToken();
      final latitude = await authPref.getLatitude();
      final longitude = await authPref.getLongitude();
      FormData data = FormData.fromMap({
        'access_token': accessToken,
        'latitude': latitude,
        'longitude': longitude,
        'page': page,
        'limit': 10,
      });
      print(data.fields);
      final dio = dioClient();
      return await dio.post('items/by_tag', data: data).then((response) {
        print(response);
        if (response.data['err_code'] == "valid") {
          var results = response.data['data'];
          return MoreRestaurentResponseModel.fromJson(results);
          // return response.data['message'];
        } else {
          return MoreRestaurentResponseModel(
              results: [], paginationTestModel: PaginationTestModel.initial());
          // throw (response.data['message']);
        }
      });
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else if (e.response?.statusCode == 508) {
          throw ("Unable to connect to the server at this time. Please try again");
        } else {
          throw ("Something went wrong Unable to get restaurants");
        }
      } else {
        rethrow;
      }
    }
  }

  Future<SubscriptionInitateModel> subscriptionInitiate(
      String amount, String id) async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,
        'amount': amount,
        'payment_mode': 'Phonepe',
        'membership_id': id
      });
      print('SubScriptionInitiate ADDDD');
      print(data.fields);

      final dio = dioClient();
      return await dio
          .post("membership/initiate_payment", data: data)
          .then((response) {
        print('*****');
        print(response.data);
        if (response.data['err_code'] == "valid") {
          var results = response.data;

          return SubscriptionInitateModel.fromJson(results);
        } else {
          throw (response.data['message']);
        }
      });
    } catch (e) {
      print('Helloooooooooo Hellooooooo');
      print(e);
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        }
      }
      rethrow;
    }
  }

  Future<bool> subscriptionUpdate(refId) async {
    try {
      final accesstoken = await authPref.getAccessToken();
      FormData data = FormData.fromMap({
        'access_token': accesstoken,
        // 'razorpay_order_id': razorData.razorpayOrderId,
        'ref_id': refId,
        // 'payment_gateway_id': id
      });
      print('WALLETTTTT ADDDD');
      print(data.fields);

      final dio = dioClient();
      return await dio
          .post("Membership/status_update", data: data)
          .then((response) {
        if (response.data['err_code'] == "valid") {
          print('*****');
          print(response.data);

          return true;
        } else {
          return false;
        }
      });
    } catch (e) {
      print('Helloooooooooo Hellooooooo');
      print(e);
      if (e is DioException) {
        if (e.response?.statusCode == 500) {
          throw ("Server error");
        }
      }
      rethrow;
    }
  }
}
