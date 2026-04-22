import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:willcartfood/main_home/accounts/repository/cms_data_repository.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiHeaders.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
import 'package:willcartfood/version_control/models/version_control_model.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

part 'version_control_state.dart';

class VersionControlCubit extends Cubit<VersionControlState> {
  // VersionControlCubit() : super(VersionControlInitial());

  VersionControlCubit() : super(const VersionControlState());

  Future<void> fetchRepository() async {
    try {
      final subCategoryList =
          await CmsDataRepository().fetchVersionControlData();
      print(subCategoryList);
      emit(state.copyWith(
          versionControlData: subCategoryList, dataLoading: true));
    } catch (e) {
      print('ERROR FETCHING SubCategory $e');
      ThemeToast.errorToast(e.toString());
      emit(state.copyWith(error: e.toString(), dataLoading: true));
    }
  }
}
