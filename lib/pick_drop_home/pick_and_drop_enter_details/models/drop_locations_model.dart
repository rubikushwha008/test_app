class DropLocationsDataModel {
  final String lat;
  final String lng;
  final String address;
  final String personName;
  final String personNumber;


  DropLocationsDataModel({
    required this.lat,
    required this.lng,
    required this.address,
    required this.personName,
    required this.personNumber,

  });

  // Convert LatLngAddressModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'lng': lng,
      'address': address,
      'person_name': personName,
      'person_number': personNumber,

    };
  }
}
