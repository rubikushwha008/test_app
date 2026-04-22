import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiHeaders.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';

import '../model/my_rewards_model.dart';
import 'my_rewards_state.dart';

class MyRewardsCubit extends Cubit<MyRewardsState> {
  String page;
  MyRewardsCubit({required this.page}) : super(MyRewardsLoadingStates()) {
    fetchRepository();
  }
  final authPref = AuthenticationTokenSharedPref();
  void fetchRepository() async {
    print('0000000000000');
    String? token = await authPref.getAccessToken();
    try {
      print('11111111111');
      API api = API(url: '$baseUrl/customer/Rewardpoints');
      api.getRequest(
        ApiHeaders.defaultJobPosts(accessToken: token!, page: page),
        (response) {
          print(response);
          emit(MyRewardsLoadedState(MyRewardsModel.fromJson(response)));
        },
        (error) {
          emit(MyRewardsErrorState(error.toString()));
        },
      );
    } catch (ex) {
      emit(MyRewardsErrorState(ex.toString()));
    }
  }

  void claimRepository(BuildContext context) async {
    print('@@@@@');
    String? token = await authPref.getAccessToken();
    try {
      print('##########');
      API api = API(url: '$baseUrl/customer/Rewardpoints/claim');
      api.getRequest(
        ApiHeaders.rewardclaim_Api(
          accessToken: token!,
        ),
        (response) {
          print(response);
          fetchRepository();
        },
        (error) {
          emit(MyRewardsErrorState(error.toString()));
        },
      );
    } catch (ex) {
      emit(MyRewardsErrorState(ex.toString()));
    }
  }
}
