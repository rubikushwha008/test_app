import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

// part 'radio_button_state.dart';

class RadioButtonCubit extends Cubit<String> {
  RadioButtonCubit() : super('0');

  setOption(String optionId) {
    print('OptionId: ${optionId}');
    emit(optionId);
  }
}
