import 'package:bloc/bloc.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:meta/meta.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiHeaders.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
import '../../Model/CareerView.dart';

part 'CareerView_state.dart';

class CareerViewCubit extends Cubit<CareerViewState> {
  String id;

  CareerViewCubit(this.id) : super(CareerViewLoadingStates()) {
    fetchRepository();
  }
  void fetchRepository() async {
    try {
      API api = API(url: '$baseUrl/customer/job_posts/view');
      api.getRequest(
        ApiHeaders.defaultCareerView(
          id: id,
        ),
        (response) {
          emit(CareerViewLoadedState(CareerView.fromJson(response)));
        },
        (error) {
          emit(CareerViewErrorState(error.toString()));
        },
      );
    } catch (ex) {
      emit(CareerViewErrorState(ex.toString()));
    }
  }
}
