import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../pick_and_drop_enter_details/models/ongoing_rides_model.dart';
import '../../pick_drop_repository/pick_drop_home_repository.dart';

part 'ongoing_rides_state.dart';

class OngoingRidesCubit extends Cubit<OngoingRidesState> {
  final PickAndDropHomeRepository pickAndDropHomeRepository;
  OngoingRidesCubit(this.pickAndDropHomeRepository) : super(const OngoingRidesState(ongoingRideDetailsModel:[]));

     Future<void> fetchHomeOngoingRides({bool showLoading = true,required String type}) async {
    try {
      if (showLoading) {
        emit(state.copyWith(onGoingdataLoading: true));
      }
      final ongoingRideDetailsModel =
          await pickAndDropHomeRepository.featchPickDropOngoingOrders(type);
      emit(state.copyWith(
        ongoingRideDetailsModel: ongoingRideDetailsModel,
      ));
    } catch (e) {
      emit(state.copyWith(onGoingError: e.toString()));
    }
  }

  
}
