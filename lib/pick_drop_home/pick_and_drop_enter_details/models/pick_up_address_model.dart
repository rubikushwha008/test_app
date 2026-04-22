class PickUpAddressDataModel {
  final String pickUpAddress;
  final double pickUpLatitude;
  final double pickUpLongitude;
  final String pickUpCustomerName;
  final String pickUpCustomerNumber;


 

  PickUpAddressDataModel({
    required this.pickUpAddress,
    required this.pickUpLatitude,
    required this.pickUpLongitude,
    required this.pickUpCustomerName,
    required this.pickUpCustomerNumber,

  });

  factory PickUpAddressDataModel.fromMap(Map<String, dynamic> map) =>
      PickUpAddressDataModel(
        pickUpAddress: map['from_location'],
        pickUpLatitude: map['source_latitude'],
        pickUpLongitude: map['source_longitude'],
        pickUpCustomerName: map['someone_name'],
        pickUpCustomerNumber: map['someone_mobile'],

      );
}
