// ignore_for_file: must_be_immutable

import 'package:flutter/cupertino.dart';
import '../model/offers_banners_view_model.dart';

@immutable
abstract class OffersBannersViewState {}

class OffersBannersViewModelInitial extends OffersBannersViewState {}

class OffersBannersViewModelLoadingStates extends OffersBannersViewState {}

class OffersBannersViewModelLoadedState extends OffersBannersViewState {
  late OfferesBannersViewModel offersbannersViewData;
  OffersBannersViewModelLoadedState(this.offersbannersViewData);
}

class OffersBannersViewModelErrorState extends OffersBannersViewState {
  final String error;
  OffersBannersViewModelErrorState(this.error);
}
