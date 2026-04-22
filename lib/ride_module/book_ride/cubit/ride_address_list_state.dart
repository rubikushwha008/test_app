part of 'ride_address_list_cubit.dart';

class RideAddressListState extends Equatable {
  final String? errorAddressData;
  final bool dataLoading;
  final List<RideAddressListModel> rideAddreseslist;
  final SavedRidesData? savedRides;
  final bool? savedRidesLoading;
  final bool? isAddressVisible;
  final bool? addAddressLoading;
  final bool? addAddressSucess;
  final bool deleteLoading;
  final bool deleteAddressSuccess;

  const RideAddressListState(
      {this.errorAddressData,
      this.savedRides,
      this.dataLoading = false,
      this.savedRidesLoading = false,
      required this.rideAddreseslist,
      this.isAddressVisible = false,
      this.addAddressLoading = false,
      this.addAddressSucess = false,
      this.deleteAddressSuccess = false,
      this.deleteLoading = false});

  @override
  List<Object?> get props => [
        errorAddressData,
        savedRides,
        savedRidesLoading,
        dataLoading,
        rideAddreseslist,
        isAddressVisible,
        deleteAddressSuccess,
        addAddressLoading,
        addAddressSucess,
        deleteLoading
      ];

  RideAddressListState copyWith(
      {String? errorAddressData,
      bool? dataLoading,
      bool? savedRidesLoading,
      SavedRidesData? savedRides,
      List<RideAddressListModel>? rideAddreseslist,
      bool? isAddressVisible,
      bool? deleteAddressSuccess,
      bool? addAddressLoading,
      bool? addAddressSucess,
      bool? deleteLoading}) {
    return RideAddressListState(
      errorAddressData: errorAddressData ?? this.errorAddressData,
      savedRides: savedRides ?? this.savedRides,
      dataLoading: dataLoading ?? false,
      savedRidesLoading: savedRidesLoading ?? false,
      rideAddreseslist: rideAddreseslist ?? this.rideAddreseslist,
      isAddressVisible: isAddressVisible ?? this.isAddressVisible,
      deleteAddressSuccess: deleteAddressSuccess ?? false,
      addAddressLoading: addAddressLoading ?? this.addAddressLoading,
      addAddressSucess: addAddressSucess ?? this.addAddressSucess,
      deleteLoading: deleteLoading ?? false,
    );
  }
}
