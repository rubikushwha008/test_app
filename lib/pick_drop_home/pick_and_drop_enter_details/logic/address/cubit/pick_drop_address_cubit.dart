import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../widgets/theme_toaste.dart';
import '../../../models/pick_and_drop_address_model.dart';
import '../../../repository/pick_and_drop_address_repository.dart';
part 'pick_drop_address_state.dart';

class PickDropAddressCubit extends Cubit<PickDropAddressState> {
  final PickAndAddressBookRepository pickAndAddressBookRepository;
  PickDropAddressCubit(this.pickAndAddressBookRepository) : super(PickDropAddressState(pickAndDropAddressListModel: PickAndDropAddressListModel(pickUpAddressModel: [])));

Future<void> fetchPickAddressListList({bool showLoading = false}) async {
    try {
      if (showLoading) {
        emit(state.copyWith(dataLoading: true));
      }
      final pickAndDropAddressListModel =
          await pickAndAddressBookRepository.featchPickDropAddressBookData();
      print('Pick Data Cubit');

      emit(state.copyWith(pickAndDropAddressListModel: pickAndDropAddressListModel));
    } catch (e) {
      print('CATCH ERROR');
      print(e);
      emit(state.copyWith(errorpickAddressData: e.toString()));
    }
  }


  void addPickDropNewAddress(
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
      await pickAndAddressBookRepository.addPickAddressData(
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
      await fetchPickAddressListList();
      emit(state.copyWith(addAddressSucess: true));
    } catch (e) {
      emit(state.copyWith());
      ThemeToast.errorToast(e.toString());
    }
  }


  void setAddressSet(bool isSet) {
    emit(state.copyWith(isAddressVisible: isSet));
  }

  void setSelectedType(String type) {
    emit(state.copyWith(selectedType: type));
  }

  //

   void deleteAddress(
    String addressId,
   
  ) async {
    try {
      emit(state.copyWith(deleteLoading: true));
      await pickAndAddressBookRepository.deletePickAddress( addressId );
      await fetchPickAddressListList();

    } catch (e) {
      emit(state.copyWith());
      ThemeToast.errorToast(e.toString());
    }
  }





  
}
