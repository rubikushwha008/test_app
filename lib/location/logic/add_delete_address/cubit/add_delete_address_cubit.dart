import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/location/models/address_book_model.dart';
import 'package:willcartfood/location/repository/address_book_repository.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

part 'add_delete_address_state.dart';

class AddDeleteAddressCubit extends Cubit<AddDeleteAddressState> {
  final AddressBookRepository addressBookRepository;
  AddDeleteAddressCubit(this.addressBookRepository)
      : super(const AddDeleteAddressState(addreseslist: []));

  Future<void> fetchAddressListList(
      {bool showLoading = false, String? restaurantId}) async {
    try {
      if (showLoading) {
        emit(state.copyWith(dataLoading: true));
      }
      final featchAddressBook = await addressBookRepository
          .featchAddressBookData(restaurantId: restaurantId);
      print('HelloAddress Data Cubit ${featchAddressBook.isNotEmpty}');
      emit(state.copyWith(addreseslist: featchAddressBook));
    } catch (e) {
      print('CATCH ERROR');
      print(e);
      emit(state.copyWith(errorAddressData: e.toString()));
    }
  }

  void deleteAddress(String addressId) async {
    try {
      emit(state.copyWith(deleteAddressLoading: true));
      await addressBookRepository.deleteAddress(addressId);
      await fetchAddressListList();
      emit(state.copyWith(deleteAddressSuccess: true));
    } catch (e) {
      ThemeToast.errorToast(e.toString());
    }
  }

  void setAddressSet(bool isSet) {
    emit(state.copyWith(isAddressVisible: isSet));
  }

  void setSelectedType(String type) {
    emit(state.copyWith(selectedType: type));
  }

  void addNewAddress(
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
      emit(state.copyWith(addAddressLoading: true));
      await addressBookRepository.addAddressData(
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
      await fetchAddressListList();
      emit(state.copyWith(addAddressSuccess: true));
    } catch (e) {
      emit(state.copyWith());
      ThemeToast.errorToast(e.toString());
    }
  }
}
