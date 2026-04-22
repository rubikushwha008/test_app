import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiHeaders.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
import '../model/offers_banners_view_model.dart';
import 'offers_view_state.dart';

class OffersBannersViewModelCubit extends Cubit<OffersBannersViewState> {
  String offerid;
  OffersBannersViewModelCubit({required this.offerid})
      : super(OffersBannersViewModelLoadingStates()) {
    fetchRepository();
  }
  final authPref = AuthenticationTokenSharedPref();
  void fetchRepository() async {
    print('222222');
    String? token = await authPref.getAccessToken();
    print(token);
    print(offerid);
    try {
      API api = API(url: '$baseUrl/customer/Food_offers/view');
      api.getRequest(
        ApiHeaders.defaultoffersview(accessToken: token!, offerid: offerid),
        (response) {
          print('**********Offer Details view**********');
          print(response);
          emit(OffersBannersViewModelLoadedState(
              OfferesBannersViewModel.fromJson(response)));
        },
        (error) {
          print('api error');
          print(error);
          emit(OffersBannersViewModelErrorState(error.toString()));
        },
      );
    } catch (ex) {
      print('Catch Error');
      print(ex.toString());
      emit(OffersBannersViewModelErrorState(ex.toString()));
    }
  }
}
