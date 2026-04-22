import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
import '../../model/JobPostModel.dart';
part 'JobPostsModel_state.dart';

class JobPostsModelCubit extends Cubit<JobPostsModelState> {
  String page;
  String vendorId;
  JobPostsModelCubit({required this.page, required this.vendorId})
      : super(JobPostsModelLoadingStates()) {
    fetchRepository();
  }

  final authPref = AuthenticationTokenSharedPref();
  void fetchRepository() async {
    String? token = await authPref.getAccessToken();
    try {
      API api = API(url: '$baseUrl/customer/job_posts');
      Map<String, String> data = {
        "access_token": token! ?? "",
        "page": page,
        "vendor_id": vendorId
      };
      api.getRequest(
        data,
        (response) {
          print(response);
          emit(JobPostsModelLoadedState(JobPostsModel.fromJson(response)));
        },
        (error) {
          emit(JobPostsModelErrorState(error.toString()));
        },
      );
    } catch (ex) {
      emit(JobPostsModelErrorState(ex.toString()));
    }
  }
}
