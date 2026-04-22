import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiHeaders.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
import '../../model/AboutRestaurant.dart';
part 'api_state.dart';

class AboutRestaurantCubit extends Cubit<ApiState> {
  String seoUrl;
  AboutRestaurantCubit({required this.seoUrl}) : super(ApiLoadingState()) {
    fetchRepository();
  }

  final authPref = AuthenticationTokenSharedPref();

  void fetchRepository() async {
    String? token = await authPref.getAccessToken();
    try {
      API api = API(url: '$baseUrl/Restaurant_data/about_us');
      api.getRequest(
        ApiHeaders.defaultAboutRestaurantModel(
            seoUrl: seoUrl, accessToken: token),
        (response) {
          emit(ApiLoadedState(AboutRestaurantModel.fromJson(response)));
        },
        (error) {
          emit(ApiErrorState(error.toString()));
        },
      );
    } catch (ex) {
      emit(ApiErrorState(ex.toString()));
    }
  }
}
