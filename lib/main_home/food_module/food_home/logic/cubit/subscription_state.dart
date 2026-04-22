part of 'subscription_cubit.dart';

class SubscriptionState extends Equatable {
  final bool subscriptionLoad;
  final String error;
  final SubscriptionListModel? subscriptionListModel;
  final bool subInitiateLoad;
  final bool subInitiateSuccess;
  final SubscriptionInitateModel? subscriptionPhonepeData;
  final bool removeSubLoad;
  final bool removeSubSuccess;
  final bool paymentSucess;
  final String selectedSubscriptionId;

  final bool? membershipLoad;
  final MyMembershipModel? myMemberhsip;
  final String? membersipError;
  const SubscriptionState(
      {this.subscriptionLoad = false,
      this.error = '',
      this.subscriptionListModel,
      this.subInitiateLoad = false,
      this.subInitiateSuccess = false,
      this.subscriptionPhonepeData,
      this.removeSubLoad = false,
      this.removeSubSuccess = false,
      this.paymentSucess = false,
      this.selectedSubscriptionId = '',
      this.membershipLoad = false,
      this.myMemberhsip,
      this.membersipError});

  @override
  List<Object?> get props => [
        subscriptionLoad,
        error,
        subscriptionListModel,
        subInitiateLoad,
        subInitiateSuccess,
        subscriptionPhonepeData,
        removeSubLoad,
        removeSubSuccess,
        paymentSucess,
        selectedSubscriptionId,
        membershipLoad,
        myMemberhsip,
        membersipError
      ];

  SubscriptionState copyWith(
      {bool? subscriptionLoad,
      String? error,
      SubscriptionListModel? subscriptionListModel,
      bool? subInitiateLoad,
      bool? subInitiateSuccess,
      SubscriptionInitateModel? subscriptionPhonepeData,
      bool? removeSubLoad,
      bool? removeSubSuccess,
      bool? paymentSucess,
      String? selectedSubscriptionId,
      bool? membershipLoad,
      MyMembershipModel? myMemberhsip,
      String? membersipError}) {
    return SubscriptionState(
        error: error ?? "",
        subscriptionLoad: subscriptionLoad ?? false,
        subscriptionListModel:
            subscriptionListModel ?? this.subscriptionListModel,
        subInitiateLoad: subInitiateLoad ?? false,
        subInitiateSuccess: subInitiateSuccess ?? false,
        subscriptionPhonepeData:
            subscriptionPhonepeData ?? this.subscriptionPhonepeData,
        removeSubLoad: removeSubLoad ?? false,
        removeSubSuccess: removeSubSuccess ?? false,
        paymentSucess: paymentSucess ?? false,
        selectedSubscriptionId: selectedSubscriptionId ?? '',
        membershipLoad: membershipLoad ?? false,
        myMemberhsip: myMemberhsip ?? this.myMemberhsip,
        membersipError: membersipError ?? '');
  }
}
