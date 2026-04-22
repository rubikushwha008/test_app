import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/Support/model/support_model.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
import 'support_data_state.dart';

class SupportCubit extends Cubit<SupportApiState> {
  SupportCubit() : super(SupportApiLoadingState()) {
    fetchRepository();
  }
  void fetchRepository() async {
    try {
      API api = API(url: '$baseUrl/site_settings');
      api.getRequest(
        {},
        (response) {
          emit(SupportApiLoadedState(SupportDataModel.fromJson(response)));
        },
        (error) {
          emit(SupportApiErrorState(error.toString()));
        },
      );
    } catch (ex) {
      emit(SupportApiErrorState(ex.toString()));
    }
  }
}
