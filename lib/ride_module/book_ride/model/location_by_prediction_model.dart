class RideLocationByAddress {
  final List<RideLocationByAddressModel> predictedLocationList;

  RideLocationByAddress({
    this.predictedLocationList = const [],
  });

  factory RideLocationByAddress.fromMap(Map<String, dynamic> map) {
    return RideLocationByAddress(
      predictedLocationList: List<RideLocationByAddressModel>.from(
        (map['predictions'] as List<dynamic>? ?? []).map(
          (x) => RideLocationByAddressModel.fromMap(x),
        ),
      ),
    );
  }

  factory RideLocationByAddress.fromJson(dynamic source) =>
      RideLocationByAddress.fromMap(source);
}

class RideLocationByAddressModel {
  final String title;
  final String description;
  final String placeId;
  final String reference;
  late SearchAddressDataModel addressData;

  RideLocationByAddressModel({
    required this.title,
    required this.description,
    required this.placeId,
    required this.reference,
    required this.addressData,
  });

  factory RideLocationByAddressModel.fromMap(Map<String, dynamic> map) {
    return RideLocationByAddressModel(
      title: map['structured_formatting']['main_text'] ?? '',
      description: map['description'] ?? '',
      placeId: map['place_id'] ?? '',
      reference: map['reference'] ?? '',
      addressData: SearchAddressDataModel.fromMap(map['address_data'] ?? {}),
    );
  }
}

class SearchAddressDataModel {
  final String address;
  final double lat;
  final double lng;

  SearchAddressDataModel({
    required this.address,
    required this.lat,
    required this.lng,
  });

  factory SearchAddressDataModel.fromMap(Map<String, dynamic> map) {
    return SearchAddressDataModel(
      address: map['address'] ?? "",
      lat: double.parse(map['lat'] ?? '0.0'),
      lng: double.parse(map['lng'] ?? '0.0'),
    );
  }
}
