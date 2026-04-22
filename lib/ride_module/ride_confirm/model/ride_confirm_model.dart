// To parse this JSON data, do
//
//     final rideConfirmModel = rideConfirmModelFromJson(jsonString);

import 'dart:convert';

RideConfirmModel rideConfirmModelFromJson(String str) =>
    RideConfirmModel.fromJson(json.decode(str));

String rideConfirmModelToJson(RideConfirmModel data) =>
    json.encode(data.toJson());

class RideConfirmModel {
  String id;
  String bokingId;
  String pin;
  String type;
  String vehicleDetails;
  String deliveryPersonName;
  String fromLocation;
  String sourceLatitude;
  String sourceLongitude;
  List<DestinationLocation> destinationLocations;
  String grandTotal;
  String profilePhoto;
  String vehicleImage;
  String isPinValidated;
  String status;
  String tipAmount;
  String averageRating;
  String scheduleType;
  String pickupDate;
  String pickupTime;
  String vehicleName;
  String mobileNumber;
  String sosNumber;
  String deliveryLatitude;
  String deliveryLongitude;
  String couponCode;
  String couponCodeDiscount;
  String fareCharges;
  String otherTax;
  String walletPartPayment;
  String isWalletChecked;
  String isWalletPartPaymentUsed;
  String paymentMode;
  NewLocationModel newLocationModel;
  String userWalletAmount;
  String trackingLink;
  String emergencyNumber;
  String userId;
  String driverId;
  String userProfilePic;
  String userName;
  String waitingCharges;
  String reachedTime;
  String cancellationAmount;
  String nightCharges;

  RideConfirmModel({
    required this.id,
    required this.bokingId,
    required this.pin,
    required this.type,
    required this.vehicleDetails,
    required this.deliveryPersonName,
    required this.fromLocation,
    required this.sourceLatitude,
    required this.sourceLongitude,
    required this.destinationLocations,
    required this.grandTotal,
    required this.profilePhoto,
    required this.vehicleImage,
    required this.isPinValidated,
    required this.status,
    required this.tipAmount,
    required this.averageRating,
    required this.scheduleType,
    required this.pickupDate,
    required this.pickupTime,
    required this.vehicleName,
    required this.mobileNumber,
    required this.sosNumber,
    required this.deliveryLatitude,
    required this.deliveryLongitude,
    required this.couponCode,
    required this.couponCodeDiscount,
    required this.fareCharges,
    required this.otherTax,
    required this.walletPartPayment,
    required this.isWalletChecked,
    required this.isWalletPartPaymentUsed,
    required this.paymentMode,
    required this.newLocationModel,
    required this.userWalletAmount,
    required this.trackingLink,
    required this.emergencyNumber,
    required this.userId,
    required this.driverId,
    required this.userName,
    required this.userProfilePic,
    required this.waitingCharges,
    required this.reachedTime,
    required this.cancellationAmount,
    required this.nightCharges,
  });

  factory RideConfirmModel.fromJson(Map<String, dynamic> json) =>
      RideConfirmModel(
        id: json["id"] ?? '',
        bokingId: json["boking_id"] ?? '',
        pin: json["pin"] ?? '',
        type: json["type"] ?? '',
        vehicleDetails: json["vehicle_details"] ?? '',
        deliveryPersonName: json["delivery_person_name"] ?? '',
        fromLocation: json["from_location"] ?? '',
        sourceLatitude: json['source_latitude'] ?? '0.0',
        sourceLongitude: json['source_longitude'] ?? '0.0',
        destinationLocations: json['destination_locations'] == null
            ? []
            : List<DestinationLocation>.from(json["destination_locations"]
                .map((x) => DestinationLocation.fromJson(x))),
        grandTotal: json["grand_total"].toString(),
        profilePhoto: json["profile_photo"] ?? '',
        vehicleImage: json["vehicle_image"] ?? '',
        isPinValidated: json["isPinValidated"] ?? '',
        status: json["status"] ?? '',
        tipAmount: json["tip_amount"] ?? '',
        averageRating: json['average_rating'] ?? '',
        scheduleType: json['schedule_type'] ?? "",
        pickupDate: json['pickup_date'] ?? "",
        pickupTime: json['pickup_time'] ?? '',
        vehicleName: json['vehicle_name'] ?? '',
        mobileNumber: json['mobile_number'] ?? '',
        sosNumber: json['sos_number'] ?? '',
        deliveryLatitude:
            json['delivery_latitude'] != "" ? json['delivery_latitude'] : '0.0',
        deliveryLongitude: json['delivery_longitude'] != ""
            ? json['delivery_longitude']
            : '0.0',
        couponCode: json['coupon_code'] ?? '',
        couponCodeDiscount: json['coupon_code_discount'] ?? "",
        fareCharges: json['fare_charges'] ?? '',
        otherTax: json['other_tax'] ?? '',
        isWalletPartPaymentUsed: json['is_wallet_part_payment_used'] ?? '',
        isWalletChecked: json['is_wallet_checked'] ?? "",
        walletPartPayment: json['wallet_part_payment'] ?? "",
        paymentMode: json['payment_mode'] ?? '',
        newLocationModel:
            NewLocationModel.fromJson(json["new_location_ride_fare_obj"]),
        userWalletAmount: json['current_wallet'] ?? '',
        trackingLink: json['tracking_link'] ?? '',
        emergencyNumber: json['emergency_number'] ?? '',
        userId: json['user_id'] ?? '',
        driverId: json['driver_id'] ?? '',
        userName: json['user_name'] ?? '',
        userProfilePic: json['user_profile_pic'],
        waitingCharges: json['waiting_charges'] ?? '',
        reachedTime: json['reached_time'] ?? "",
        cancellationAmount: json['cancellation_amount'] ?? '',
        nightCharges: json['night_charges'] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "pin": pin,
        "boking_id": bokingId,
        "type": type,
        "vehicle_details": vehicleDetails,
        "delivery_person_name": deliveryPersonName,
        "from_location": fromLocation,
        "destination_locations":
            List<dynamic>.from(destinationLocations.map((x) => x.toJson())),
        "grand_total": grandTotal,
        "profile_photo": profilePhoto,
        "vehicle_image": vehicleImage,
        "isPinValidated": isPinValidated,
        "status": status,
        "tip_amount": tipAmount,
        "average_rating": averageRating,
        "schedule_type": scheduleType,
        "pickup_date": pickupDate,
        "pickup_time": pickupTime,
        "vehicle_name": vehicleName,
        'mobile_number': mobileNumber,
        'sos_number': sosNumber,
        "delivery_latitude": deliveryLatitude,
        "delivery_longitude": deliveryLongitude,
        "coupon_code": couponCode,
        "coupon_code_discount": couponCodeDiscount,
        "fare_charges": fareCharges,
        "other_tax": otherTax,
        "is_wallet_part_payment_used": isWalletPartPaymentUsed,
        "is_wallet_checked": isWalletChecked,
        "wallet_part_payment": walletPartPayment,
        "payment_mode": paymentMode,
        "new_location_ride_fare_obj": newLocationModel.toJson(),
        "current_wallet": userWalletAmount,
        "tracking_link": trackingLink,
        'emergency_number': emergencyNumber,
        'user_id': userId,
        'driver_id': driverId,
        'user_name': userName,
        'user_profile_pic': userProfilePic,
        'waiting_charges': waitingCharges,
        'reached_time': reachedTime,
        'cancellation_amount': cancellationAmount,
        'night_charges': nightCharges,
      };
}

class DestinationLocation {
  String lat;
  String lng;
  String address;
  String status;

  DestinationLocation(
      {required this.lat,
      required this.lng,
      required this.address,
      required this.status});

  factory DestinationLocation.fromJson(Map<String, dynamic> json) =>
      DestinationLocation(
          lat: json["lat"] ?? '0.0',
          lng: json["lng"] ?? '0.0',
          address: json["address"],
          status: json['status'] ?? '0');

  Map<String, dynamic> toJson() =>
      {"lat": lat, "lng": lng, "address": address, "status": status};
}

class NewLocationModel {
  String newFareCharge;
  String newOtherTax;
  String newGrandTotal;
  dynamic newSourceLatitude;
  dynamic newSourceLongitude;
  dynamic newSourceAddress;
  dynamic newDestinationLat;
  dynamic newDestinationLong;
  String newDestinationAddress;
  bool isChanged;

  NewLocationModel({
    required this.newFareCharge,
    required this.newOtherTax,
    required this.newGrandTotal,
    required this.newSourceLatitude,
    required this.newSourceLongitude,
    required this.newSourceAddress,
    required this.newDestinationLat,
    required this.newDestinationLong,
    required this.newDestinationAddress,
    required this.isChanged,
  });

  factory NewLocationModel.fromJson(Map<String, dynamic> json) =>
      NewLocationModel(
        newFareCharge: json["new_fare_charge"],
        newOtherTax: json["new_other_tax"],
        newGrandTotal: json["new_grand_total"],
        newSourceLatitude: json["new_source_latitude"] ?? '0.0',
        newSourceLongitude: json["new_source_longitude"] ?? '0.0',
        newSourceAddress: json["new_source_address"],
        newDestinationLat: json["new_destination_lat"] ?? '0.0',
        newDestinationLong: json["new_destination_long"] ?? '0.0',
        newDestinationAddress: json['new_destination_address'],
        isChanged: json["isChanged"],
      );

  Map<String, dynamic> toJson() => {
        "new_fare_charge": newFareCharge,
        "new_other_tax": newOtherTax,
        "new_grand_total": newGrandTotal,
        "new_source_latitude": newSourceLatitude,
        "new_source_longitude": newSourceLongitude,
        "new_source_address": newSourceAddress,
        "new_destination_lat": newDestinationLat,
        "new_destination_long": newDestinationLong,
        "new_destination_address": newDestinationAddress,
        "isChanged": isChanged,
      };
}
