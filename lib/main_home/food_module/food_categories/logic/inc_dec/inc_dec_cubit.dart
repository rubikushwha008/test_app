import 'package:bloc/bloc.dart';

class IncDecCubit extends Cubit<int> {
  IncDecCubit() : super(1);

  increment() {
    emit(state + 1);
  }

  decrement() {
    if (state > 1) {
      emit(state - 1);
    }
  }
  defaultSet(){
    emit((state*0)+1);
  }

}
