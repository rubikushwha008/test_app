import 'dart:convert';

class PickUpNearByRidersResponseModel {
  final String errCode;
  final String? message;
  final String? serviceStatus;
  final PickUpUserDataModel pickUpUserDataModel;

  PickUpNearByRidersResponseModel(
      {required this.pickUpUserDataModel,
      required this.errCode,
      this.message,
      this.serviceStatus});

  factory PickUpNearByRidersResponseModel.fromJson(Map<String, dynamic> json) {
    return PickUpNearByRidersResponseModel(
      errCode: json['err_code'],
      pickUpUserDataModel: PickUpUserDataModel.fromJson(json['data'] ?? {}),
      message: json['message'] ?? "",
      serviceStatus: json['service_status'] ?? '',
    );
  }
}

class PickUpUserDataModel {
  final UserInfoModel userInfo;
  final List<DeliveryPersonModel> deliveryPersonsResults;
  final List<AvailableVehicleModel> availableVehicles;

  PickUpUserDataModel({
    required this.userInfo,
    required this.deliveryPersonsResults,
    required this.availableVehicles,
  });

  factory PickUpUserDataModel.fromJson(Map<String, dynamic> json) {
    return PickUpUserDataModel(
      userInfo: UserInfoModel.fromJson(json['user_info'] ?? {}),
      deliveryPersonsResults:
          (json['delivery_persons_results'] as List<dynamic>? ?? [])
              .map((e) => DeliveryPersonModel.fromJson(e))
              .toList(),
      availableVehicles: (json['availble_vehicles'] as List<dynamic>? ?? [])
          .map((e) => AvailableVehicleModel.fromJson(e))
          .toList(),
    );
  }
}

class UserInfoModel {
  final String sourceLatitude;
  final String sourceLongitude;
  final String sourceAddress;
  final String destinationLatitude;
  final String destinationLongitude;
  final List<LatLngAddressModel> destinationLatLngAr;
  final String? goodsType;
  final String customerWallet;
  final String customerName;
  final String mobile;

  UserInfoModel(
      {required this.sourceLatitude,
      required this.sourceLongitude,
      required this.sourceAddress,
      required this.destinationLatitude,
      required this.destinationLongitude,
      required this.destinationLatLngAr,
      this.goodsType,
      required this.customerWallet,
      required this.customerName,
      required this.mobile});

  factory UserInfoModel.fromJson(Map<String, dynamic> json) {
    return UserInfoModel(
        // "customer_name": "Aru Nagi",
        //     "mobile": "9676941819",
        sourceLatitude: json['source_latitude'] ?? '',
        sourceLongitude: json['source_longitude'] ?? '',
        sourceAddress: json['source_address'] ?? '',
        destinationLatitude: json['destination_latitude'] ?? '',
        destinationLongitude: json['destination_longitude'] ?? '',
        destinationLatLngAr:
            (json['destination_latlng_ar'] as List<dynamic>? ?? [])
                .map((e) => LatLngAddressModel.fromJson(e))
                .toList(),
        goodsType: json['goods_type'] ?? 'Goods',
        customerWallet: json['current_wallet'] ?? '0.00',
        customerName: json['customer_name'] ?? '',
        mobile: json['mobile'] ?? '');
  }
}

class LatLngAddressModel {
  final String lat;
  final String lng;
  final String address;

  LatLngAddressModel({
    required this.lat,
    required this.lng,
    required this.address,
  });

  factory LatLngAddressModel.fromJson(Map<String, dynamic> json) {
    return LatLngAddressModel(
      lat: json['lat'] ?? '',
      lng: json['lng'] ?? '',
      address: json['address'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lat': lat.toString(),
      'lng': lng.toString(),
      'address': address,
    };
  }
}

class DeliveryPersonModel {
  final String id;
  final String latitude;
  final String longitude;
  final String personName;
  final String cabVehicleNameId;
  final String distance;
  final String vehicleName;

  DeliveryPersonModel({
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.personName,
    required this.cabVehicleNameId,
    required this.distance,
    required this.vehicleName,
  });

  factory DeliveryPersonModel.fromJson(Map<String, dynamic> json) {
    return DeliveryPersonModel(
      id: json['id'] ?? '',
      latitude: json['latitude'] ?? '',
      longitude: json['longitude'] ?? '',
      personName: json['person_name'] ?? '',
      cabVehicleNameId: json['cab_vehicle_name_id'] ?? '',
      distance: json['distance'] ?? '',
      vehicleName: json['vehiclename'] ?? '',
    );
  }
}

class AvailableVehicleModel {
  final String id;
  final String cabVehicleNameId;
  final String distance;
  final String vehicleName;
  final String vehicleImage;
  final String maxNumberOfPersons;
  final FareDetailsModel fareDetails;
  String grandTotal;
  final String estimatedTimeMinutes;

  AvailableVehicleModel({
    required this.id,
    required this.cabVehicleNameId,
    required this.distance,
    required this.vehicleName,
    required this.vehicleImage,
    required this.maxNumberOfPersons,
    required this.fareDetails,
    required this.grandTotal,
    required this.estimatedTimeMinutes,
  });

  factory AvailableVehicleModel.fromJson(Map<String, dynamic> json) {
    return AvailableVehicleModel(
      id: json['id'] ?? '',
      cabVehicleNameId: json['cab_vehicle_name_id'] ?? '',
      distance: json['distance'] ?? '0.0',
      vehicleName: json['vehicle_name'] ?? '',
      vehicleImage: json['vehicle_image'] ?? '',
      maxNumberOfPersons: json['max_number_of_persons'] ?? '',
      fareDetails: FareDetailsModel.fromJson(json['fare_details'] ?? {}),
      grandTotal: json['grand_total'] ?? '',
      estimatedTimeMinutes: json['estimated_time_minutes'] ?? '',
    );
  }
}

class FareDetailsModel {
  final String basicFareAmount;
  final String otherCharges;
  final String grandTotal;
  final String nightCharges;
  final String cancellationAmount;

  FareDetailsModel(
      {required this.basicFareAmount,
      required this.otherCharges,
      required this.grandTotal,
      required this.nightCharges,
      required this.cancellationAmount});

  factory FareDetailsModel.fromJson(Map<String, dynamic> json) {
    return FareDetailsModel(
        basicFareAmount: json['basic_fare_amount'] ?? '',
        otherCharges: json['other_charges'] ?? '',
        grandTotal: json['grand_total'] ?? '',
        nightCharges: json['night_charges'] ?? '',
        cancellationAmount: json['cancellation_amount'] ?? '');
  }
}
