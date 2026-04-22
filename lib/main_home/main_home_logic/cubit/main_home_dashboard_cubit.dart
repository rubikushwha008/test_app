import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/main_home_models/main_home_data_model.dart';
import 'package:willcartfood/main_home/main_home_repository/main_home_repository.dart';

import '../../food_module/food_home/models/main_home_model.dart';

part 'main_home_dashboard_state.dart';

class MainHomeDashboardCubit extends Cubit<MainHomeDashboardState> {
  MainHomeRepository mainHomeRepository;
  MainHomeDashboardCubit(this.mainHomeRepository)
      : super(MainHomeDashboardState(
            mainHomeResponseModel: MainHomeModel(
                errCode: '',
                messsage: '',
                banners: [],
                title: '',
                errType: '',
                image: '',
                welcomePageCategories: [])));

  Future<void> fetchHomeDashboardData({bool showLoading = true}) async {
    try {
      emit(state.copyWith(error: null));
      if (showLoading) {
        emit(state.copyWith(dataLoading: true));
      }

      final homeDashboardMapModel = await mainHomeRepository.fetchHomeData();
      emit(state.copyWith(
        mainHomeResponseModel: homeDashboardMapModel,
      ));
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  Future<void> showLoadingOnHome() async {
    emit(state.copyWith(dataLoading: true));
  }
}
