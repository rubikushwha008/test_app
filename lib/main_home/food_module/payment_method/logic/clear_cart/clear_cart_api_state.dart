part of 'clear_cart_api_cubit.dart';

@immutable
abstract class ClearCart {}

class ClearCartInitial extends ClearCart {}

class ClearCartDataFound extends ClearCart {

}
class  ClearCartError extends ClearCart {
  final String error;
  ClearCartError(this.error);

}
class  ClearCartLoading   extends ClearCart {}
