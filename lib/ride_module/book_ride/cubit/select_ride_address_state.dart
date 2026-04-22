part of 'select_ride_address_cubit.dart';

// ignore: must_be_immutable
class SelectRideAddressState extends Equatable {
  SearchAddressDataModel? pickupSelectAddress;
  SearchAddressDataModel? drop1SelectAddress;
  SearchAddressDataModel? drop2SelectAddress;
  SearchAddressDataModel? drop3SelectAddress;
  SearchAddressDataModel? drop4SelectAddress;
  SearchAddressDataModel? dropSelectAddress;
  SearchAddressDataModel? drop5SelectAddress;
  TextEditingController dropController;
  TextEditingController pickController;
  List<Map<String, dynamic>>? textFieldData;
  final String fromHome;
  bool? isBook;

  SelectRideAddressState(
      {this.pickupSelectAddress,
      this.drop1SelectAddress,
      this.drop2SelectAddress,
      this.drop3SelectAddress,
      this.drop4SelectAddress,
      this.drop5SelectAddress,
      this.dropSelectAddress,
      required this.dropController,
      required this.pickController,
      required this.textFieldData,
      this.isBook,
      this.fromHome = ''});

  @override
  List<Object?> get props => [
        pickupSelectAddress,
        drop1SelectAddress,
        drop2SelectAddress,
        drop3SelectAddress,
        drop4SelectAddress,
        drop5SelectAddress,
        dropSelectAddress,
        dropController,
        pickController,
        textFieldData,
        isBook,
        fromHome
      ];

  SelectRideAddressState copyWith({
    SearchAddressDataModel? pickupSelectAddress,
    SearchAddressDataModel? drop1SelectAddress,
    SearchAddressDataModel? drop2SelectAddress,
    SearchAddressDataModel? drop3SelectAddress,
    SearchAddressDataModel? drop4SelectAddress,
    SearchAddressDataModel? drop5SelectAddress,
    SearchAddressDataModel? dropSelectAddress,
    TextEditingController? dropController,
    TextEditingController? pickController,
    List<Map<String, dynamic>>? textFieldData,
    String? fromHome,
    bool? isBook,
  }) {
    return SelectRideAddressState(
        pickupSelectAddress: pickupSelectAddress ?? this.pickupSelectAddress,
        drop1SelectAddress: drop1SelectAddress ?? this.drop1SelectAddress,
        drop2SelectAddress: drop2SelectAddress ?? this.drop2SelectAddress,
        drop3SelectAddress: drop3SelectAddress ?? this.drop3SelectAddress,
        drop4SelectAddress: drop4SelectAddress ?? this.drop4SelectAddress,
        drop5SelectAddress: drop5SelectAddress ?? this.drop5SelectAddress,
        dropSelectAddress: dropSelectAddress ?? this.dropSelectAddress,
        dropController: dropController ?? this.dropController,
        pickController: pickController ?? this.pickController,
        textFieldData: textFieldData ?? this.textFieldData,
        fromHome: fromHome ?? '',
        isBook: isBook ?? false);
  }
}
