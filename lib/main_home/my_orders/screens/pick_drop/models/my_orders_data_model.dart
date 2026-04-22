class PickAndDropMyResponseModel {
  List<RideOrderData> rideOrderData;

  PickAndDropMyResponseModel({required this.rideOrderData});

  factory PickAndDropMyResponseModel.fromJson(Map<String, dynamic> json) {
    return PickAndDropMyResponseModel(
      rideOrderData: List<RideOrderData>.from(
          json['data'].map((x) => RideOrderData.fromJson(x))),
    );
  }
}

class RideOrderData {
  String id;
  String deliveryPersonsId;
  String bookingId;
  String fromLocation;
  List<LatLngAddressModel> destinationLatLngAr;
  String vehicleType;
  String cabVehicleNameId;
  String grandTotal;
  String status;
  String createdAt;
  String vehicleDetails;

  RideOrderData({
    required this.id,
    required this.deliveryPersonsId,
    required this.bookingId,
    required this.fromLocation,
    required this.destinationLatLngAr,
    required this.vehicleType,
    required this.cabVehicleNameId,
    required this.grandTotal,
    required this.status,
    required this.createdAt,
    required this.vehicleDetails,
  });

  factory RideOrderData.fromJson(Map<String, dynamic> json) {
    return RideOrderData(
      id: json['id'],
      deliveryPersonsId: json['delivery_persons_id'],
      bookingId: json['boking_id'],
      fromLocation: json['from_location'],
      destinationLatLngAr: List<LatLngAddressModel>.from(
          json['destination_latlng_ar']
              .map((x) => LatLngAddressModel.fromJson(x))),
      vehicleType: json['vehicle_type'],
      cabVehicleNameId: json['cab_vehicle_name_id'],
      grandTotal: json['grand_total'],
      status: json['status'],
      createdAt: json['created_at'],
      vehicleDetails: json['vehicle_details'],
    );
  }
}

class LatLngAddressModel {
  String lat;
  String lng;
  String address;

  LatLngAddressModel({
    required this.lat,
    required this.lng,
    required this.address,
  });

  factory LatLngAddressModel.fromJson(Map<String, dynamic> json) {
    return LatLngAddressModel(
      lat: json['lat'],
      lng: json['lng'],
      address: json['address'],
    );
  }
}
