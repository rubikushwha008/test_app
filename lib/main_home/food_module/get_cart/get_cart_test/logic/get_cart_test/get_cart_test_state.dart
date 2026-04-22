part of 'get_cart_test_cubit.dart';

abstract class GetCartTestState {}

class GetCartTestLoadingStates extends GetCartTestState {
  dynamic getCartloadingdata;
  GetCartTestLoadingStates(this.getCartloadingdata);
}

class UpdateCartItemLoading extends GetCartTestState {
  final int? mainIndex;
  final bool dataLoading;
  GetCartTestModel getCartTestData;
  UpdateCartItemLoading(this.mainIndex, this.getCartTestData, this.dataLoading);
}

class GetCartTestInvalidLogin extends GetCartTestState {
  final String message;
  GetCartTestInvalidLogin(this.message);
}

class GetCartTestInvalidAfterDeliveryOption extends GetCartTestState {
  final String message;
  GetCartTestInvalidAfterDeliveryOption(this.message);
}

class GetCartTestLoadedState extends GetCartTestState {
  GetCartTestModel getCartTestData;
  bool addressChanged;
  GetCartTestLoadedState(this.getCartTestData, this.addressChanged);
}

class GetCartTestErrorState extends GetCartTestState {
  final String error;
  GetCartTestErrorState(this.error);
}
