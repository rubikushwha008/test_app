part of 'testtimeslot_cubit.dart';

class TesttimeslotState extends Equatable {
  final bool dataLoading;
  final String? error;
  final String? selectedTime;
  final TimeSlotModel? timeSlotModelModel;
  const TesttimeslotState(
      {this.dataLoading = false,
      this.error,
      this.selectedTime,
      this.timeSlotModelModel = null});

  @override
  List<Object?> get props =>
      [dataLoading, error, selectedTime, timeSlotModelModel];

  TesttimeslotState copyWith(
      {bool? dataLoading,
      String? error,
      selectedTime,
      TimeSlotModel? timeSlotModelModel}) {
    return TesttimeslotState(
        dataLoading: dataLoading ?? false,
        error: error,
        selectedTime: selectedTime,
        timeSlotModelModel: timeSlotModelModel ?? this.timeSlotModelModel);
  }
}
