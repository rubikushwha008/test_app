import 'package:bloc/bloc.dart';

class AddPriceCubit extends Cubit<double> {
  AddPriceCubit() : super(0.0);

  setAddPrice(double price){
    emit(state+price);
  }
  setRemovePrice(double price){
    emit(state-price);
  }
  disposePrice(){
    emit(state*0);
  }
}
