import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:willcartfood/main_home/food_module/plus_membership/model/create_membership_response_model.dart';
import 'package:willcartfood/main_home/food_module/plus_membership/model/plusMembership_benfits_model.dart';
import 'package:willcartfood/main_home/food_module/plus_membership/model/plusMembership_settings_model.dart';
import 'package:willcartfood/main_home/food_module/plus_membership/repository/plusmembership_repository.dart';

part 'plusmembership_event.dart';
part 'plusmembership_state.dart';

// status - 0 ( not subscribed )  ( exipry-date - '' )
// status - 1 ( active ) ( exipry-date - date will come )
// status - 2 ( expired ) ( exipry-date - '' )

class PlusmembershipBloc
    extends Bloc<PlusmembershipEvent, PlusmembershipState> {
  PlusMembershipRepository plusMembershipRepository;
  PlusmembershipBloc({required this.plusMembershipRepository})
      : super(PlusmembershipInitial()) {
    on<PlusmembershipEvent>((event, emit) async {
      if (event is getMemberShipDetailsEvent) {
        try {
          print('Getting membership details');
          final PlusMemResponse =
              await plusMembershipRepository.loadMembershipDetails();
          print(PlusMemResponse);
          var settingsData = PlusMemResponse['settings'];
          var benfitsData = PlusMemResponse['benefits'];
          print('****MEMBERSHIP DETAILS EMITTED******');
          emit(PlusMembershipDetailsLoadedSuccess(
              status: PlusMemResponse['status'],
              subscribe_end_date: PlusMemResponse['subscribe_end_date'],
              plusMembershipBenefits: List.from(benfitsData)
                  .map((e) => PlusMembershipBenfitsModel.fromJson(e))
                  .toList(),
              plusMembershipData: PlusMembershipSettingsModel(
                  id: settingsData['id'],
                  amount: settingsData['amount'],
                  cutoffAmount: settingsData['cutoff_amount'],
                  durationMonths: settingsData['duration_months'],
                  deliveryFee: settingsData['delivery_fee'],
                  deliveryFeeAbovePrice:
                      settingsData['delivery_fee_above_price'],
                  discountPercentage: settingsData['discount_percentage'],
                  updatedAt: settingsData['updated_at'],
                  status: settingsData['status'])));
          return;
        } catch (e) {
          print(e.toString());
          // ThemeToast().ErrorToast(e.toString());
          return;
        }
      }

      if (event is CreateMemberShipOrderEvent) {
        try {
          print('Create membership');
          final createMemResponse = await plusMembershipRepository
              .createMembershipOrder(event.plan_amount);
          print('****CREATE ORDER RESPONSE EMITTED******');
          print('*****');
          var data = createMemResponse['data'];
          print(jsonEncode(data));
          emit(MembershipOrderCreatedSuccess(
              createMemberData: CreateMembershipResponse(
                  planAmount: data['plan_amount'],
                  customerEmail: data['customer_email'],
                  customerMobile: data['customer_mobile'],
                  paymentGatewayAccessKey: data['payment_gateway_access_key'],
                  paymentGatewaySecret: data['payment_gateway_secret'],
                  razorpayOrderId: data['razorpay_order_id'],
                  refId: data['ref_id'])));
          return;
        } catch (e) {
          print(e.toString());
          // ThemeToast().ErrorToast(e.toString());
          return;
        }
      }

      if (event is confirmMembershipOrderEvent) {
        try {
          print('confirm membership');
          final confirmRes =
              await plusMembershipRepository.confirmMemberShipOrder(
                  event.razorpayOrderId, event.paymentRefId);
          print('****CONFIRM MEMBERSHIP RESPONSE EMITTED******');
          print('*****');
          var data = confirmRes['data'];
          print(jsonEncode(data));
          emit(MembershipConfirmedSuccess());
          return;
        } catch (e) {
          print(e.toString());
          // ThemeToast().ErrorToast(e.toString());
          return;
        }
      }
      // TODO: implement event handler
    });
  }
}
