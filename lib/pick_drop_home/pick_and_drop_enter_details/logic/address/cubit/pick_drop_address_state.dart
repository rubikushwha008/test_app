part of 'pick_drop_address_cubit.dart';

 class PickDropAddressState extends Equatable {
  final String? errorpickAddressData;
  final bool dataLoading;
  final bool deleteLoading;
  final String? deleteError;


  final bool addAddressLoading;
  final bool addAddressSucess;
  final String selectedType;
  final bool isAddressVisible;


  final PickAndDropAddressListModel pickAndDropAddressListModel;


  const PickDropAddressState({
    this.errorpickAddressData,
    this.dataLoading = false,
    this.deleteLoading = false,
    this.deleteError,

    this.addAddressLoading = false,
    this.addAddressSucess = false,
    this.selectedType = 'Home',
    this.isAddressVisible = false,


    required this.pickAndDropAddressListModel,
  });

  @override
  List<Object? > get props => [
        errorpickAddressData,
        dataLoading,
        deleteLoading,
        addAddressLoading,
        deleteError,
        addAddressSucess,
        selectedType,
        isAddressVisible,
        pickAndDropAddressListModel,
      ];

      PickDropAddressState copyWith(
      {String? errorpickAddressData,
      bool? dataLoading,
      bool? deleteLoading,
      String? deleteError,
      bool? addAddressLoading,
      bool? addAddressSucess,
      String? selectedType,
      bool? isAddressVisible,
     PickAndDropAddressListModel? pickAndDropAddressListModel,
   }) {
    return PickDropAddressState(
      errorpickAddressData: errorpickAddressData,
      dataLoading: dataLoading ?? false,
      deleteLoading: deleteLoading ?? false,
      deleteError:deleteError,
      addAddressLoading: addAddressLoading ?? false,
      addAddressSucess: addAddressSucess ?? false,

    selectedType: selectedType ?? this.selectedType,
      isAddressVisible: isAddressVisible ?? this.isAddressVisible,
      pickAndDropAddressListModel: pickAndDropAddressListModel ?? this.pickAndDropAddressListModel,
     
    );
  }
}

