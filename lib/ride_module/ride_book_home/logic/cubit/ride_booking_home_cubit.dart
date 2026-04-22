import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../models/ride_book_home_data_model.dart';
import '../../ride_booking_repository/ride_book_home_repository.dart';

part 'ride_booking_home_state.dart';

class RideBookingHomeCubit extends Cubit<RideBookingHomeState> {
  final RideBookingHomeRepository rideBookingHomeRepository;
  RideBookingHomeCubit(this.rideBookingHomeRepository)
      : super(RideBookingHomeState(
            rideBookHomeResponseModel: RideBookHomeResponseModel(
                data: RideDataModel(banners: [], categories: []))));

  Future<void> fetchHomeDashboardData({bool showLoading = true}) async {
    try {
      if (showLoading || state.rideBookHomeResponseModel == null) {
        emit(state.copyWith(dataLoading: true));
      }

      final rideBookHomeResponseModel =
          await rideBookingHomeRepository.featchRideBookHome();
      emit(state.copyWith(
        rideBookHomeResponseModel: rideBookHomeResponseModel,
      ));
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  Future<void> showLoadingOnHome() async {
    emit(state.copyWith(dataLoading: true));
  }
}
