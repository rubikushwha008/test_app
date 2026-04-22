import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiHeaders.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiResponseErrorMassage.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
import '../../Model/MyCteringRequest.dart';

part 'api_state.dart';

class CateeringRequestCubit extends Cubit<ApiState> {
  String seoUrl;
  CateeringRequestCubit({required this.seoUrl}) : super(ApiLoadingState()) {
    fetchRepository();
  }
  final authPref = AuthenticationTokenSharedPref();
  void fetchRepository() async {
    String? token = await authPref.getAccessToken();
    try {
      API api = API(url: '$baseUrl/customer/Catering_requests');
      api.getRequest(
        ApiHeaders.defaultCateringRequest(accessToken: token),
        (response) {
          print(response.toString());
          final data = MyCteringRequest.fromJson(response);
          if (data.errCode == ApiResponseErrorMassage.valid) {
            emit(ApiLoadedState(MyCteringRequest.fromJson(response)));
          } else {
            emit(ApiErrorState(data.message.toString()));
          }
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
