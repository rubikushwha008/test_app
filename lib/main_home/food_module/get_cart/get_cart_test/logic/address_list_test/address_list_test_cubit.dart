// import 'package:bloc/bloc.dart';
// import 'package:equatable/equatable.dart';
// import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/repository/get_cart_test_repository.dart';
// import 'package:willcartfood/main_home/food_module/get_cart/model/address_list_model.dart';

// part 'address_list_test_state.dart';

// class AddressListTestCubit extends Cubit<AddressListTestState> {
//   final GetCartTestRepository getCartTestRepository;
//   AddressListTestCubit(this.getCartTestRepository)
//       : super(AddressListTestState());

//   Future<void> fetchAddressData() async {
//     try {
//       emit(state.copyWith(dataLoading: true));
//       final data = await getCartTestRepository.getAddressTestList();
//       print(data);
//       await Future.delayed(Duration(seconds: 2));
//       emit(state.copyWith(dataLoading: false, addressTestData: data));
//     } catch (e) {
//       emit(state.copyWith());
//     }
//   }
// }
