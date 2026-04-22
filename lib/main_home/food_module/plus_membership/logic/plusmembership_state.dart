part of 'plusmembership_bloc.dart';

@immutable
abstract class PlusmembershipState {}

class PlusmembershipInitial extends PlusmembershipState {}

class PlusMembershipDetailsLoadedSuccess extends PlusmembershipState {
  PlusMembershipDetailsLoadedSuccess(
      {required this.plusMembershipData,
      required this.status,
      required this.subscribe_end_date,
      required this.plusMembershipBenefits});

  PlusMembershipSettingsModel plusMembershipData;
  List<PlusMembershipBenfitsModel> plusMembershipBenefits;
  dynamic status;
  String subscribe_end_date;

  @override
  List<Object> get props => [plusMembershipData, plusMembershipBenefits];
}

class MembershipOrderCreatedSuccess extends PlusmembershipState {
  MembershipOrderCreatedSuccess({required this.createMemberData});
  CreateMembershipResponse createMemberData;

  @override
  List<Object> get props => [createMemberData];
}

class MembershipConfirmedSuccess extends PlusmembershipState {}
