// ignore_for_file: must_be_immutable

import 'package:flutter/cupertino.dart';
import '../model/my_rewards_model.dart';

@immutable
abstract class MyRewardsState {}

class MyRewardsInitial extends MyRewardsState {}

class MyRewardsLoadingStates extends MyRewardsState {}

class MyRewardsLoadedState extends MyRewardsState {
  late MyRewardsModel MyRewardsData;
  MyRewardsLoadedState(this.MyRewardsData);
}

class MyRewardsErrorState extends MyRewardsState {
  final String error;
  MyRewardsErrorState(this.error);
}
