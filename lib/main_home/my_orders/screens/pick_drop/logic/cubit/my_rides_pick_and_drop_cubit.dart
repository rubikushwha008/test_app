import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../models/load_more_rides_list_model.dart';
import '../../models/my_orders_data_model.dart';
import '../../models/ride_details_model.dart';
import '../../repository/my_orders_pick_and_drop_repository.dart';

part 'my_rides_pick_and_drop_state.dart';

class MyRidesPickAndDropCubit extends Cubit<MyRidesPickAndDropState> {
  final PickAndDropMyOrdersRepository pickAndDropMyOrdersRepository;

  MyRidesPickAndDropCubit(this.pickAndDropMyOrdersRepository)
      : super(const MyRidesPickAndDropState());

  Future<void> fetchpickDropOrdersData({
    bool loadMoreData = false,
    String? type,
  }) async {
    try {
      print("adaada");

      emit(state.copyWith(
          dataLoading:
              !loadMoreData || state.loadMoreRidesResponseModel == null));
      if (loadMoreData && state.loadMoreRidesResponseModel != null) {
        // Run the fetch connection API if it's not the last page.
        if (!state.loadMoreRidesResponseModel!.paginationTestModel.isLastPage) {
          // Increase the current page counter
          state.loadMoreRidesResponseModel!.paginationTestModel.currentPage +=
              1;
          final moreData =
              await pickAndDropMyOrdersRepository.featchPickDropOrders(
            page: state
                .loadMoreRidesResponseModel!.paginationTestModel.currentPage,
            type: type,
          );
          // Update the state with the new data.
          emit(
            state.copyWith(
              // Check if the items are already in the list to avoid duplicates.
              loadMoreRidesResponseModel: state.loadMoreRidesResponseModel!
                  .paginationCopyWith(newData: moreData),
            ),
          );
          return;
        }
      } else {
        // Refreshing or loading initial data
        final restoList = await pickAndDropMyOrdersRepository
            .featchPickDropOrders(type: type);
        // Update the state with the new data.
        emit(state.copyWith(loadMoreRidesResponseModel: restoList));
      }

      return;
    } catch (e) {
      // Error handling
      if (isClosed) {
        return;
      }
      if (state.loadMoreRidesListNotAvailable) {
        emit(state.copyWith(error: e.toString(), dataLoading: false));
        return;
      } else {
        print('Error: $e');
        emit(state.copyWith(dataLoading: false));
        return;
      }
    }
  }

  Future<void> fetchpickDropRideDetailsData({
    required rideId,
    required type,
    required status,
    bool enableLoading = false,
  }) async {
    try {
      if (enableLoading) {
        emit(state.copyWith(detailsLoading: true));
      }
      final rideDetailsResponseModel =
          await pickAndDropMyOrdersRepository.featchPickDropRideDetails(
              rideId: rideId, type: type, status: status);
      print("rideDetailsResponseModel");
      print(rideDetailsResponseModel);
      emit(state.copyWith(
          rideDetailsResponseModel: rideDetailsResponseModel,
          detailsLoading: false));
    } catch (e) {
      print("rideDetailsResponseModel12");

      if (isClosed) {
        return;
      }
      emit(state.copyWith(errorDetails: e.toString()));
    }
  }
}
