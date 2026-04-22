part of 'plusmembership_bloc.dart';

@immutable
abstract class PlusmembershipEvent {}

class getMemberShipDetailsEvent extends PlusmembershipEvent {}

class CreateMemberShipOrderEvent extends PlusmembershipEvent {
  CreateMemberShipOrderEvent({required this.plan_amount});
  final String plan_amount;
}

class confirmMembershipOrderEvent extends PlusmembershipEvent {
  confirmMembershipOrderEvent(
      {required this.razorpayOrderId, required this.paymentRefId});
  final String razorpayOrderId;
  final String paymentRefId;
}
