import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/pick_drop_home_data_model.dart';
import '../../pick_and_drop_enter_details/models/ongoing_rides_model.dart';
import '../../pick_drop_repository/pick_drop_home_repository.dart';

part 'pick_drop_home_state.dart';

class PickDropHomeCubit extends Cubit<PickDropHomeState> {

final  PickAndDropHomeRepository pickAndDropHomeRepository;
  PickDropHomeCubit(this.pickAndDropHomeRepository) : super( PickDropHomeState(
            pickAndDropHomeResponseModel: PickAndDropHomeResponseModel(
                data: PickDropDataModel(banners: [], categories: []))));

  Future<void> fetchHomeDashboardData({bool showLoading = true}) async {
    try {
      if (showLoading) {
        emit(state.copyWith(dataLoading: true));
      }

      final pickAndDropHomeResponseModel = await pickAndDropHomeRepository.featchPickDropHome();
      emit(state.copyWith(
        pickAndDropHomeResponseModel: pickAndDropHomeResponseModel,
      ));
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  Future<void> showLoadingOnHome() async {
    emit(state.copyWith(dataLoading: true));
  }

 

 


}
