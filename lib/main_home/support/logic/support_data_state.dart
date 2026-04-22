// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:willcartfood/main_home/Support/model/support_model.dart';

@immutable
abstract class SupportApiState {}

class SupportApiLoadingState extends SupportApiState {}

class SupportApiLoadedState extends SupportApiState {
  late SupportDataModel Supportdata;
  SupportApiLoadedState(this.Supportdata);
}

class SupportApiErrorState extends SupportApiState {
  final String error;
  SupportApiErrorState(this.error);
}
