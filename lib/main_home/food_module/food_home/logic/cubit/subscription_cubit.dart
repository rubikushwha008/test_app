import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../widgets/theme_toaste.dart';
import '../../../get_cart/cart_hold_values.dart';
import '../../models/my_membership_model.dart';
import '../../models/subscription_initiate_model.dart';
import '../../models/subscription_list_model.dart';
import '../../repository/food_home_repository.dart';

part 'subscription_state.dart';

class SubscriptionCubit extends Cubit<SubscriptionState> {
  SubscriptionCubit() : super(SubscriptionState());

  Future<void> myMembership() async {
    try {
      // if (state.homeBannersTestListModel.topBannersList.isEmpty) {
      //   emit(state.copyWith(dataLoading: true));
      // }
      emit(state.copyWith(membershipLoad: true));
      final homeFirstBanners = await FoodHomeRepository().myMembership();
      emit(state.copyWith(myMemberhsip: homeFirstBanners));
      return;
    } catch (e) {
      emit(state.copyWith(membersipError: e.toString()));
      ThemeToast.errorToast(e.toString());
      return;
    }
  }

  Future<void> fetchSubscriptionList() async {
    try {
      // if (state.homeBannersTestListModel.topBannersList.isEmpty) {
      //   emit(state.copyWith(dataLoading: true));
      // }
      emit(state.copyWith(subscriptionLoad: true));
      final homeFirstBanners =
          await FoodHomeRepository().fetchSubscriptionList();
      emit(state.copyWith(subscriptionListModel: homeFirstBanners));
      return;
    } catch (e) {
      emit(state.copyWith());
      // ThemeToast.errorToast(e.toString());
      return;
    }
  }

  subscriptionInitiate(amount, id) async {
    try {
      emit(state.copyWith(subInitiateLoad: true, selectedSubscriptionId: id));
      SubscriptionInitateModel walletRechargeRazorpayResponse =
          await FoodHomeRepository().subscriptionInitiate(amount, id);

      emit(state.copyWith(
          subscriptionPhonepeData: walletRechargeRazorpayResponse,
          subInitiateSuccess: true));
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  removeSubscription(id) async {
    try {
      emit(state.copyWith(removeSubLoad: true));
      bool status = await FoodHomeRepository().removeMembership(id);

      if (status == true) {
        CartTempHoldValues.membershipPlanId = '0';
        emit(state.copyWith(removeSubLoad: false, removeSubSuccess: true));
      } else {
        emit(state.copyWith(removeSubLoad: false));
      }
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  moneyUpdate(refId) async {
    try {
      emit(state.copyWith(subInitiateLoad: true));
      bool status = await FoodHomeRepository().subscriptionUpdate(refId);
      if (status == true) {
        emit(state.copyWith(paymentSucess: true));
      }
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }
}
