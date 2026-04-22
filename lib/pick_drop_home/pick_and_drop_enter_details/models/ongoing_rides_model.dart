class OngoingRideDetailsResponseModel {
  final List<OngoingRideDetailsModel> ongoingRideDetailsModel;

  OngoingRideDetailsResponseModel({required this.ongoingRideDetailsModel});

  factory OngoingRideDetailsResponseModel.emptyList() {
    return OngoingRideDetailsResponseModel(ongoingRideDetailsModel: []);
  }

  factory OngoingRideDetailsResponseModel.fromMap(Map<String, dynamic> map) {
    return OngoingRideDetailsResponseModel(
      ongoingRideDetailsModel: List<OngoingRideDetailsModel>.from(
        (map['data']).map<OngoingRideDetailsModel>(
          (x) => OngoingRideDetailsModel.fromJson(x as Map<String, dynamic>),
        ),
      ),
    );
  }
}

class OngoingRideDetailsModel {
  final String id;
  final String bookingId;
  final String fromLocation;
  final List<DestinationLatLngModel> destinationLatLngAr;
  final String vehicleType;
  final String cabVehicleNameId;
  final String grandTotal;
  final String status;
  final String createdAt;
  final String vehicleDetails;
  final String type;
  final String pin;

  OngoingRideDetailsModel(
      {required this.id,
      required this.bookingId,
      required this.fromLocation,
      required this.destinationLatLngAr,
      required this.vehicleType,
      required this.cabVehicleNameId,
      required this.grandTotal,
      required this.status,
      required this.createdAt,
      required this.vehicleDetails,
      required this.type,
      required this.pin});

  factory OngoingRideDetailsModel.fromJson(Map<String, dynamic> json) {
    return OngoingRideDetailsModel(
        id: json['id'],
        bookingId: json['boking_id'],
        fromLocation: json['from_location'],
        destinationLatLngAr: List<DestinationLatLngModel>.from(
          json['destination_latlng_ar']
              .map((e) => DestinationLatLngModel.fromJson(e)),
        ),
        vehicleType: json['vehicle_type'],
        cabVehicleNameId: json['cab_vehicle_name_id'],
        grandTotal: json['grand_total'],
        status: json['status'],
        createdAt: json['created_at'],
        vehicleDetails: json['vehicle_details'],
        type: json['type'] ?? "",
        pin: json['pin'] ?? "");
  }
}

class DestinationLatLngModel {
  final String lat;
  final String lng;
  final String address;
  final String personName;
  final String personNumber;

  DestinationLatLngModel({
    required this.lat,
    required this.lng,
    required this.address,
    required this.personName,
    required this.personNumber,
  });

  factory DestinationLatLngModel.fromJson(Map<String, dynamic> json) {
    return DestinationLatLngModel(
      lat: json['lat'],
      lng: json['lng'],
      address: json['address'],
      personName: json['person_name'] ?? '',
      personNumber: json['person_number'] ?? '',
    );
  }
}
