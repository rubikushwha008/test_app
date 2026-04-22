import 'package:bloc/bloc.dart';

class AddCookingRequestsTestCubit extends Cubit<bool> {
  AddCookingRequestsTestCubit() : super(false);
  void toggle() {
    emit(!state);
  }
}

class RemoveCookingRequestsTestCubit extends Cubit<bool> {
  RemoveCookingRequestsTestCubit() : super(false);
  void toggle() {
    emit(!state);
  }
}
