import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:willcartfood/main_home/food_module/get_cart/model/time_slot_model.dart';
import 'package:willcartfood/main_home/food_module/get_cart/repository/time_slot_repository.dart';

part 'testtimeslot_state.dart';

class TesttimeslotCubit extends Cubit<TesttimeslotState> {
  final TimeSlotRepository timeSlotRepository;
  TesttimeslotCubit(this.timeSlotRepository) : super(TesttimeslotState());

  void emptyTimeSlot() {
    print("Empty");
    try {
      emit(state.copyWith(timeSlotModelModel: TimeSlotModel.emptyModel()));
    } catch (e) {
      emit(state.copyWith());
    }
  }

  void fetchTimeSlotsData(String date, String vendorId) async {
    try {
      emit(state.copyWith(dataLoading: true));
      print("I Am here");
      final timeSlotData =
          await timeSlotRepository.fetchTimeSlots(date, vendorId);
      emit(state.copyWith(timeSlotModelModel: timeSlotData));
    } catch (e) {
      emit(state.copyWith());
    }
  }

  void selectTimeSlot(int selectedIndex) {
    final currentState = state.timeSlotModelModel;
    String? selectedSlot;
    if (currentState != null) {
      final updatedData = List<TimeSlot>.from(currentState.data);
      for (int index = 0; index < updatedData.length; index++) {
        updatedData[index] = updatedData[index].copyWith(
          selectValue: index == selectedIndex,
        );
        selectedSlot = updatedData[selectedIndex].value;
      }
      emit(state.copyWith(
          timeSlotModelModel: currentState.copyWith(data: updatedData),
          selectedTime: selectedSlot));
    }
  }
}
