class MoreRidesDataModel {
  final String id;
  final String deliveryPersonsId;
  final String bokingId;
  final String fromLocation;
  final List<LatLngAddressModel> destinationLatLngAr;
  final String goodsType;
  final String scheduleType;
  final String pickupDate;
  final String pickupTime;
  final String forWhom;

  final String vehicleType;
  final String paymentMode;
  final String serviceType;

  final String cabVehicleNameId;
  final String grandTotal;
  final String status;
  final String reasonNote;

  final String createdAt;
  final String completedAt;
  final String vehicleDetails;
  final String pin;

  MoreRidesDataModel({
    required this.id,
    required this.deliveryPersonsId,
    required this.bokingId,
    required this.fromLocation,
    required this.destinationLatLngAr,
    required this.goodsType,
    required this.scheduleType,
    required this.pickupDate,
    required this.pickupTime,
    required this.vehicleType,
    required this.paymentMode,
    required this.serviceType,
    required this.forWhom,
    required this.cabVehicleNameId,
    required this.grandTotal,
    required this.status,
    required this.reasonNote,
    required this.createdAt,
    required this.completedAt,
    required this.vehicleDetails,
    required this.pin,
  });

  factory MoreRidesDataModel.fromJson(Map<String, dynamic> json) {
    return MoreRidesDataModel(
        id: json["id"],
        deliveryPersonsId: json['delivery_persons_id'] ?? "N/A",
        bokingId: json["boking_id"] ?? 'N/A',
        fromLocation: json["from_location"] ?? 'N/A',
        destinationLatLngAr: json['destination_latlng_ar'] == "" ||
                json['destination_latlng_ar'] == null
            ? []
            : List<LatLngAddressModel>.from(json['destination_latlng_ar']
                .map((x) => LatLngAddressModel.fromJson(x))),
        goodsType: json["goods_type"] ?? 'N/A',
        scheduleType: json["schedule_type"] ?? 'N/A',
        pickupDate: json["pickup_date"] ?? 'N/A',
        pickupTime: json["pickup_time"] ?? 'N/A',
        forWhom: json['for_whom'] ?? "",
        vehicleType: json["vehicle_type"] ?? 'N/A',
        paymentMode: json["payment_mode"] ?? 'N/A',
        serviceType: json["service_type"] ?? 'N/A',
        cabVehicleNameId: json["cab_vehicle_name_id"] ?? 'N/A',
        grandTotal: json["grand_total"] ?? 'N/A',
        status: json["status"] ?? 'N/A',
        reasonNote: json["cancel_reason_note"] ?? 'N/A',
        createdAt: json["created_at"] ?? 'N/A',
        vehicleDetails: json["vehicle_details"] ?? 'N/A',
        completedAt: json['completed_at'] ?? '',
        pin: json['pin'] ?? '');
  }
}

class LatLngAddressModel {
  final String lat;
  final String lng;
  final String address;
  final String personName;
  final String personNumber;

  LatLngAddressModel({
    required this.lat,
    required this.lng,
    required this.address,
    required this.personName,
    required this.personNumber,
  });

  factory LatLngAddressModel.fromJson(Map<String, dynamic> json) {
    return LatLngAddressModel(
      lat: json['lat'],
      lng: json['lng'],
      address: json['address'],
      personName: json['person_name'] ?? '',
      personNumber: json['person_number'] ?? '',
    );
  }
}

// {
//         "customer_id": "10",
//         "source_latitude": "17.7284956",
//         "source_longitude": "83.3055511",
//         "destination_latitude": "17.720595967683384",
//         "destination_longitude": "83.29000387340784",

//         "for_whom": "myself",
//         "someone_mobile": "9618599623",
//         "someone_name": "Eswar",
//         "from_location": "Dwarka Nagar, Dwaraka Nagar, Visakhapatnam, Andhra Pradesh 530016, India",
//         "to_location": "",
//         "vehicle_type": "Bike",
//         "vehicle_name": "Trimmit Auto",
//         "cab_vehicle_name_id": "6",
//         "payment_mode": "COD",
//         "tip_amount": "0",
//         "followed_rules": "",
//         "schedule_type": "no",
//         "pickup_date": "0000-00-00",
//         "pickup_time": "00:00:00",
//         "pin": "1392",
//         "distance": "10.0",
//         "duration": "",
//         "pickup_time_duration": "",
//         "status": "Cancelled",
//         "cancel_reason_note": "Wrong Pickup Location",
//         "fare_charges": "128",
//         "other_tax": "5",
//         "grand_total": "133",
//         "isPinValidated": "0",
//         "coupon_code": "",
//         "coupon_code_id": "0",
//         "coupon_code_discount": "0",
//         "goods_type": "Machines",
//         "created_at": "05 Apr 2024 04:09 PM",
//         "updated_at": "",
//         "vehicle_details": "-",
//         "rating_details": "",
//         "service_type": "RIDE"
//     }
