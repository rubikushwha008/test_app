import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiResponseErrorMassage.dart';
import 'package:willcartfood/main_home/food_module/get_cart/cart_hold_values.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/model/get_cart_test_model.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/repository/get_cart_test_repository.dart';

part 'get_cart_test_state.dart';

class GetCartTestCubit extends Cubit<GetCartTestState> {
  final GetCartTestRepository getCartTestRepository;
  GetCartTestCubit(this.getCartTestRepository)
      : super(GetCartTestLoadingStates(null));

  fetchCartTestData(
      {String? tipAmount,
      String? customerAddressId,
      dynamic getcartloadingData,
      String? nDeliveryType,
      String? smile,
      required bool addressChanged,
      String? cookingRequests,
      String? specialDelieryInstructions,
      String? nCouponCode,
      int? mainIndex,
      bool? dataLoading,
      required String donation}) async {
    String? appliedDeliveryType = CartTempHoldValues.appliedDeliveryType;
    try {
      if (getcartloadingData == null) {
        print("NULL LOAD");
        emit(GetCartTestLoadingStates(""));
      } else {
        print("updating $dataLoading");
        // ignore: unrelated_type_equality_checks
        if (mainIndex != null) {
          emit(UpdateCartItemLoading(mainIndex, getcartloadingData, false));
        }
        if (dataLoading == true) {
          print('hhhh');
          emit(UpdateCartItemLoading(0, getcartloadingData, dataLoading!));
        }
      }
      //  else {
      //   emit(GetCartTestLoadingStates(getcartloadingData));
      // }
      print("yest ${customerAddressId}");
      final getCartData = await getCartTestRepository.getCartTestData(
          tipAmount: tipAmount,
          customerAddressId: customerAddressId,
          nDeliveryType: nDeliveryType,
          smile: '',
          getcartloadingData: getcartloadingData,
          addressChanged: addressChanged,
          cookingRequests: cookingRequests,
          specialDelieryInstructions: specialDelieryInstructions,
          nCouponCode: nCouponCode,
          donation: donation);
      print("HDJHD $getCartData");
      if (getCartData.errCode == ApiResponseErrorMassage.valid) {
        print(
            'Distance from Cart api response : ${getCartData.data?.smileAmount}');
        emit(GetCartTestLoadedState(getCartData, false));
      }
      if (getCartData.errCode == ApiResponseErrorMassage.invalid) {
        if (appliedDeliveryType == '-1' || appliedDeliveryType != "") {
          emit(GetCartTestInvalidAfterDeliveryOption(
              getCartData.message.toString()));
        }
        print('appliedDelivery Typeeeee');
        emit(GetCartTestInvalidLogin(getCartData.message.toString()));
      }
      if (getCartData.errCode == ApiResponseErrorMassage.invalidExpiredItems) {
        if (appliedDeliveryType == '-1' || appliedDeliveryType != "") {
          emit(GetCartTestInvalidAfterDeliveryOption(
              getCartData.message.toString()));
        }
        Fluttertoast.showToast(
            msg: getCartData.message.toString(),
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.CENTER,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0);
        emit(GetCartTestLoadedState(getCartData, false));
      }
    } catch (e) {
      emit(GetCartTestErrorState(e.toString()));
      emit(GetCartTestInvalidLogin(e.toString()));
    }
  }
}
