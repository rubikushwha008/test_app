import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/Api/ApiHeaders.dart';
import 'package:willcartfood/main_home/food_module/common_food/Repository/Api.dart';
import 'package:willcartfood/main_home/order_details/model/order_detail_model.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';

import '../../../../utility/api_manager/config/base_api.dart';
import '../../model/payment_response_model.dart';
import 'payment_service.dart';
part 'OrderDetails_state.dart';

class OrderDetailsCubit extends Cubit<OrderDetailsState> {
  final String refId;
  OrderDetailsCubit({required this.refId}) : super(OrderDetailsLoadingState()) {
    fetchRepository();
  }

  final authPref = AuthenticationTokenSharedPref();

  /// ================= FETCH ORDER DETAILS =================
  void fetchRepository() async {
    try {
      String? token = await authPref.getAccessToken();

      API api = API(url: '$baseUrl/customer/Service_order_view');
      api.getRequest(
        ApiHeaders.defaultOrderDetailsModel(
          refId: refId,
          accessToken: token!,
        ),
        (response) {
          emit(OrderDetailsLoadedState(
            OrderDetailsModel.fromJson(response["data"]),
          ));
        },
        (error) {
          emit(OrderDetailsErrorState(error.toString()));
        },
      );
    } catch (e) {
      emit(OrderDetailsErrorState(e.toString()));
    }
  }
}
