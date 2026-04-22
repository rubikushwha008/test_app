class ChangedAddressDataModel {
  final String address;
  final double lat;
  final double lng;
  final String name;
  final String number;
  ChangedAddressDataModel({
    required this.address,
    required this.lat,
    required this.lng,
    required this.name,
    required this.number,
  });

  factory ChangedAddressDataModel.fromMap(Map<String, dynamic> map) {
    return ChangedAddressDataModel(
      address: map['address'] ?? "",
      lat: double.parse(map['lat'] ?? '0.0'),
      lng: double.parse(map['lng'] ?? '0.0'),
      name: map['person_name'] ?? '',
      number: map['person_number'] ?? '',
    );
  }
}


