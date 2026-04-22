part of 'add_delete_address_cubit.dart';

class AddDeleteAddressState extends Equatable {
  final String? errorAddressData;
  final bool dataLoading;
  final bool addAddressLoading;
  final bool deleteAddressLoading;
  final bool deleteAddressSuccess;
  final bool addAddressSuccess;
  final List<AddressBookModel> addreseslist;
  final String selectedType;
  final bool isAddressVisible;
  const AddDeleteAddressState({
    this.errorAddressData,
    this.dataLoading = false,
    this.addAddressLoading = false,
    this.deleteAddressLoading = false,
    this.deleteAddressSuccess = false,
    this.addAddressSuccess = false,
    required this.addreseslist,
    this.selectedType = 'Home',
    this.isAddressVisible = false,
  });
  @override
  List<Object?> get props => [
        errorAddressData,
        dataLoading,
        addAddressLoading,
        deleteAddressLoading,
        deleteAddressSuccess,
        addAddressSuccess,
        addreseslist,
        selectedType,
        isAddressVisible
      ];
  AddDeleteAddressState copyWith(
      {String? errorAddressData,
      bool? dataLoading,
      bool? addAddressLoading,
      bool? deleteAddressLoading,
      bool? deleteAddressSuccess,
      bool? addAddressSuccess,
      List<AddressBookModel>? addreseslist,
      String? selectedType,
      bool? isAddressVisible}) {
    return AddDeleteAddressState(
      errorAddressData: errorAddressData,
      dataLoading: dataLoading ?? false,
      addAddressLoading: addAddressLoading ?? false,
      deleteAddressLoading: deleteAddressLoading ?? false,
      deleteAddressSuccess: deleteAddressSuccess ?? false,
      addAddressSuccess: addAddressSuccess ?? false,
      addreseslist: addreseslist ?? this.addreseslist,
      selectedType: selectedType ?? this.selectedType,
      isAddressVisible: isAddressVisible ?? this.isAddressVisible,
    );
  }
}
