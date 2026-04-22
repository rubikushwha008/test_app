import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../main_home/my_orders/screens/pick_drop/models/saved_rides_data.dart';
import '../../../widgets/theme_toaste.dart';
import '../model/ride_address_list_model.dart';
import '../repository/ride_address_list_repository.dart';

part 'ride_address_list_state.dart';

class RideAddressListCubit extends Cubit<RideAddressListState> {
  final RideAddressListRepository addressBookRepository;

  RideAddressListCubit(this.addressBookRepository)
      : super(const RideAddressListState(
          rideAddreseslist: [],
        ));

  Future<void> fetchRideAddressList({bool showLoading = false}) async {
    try {
      if (showLoading) {
        emit(state.copyWith(dataLoading: true));
      }

      final featchAddressBook =
          await addressBookRepository.featchAddressBookData();
      print('HelloAddress List Data Cubit');
      emit(state.copyWith(rideAddreseslist: featchAddressBook));
    } catch (e) {
      print('CATCH ERROR');
      print(e);
      emit(state.copyWith(errorAddressData: e.toString()));
    }
  }

  void setAddressSet(bool isSet) {
    emit(state.copyWith(isAddressVisible: isSet));
  }

  void addRideAddress(
    String addressType,
    String address,
    String houseNo,
    String landmark,
    String addressDescription,
    String personMobileNumber,
    String personName,
    String other,
    double latitude,
    double longitude,
    String? id,
  ) async {
    try {
      emit(state.copyWith(addAddressLoading: true, addAddressSucess: false));
      await addressBookRepository.addCabAddressData(
          addressType: addressType,
          address: address,
          houseNo: houseNo,
          landmark: landmark,
          addressDescription: addressDescription,
          personMobileNumber: personMobileNumber,
          personName: personName,
          other: other,
          latitude: latitude,
          longitude: longitude,
          id: id ?? '');
      await fetchRideAddressList();
      emit(state.copyWith(addAddressSucess: true, addAddressLoading: false));
    } catch (e) {
      emit(state.copyWith());
      ThemeToast.errorToast(e.toString());
    }
  }

  void deleteAddress(
    String addressId,
  ) async {
    try {
      emit(state.copyWith(deleteLoading: true));
      await addressBookRepository.deleteCabAddress(addressId);
      await fetchRideAddressList();
      emit(state.copyWith(deleteAddressSuccess: true));
    } catch (e) {
      emit(state.copyWith());
      ThemeToast.errorToast(e.toString());
    }
  }

  Future<void> fetchSavedRides({
    required type,
  }) async {
    try {
      emit(state.copyWith(savedRidesLoading: true));
      print("object123");
      print(state.savedRidesLoading);
      final savedRides = await addressBookRepository.getSavedRides(
        type: type,
      );
      print(state.savedRidesLoading);

      print(savedRides.data);
      emit(state.copyWith(savedRides: savedRides, savedRidesLoading: false));
    } catch (e) {
      emit(state.copyWith(
        savedRidesLoading: false,
      ));

      /* if (isClosed) {
        return;
      }*/
      // emit(state.copyWith(errorDetails: e.toString()));
    }
  }
}
