import 'dart:convert';

import 'package:equatable/equatable.dart';

class LocationAddressWithLatLngNew extends Equatable {
  final String address;
  final double latitude;
  final double longitude;

  const LocationAddressWithLatLngNew({
    required this.address,
    required this.latitude,
    required this.longitude,
  });

  @override
  List<Object?> get props => [address, latitude, longitude];

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  String toJson() {
    return jsonEncode(toMap());
  }

  factory LocationAddressWithLatLngNew.fromMap(Map<String, dynamic> map) {
    return LocationAddressWithLatLngNew(
      address: (map['address'] ?? '') as String,
      latitude: double.parse(map['latitude'].toString()),
      longitude: double.parse(map['longitude'].toString()),
    );
  }
}
