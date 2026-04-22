import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

// part 'radio_button_state.dart';

class GetOptionPriceCubit extends Cubit<int> {
  GetOptionPriceCubit() : super(0);

  setOptionPrice(int OptionPrice) {
    print('Option Price: ${OptionPrice}');
    emit(OptionPrice);
  }
}
