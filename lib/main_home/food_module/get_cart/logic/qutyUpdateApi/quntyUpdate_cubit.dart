import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiHeaders.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiResponseErrorMassage.dart';
import 'package:willcartfood/main_home/food_module/common_food/Massage/Massage.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/main_home/food_module/get_cart/model/quantity_update_model.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
part 'quntyUpdate_state.dart';

class quntyUpdateCubit extends Cubit<quntyUpdateSate> {
  quntyUpdateCubit() : super(quntyUpdateInitial());
  final authPref = AuthenticationTokenSharedPref();
  quntyUpdate({required String qty, required String id}) async {
    print("quantity cubit 0");
    emit(quntyUpdateLoading());
    String? token = await authPref.getAccessToken();
    String? sesCartId = await authPref.getSessionId();

    print("token and sesid");
    try {
      print("quantity cubit 1");
      API api = API(url: '$baseUrl/cart/update_qty');

      api.postApi(
          ApiHeaders.defaultUpdateQty(
            accessToken: token ?? "",
            id: id,
            sesCartId: sesCartId!,
            qty: qty,
          ),
          isTrue: true, (response) {
        print("quantity : res : $response");
        QuntyUpdateModel value = QuntyUpdateModel.fromJson(response);
        if (value.errCode != ApiResponseErrorMassage.valid) {
          emit(quntyUpdateError(Massage.notUserFound));
        } else {
          emit(quntyUpdateFound());
        }
      }, (error) {
        print("error: ${error.toString()}");
        emit(quntyUpdateError(error.toString()));
      });
    } catch (ex) {
      print(" try catch error: ${ex.toString()}");
      emit(quntyUpdateError(ex.toString()));
    }
  }
}
