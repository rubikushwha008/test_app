// To parse this JSON data, do
//
//     final rideConfirmModel = rideConfirmModelFromJson(jsonString);

import 'dart:convert';

import '../../../ride_module/ride_confirm/model/ride_confirm_model.dart';

PickUPRideConfirmDataModel rideConfirmModelFromJson(String str) =>
    PickUPRideConfirmDataModel.fromJson(json.decode(str));

String rideConfirmModelToJson(PickUPRideConfirmDataModel data) =>
    json.encode(data.toJson());

class PickUPRideConfirmDataModel {
  String id;
  String bookingId;
  String pin;
  String userId;
  String driverId;
  String vehicleDetails;
  String deliveryPersonName;
  String fromLocation;
  String sourceLatitude;
  String sourceLongitude;
  List<PickUpDestinationLocation> pickUpDestinationLocation;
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
  String contactNumber;
  String contactName;
  String goodsType;
  String sosNumber;
  String deliveryLatitude;
  String deliveryLongitude;
  String couponCode;
  String couponCodeDiscount;
  String rideAmount;
  String otherTax;
  String isWalletPartPaymentUsed;
  String isWalletChecked;
  String walletPartPayment;
  String paymentMode;
  NewLocationModel newLocationModel;
  String userWalletAmount;
  String trackingLink;
  String reachedTime;
  String mobileNumber;
  String cancellationAmount;
  String dateTime;
  String waiting_charge_note;
  String waitingCharges;
  String sharedRideImage;

  PickUPRideConfirmDataModel(
      {required this.id,
      required this.bookingId,
      required this.userId,
      required this.driverId,
      required this.pin,
      required this.vehicleDetails,
      required this.deliveryPersonName,
      required this.fromLocation,
      required this.sourceLatitude,
      required this.sourceLongitude,
      required this.pickUpDestinationLocation,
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
      required this.contactNumber,
      required this.contactName,
      required this.goodsType,
      required this.sosNumber,
      required this.deliveryLatitude,
      required this.deliveryLongitude,
      required this.couponCode,
      required this.couponCodeDiscount,
      required this.rideAmount,
      required this.otherTax,
      required this.isWalletPartPaymentUsed,
      required this.isWalletChecked,
      required this.walletPartPayment,
      required this.paymentMode,
      required this.newLocationModel,
      required this.userWalletAmount,
      required this.trackingLink,
      required this.reachedTime,
      required this.mobileNumber,
      required this.cancellationAmount,
      required this.dateTime,
      required this.waiting_charge_note,
      required this.waitingCharges,
      required this.sharedRideImage});

  factory PickUPRideConfirmDataModel.fromJson(Map<String, dynamic> json) =>
      PickUPRideConfirmDataModel(
        id: json["id"] ?? '',
        bookingId: json["boking_id"] ?? '',
        mobileNumber: json["mobile_number"] ?? '',
        userId: json["user_id"] ?? '',
        driverId: json["driver_id"] ?? '',
        pin: json["pin"] ?? '',
        vehicleDetails: json["vehicle_details"] ?? '',
        deliveryPersonName: json["delivery_person_name"] ?? '',
        fromLocation: json["from_location"] ?? '',
        sourceLatitude: json['source_latitude'] ?? '',
        sourceLongitude: json['source_longitude'] ?? '',
        pickUpDestinationLocation: List<PickUpDestinationLocation>.from(
            json["destination_locations"]
                .map((x) => PickUpDestinationLocation.fromJson(x))),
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
        contactNumber: json['contact_number'] ?? '',
        contactName: json['contact_name'] ?? '',
        goodsType: json['goods_type'] ?? '',
        sosNumber: json['sos_number'] ?? '',
        deliveryLatitude:
            json['delivery_latitude'] != "" ? json['delivery_latitude'] : '0.0',
        deliveryLongitude: json['delivery_longitude'] != ""
            ? json['delivery_longitude']
            : '0.0',
        couponCode: json['coupon_code'] ?? '',
        couponCodeDiscount: json['coupon_code_discount'] ?? "",
        rideAmount: json['ride_amount'] ?? '',
        otherTax: json['other_tax'] ?? '',
        isWalletPartPaymentUsed: json['is_wallet_part_payment_used'] ?? 'no',
        isWalletChecked: json['is_wallet_checked'] ?? 'no',
        walletPartPayment: json['wallet_part_payment'] ?? '0',
        paymentMode: json['payment_mode'] ?? '',
        newLocationModel:
            NewLocationModel.fromJson(json["new_location_ride_fare_obj"]),
        userWalletAmount: json['current_wallet'] ?? '',
        trackingLink: json['tracking_link'] ?? '',
        reachedTime: json['reached_time'] ?? "",
        cancellationAmount: json['cancellation_amount'] ?? "",
        dateTime: json['datetime'] ?? "",
        sharedRideImage: json['share_ride_image'] ?? '',
        waiting_charge_note: json["waiting_charge_note"] ?? '',
        waitingCharges: json['waiting_charges'] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "boking_id": bookingId,
        "mobile_number": mobileNumber,
        "user_id": userId,
        "driver_id": driverId,
        "pin": pin,
        "vehicle_details": vehicleDetails,
        "delivery_person_name": deliveryPersonName,
        "from_location": fromLocation,
        "destination_locations": List<dynamic>.from(
            pickUpDestinationLocation.map((x) => x.toJson())),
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
        "contact_number": contactNumber,
        "contact_name": contactName,
        "goods_type": goodsType,
        'sos_number': sosNumber,
        "delivery_latitude": deliveryLatitude,
        "delivery_longitude": deliveryLongitude,
        "coupon_code": couponCode,
        "coupon_code_discount": couponCodeDiscount,
        "ride_amount": rideAmount,
        "other_tax": otherTax,
        "is_wallet_part_payment_used": isWalletPartPaymentUsed,
        "is_wallet_checked": isWalletChecked,
        "wallet_part_payment": walletPartPayment,
        "payment_mode": paymentMode,
        "new_location_ride_fare_obj": newLocationModel.toJson(),
        "current_wallet": userWalletAmount,
        "tracking_link": trackingLink,
        'reached_time': reachedTime,
        'cancellation_amount': cancellationAmount,
        'datetime': dateTime,
        'share_ride_image': sharedRideImage,
        'waiting_charges': waitingCharges,
        'waiting_charge_note': waiting_charge_note,
      };
}

class PickUpDestinationLocation {
  String lat;
  String lng;
  String address;
  String personname;
  String personNumber;
  String status;

  PickUpDestinationLocation(
      {required this.lat,
      required this.lng,
      required this.address,
      required this.personname,
      required this.personNumber,
      required this.status});

  factory PickUpDestinationLocation.fromJson(Map<String, dynamic> json) =>
      PickUpDestinationLocation(
          lat: json["lat"] ?? "",
          lng: json["lng"] ?? "",
          address: json["address"] ?? "",
          personname: json["person_name"] ?? "",
          personNumber: json["person_number"] ?? "",
          status: json['status'] ?? '0');

  Map<String, dynamic> toJson() => {
        "lat": lat,
        "lng": lng,
        "address": address,
        "person_name": personname,
        "person_number": personNumber,
        "status": status
      };
}

// {
//     "err_code": "valid",
//     "message": "Ride details",
//     "data": {

//         "mobile_number": "",
//         "source_latitude": "17.7285102",
//         "source_longitude": "83.3055375",

//         "contact_number": "9306880945",
//         "contact_name": "Rubi",
//         "goods_type": "Timber / Plywood",
//         "sos_number": "9876543210",
//         "delivery_latitude": "",
//         "delivery_longitude": "",
//         "ride_amount": "51.6",
//         "coupon_code": "",
//         "coupon_code_id": "0",
//         "coupon_code_discount": "0",
//         "other_tax": "15",
//         "is_wallet_part_payment_used": "no",
//         "is_wallet_checked": "yes",
//         "wallet_part_payment": "66",
//         "new_location_ride_fare_obj": {
//             "new_fare_charge": "0",
//             "new_other_tax": "0",
//             "new_grand_total": "0",
//             "new_source_latitude": "",
//             "new_source_longitude": "",
//             "new_source_address": "",
//             "new_destination_lat": "",
//             "new_destination_long": "",
//             "new_destination_address": "",
//             "isChanged": false
//         },
//         "payment_mode": "Wallet"
//     }
// }
