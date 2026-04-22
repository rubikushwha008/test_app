import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/catering_request_add/model/CateringRequestModel.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiResponseErrorMassage.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
part 'CateringRequest_state.dart';

class CateringRequestCubit extends Cubit<CateringRequestSate> {
  CateringRequestCubit() : super(CateringRequestInitial());
  final authPref = AuthenticationTokenSharedPref();
  cateringRequests({
    required String mobile,
    required String name,
    required String address,
    // required String pinCode,
    required String typeFunction,
    required String packs,
    required String instructions,
    required String restaurantsId,
  }) async {
    emit(CateringRequestLoading());
    String? access = await authPref.getAccessToken();
    try {
      API api = API(url: '$baseUrl/customer/Catering_requests/add');

      api.postApi({
        "access_token": access,
        "name": name,
        "mobile": mobile,
        "address": address,
        // "pincode": pinCode,
        "type": typeFunction,
        "no_of_packs": packs,
        "instructions": instructions,
        "restaurants_id": restaurantsId
      }, isTrue: false, (response) {
        print(" access $access");
        print("restaurantsId $restaurantsId");
        print(api.postApi);
        print(response);
        CateringRequestModel value = CateringRequestModel.fromJson(response);
        if (value.errCode == ApiResponseErrorMassage.valid) {
          // print('object');
          emit(CateringRequestFound());
          emit(CateringRequestError(value.message));
        } else {
          emit(CateringRequestError(value.message));
          emit(CateringRequestFound());
        }
      }, (error) {
        emit(CateringRequestError(error.toString()));
        emit(CateringRequestFound());
      });
    } catch (ex) {
      print('error Part 4');
      emit(CateringRequestError(ex.toString()));
      emit(CateringRequestFound());
    }
  }
}
