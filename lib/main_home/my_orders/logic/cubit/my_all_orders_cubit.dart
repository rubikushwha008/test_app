import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:willcartfood/main_home/my_orders/models/all_order_model.dart';
import 'package:willcartfood/main_home/my_orders/repository/order_repository.dart';

part 'my_all_orders_state.dart';

class MyAllOrdersCubit extends Cubit<MyAllOrdersState> {
  final OrdersDataRespository ordersDataRespository;
  MyAllOrdersCubit(this.ordersDataRespository) : super(MyAllOrdersState());

  Future<void> fetchAllOrder({
    bool loadMoreData = false,
    required String type,
  }) async {
    try {
      // Loading indicator when data is being fetched
      emit(state.copyWith(dataLoading: !loadMoreData));
      if (loadMoreData && state.allOrdersResponseModel != null) {
        // Run the fetch connection API if it's not the last page.
        if (!state.allOrdersResponseModel!.paginationModelOrders.isLastPage) {
          // Increase the current page counter
          state.allOrdersResponseModel!.paginationModelOrders.currentPage += 1;
          final moreData = await ordersDataRespository.featchAddressBookData(
            page:
                state.allOrdersResponseModel!.paginationModelOrders.currentPage,
            type,
          );
          // Update the state with the new data.
          emit(
            state.copyWith(
              // Check if the items are already in the list to avoid duplicates.
              allOrdersResponseModel: state.allOrdersResponseModel!
                  .paginationCopyWith(newData: moreData),
            ),
          );
          return;
        }
      } else {
        final allOrderList =
            await ordersDataRespository.featchAddressBookData(type);
        // Update the state with the new data.
        emit(state.copyWith(allOrdersResponseModel: allOrderList));
      }

      return;
    } catch (e) {
      // Error handling
      if (isClosed) {
        return;
      }
      if (state.allOrdersListNotAvailable) {
        emit(state.copyWith(
            error: e.toString(),
            dataLoading: false,
            allOrdersResponseModel: AllOrdersResponseModel.emptyModel()));
        return;
      } else {
        print('Error: $e');
        emit(state.copyWith(
            dataLoading: false,
            allOrdersResponseModel: AllOrdersResponseModel.emptyModel()));
        return;
      }
    }
  }
}
