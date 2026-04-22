import 'customer_rating_model.dart';

/*
class RideDetailsResponseModel {
  RideDetailsResponseModel({
    required this.errCode,
    required this.rideDetailsDataModel,
  });

  late final String errCode;
  late final Data rideDetailsDataModel;

  RideDetailsResponseModel.fromJson(Map<String, dynamic> json) {
    errCode = json['err_code'];
    rideDetailsDataModel = Data.fromJson(json['data']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['err_code'] = errCode;
    _data['data'] = rideDetailsDataModel.toJson();
    return _data;
  }
}

class Data {
  Data({
    required this.id,
    required this.bookingId,
    required this.customerId,
    required this.sourceLatitude,
    required this.sourceLongitude,
    required this.destinationLatitude,
    required this.destinationLongitude,
    required this.destinationLatlngAr,
    this.newSourceLatitude,
    this.newSourceLongitude,
    this.newSourceAddress,
    this.newDestinationLat,
    this.newDestinationLong,
    required this.newDestinationAddress,
    required this.forWhom,
    required this.someoneMobile,
    required this.someoneName,
    required this.fromLocation,
    required this.toLocation,
    required this.vehicleType,
    required this.vehicleName,
    required this.cabVehicleNameId,
    required this.paymentMode,
    required this.tipAmount,
    required this.followedRules,
    required this.scheduleType,
    required this.pickupDate,
    required this.pickupTime,
    required this.pin,
    required this.distance,
    required this.duration,
    required this.pickupTimeDuration,
    required this.status,
    required this.cancelReasonNote,
    required this.fareCharges,
    required this.otherTax,
    required this.grandTotal,
    required this.newFareCharge,
    required this.newOtherTax,
    required this.newGrandTotal,
    required this.isPinValidated,
    required this.couponCode,
    required this.couponCodeId,
    required this.couponCodeDiscount,
    required this.isWalletPartPaymentUsed,
    required this.isWalletChecked,
    required this.walletPartPayment,
    required this.deliveryBoyId,
    required this.deliveryBoyName,
    required this.deliveryBoyMobile,
    required this.remark,
    required this.createdAt,
    required this.updatedAt,
    this.reachedTime,
    this.pinVerifiedTime,
    this.waitingCharges,
    required this.cityId,
    this.reason,
    required this.cancellationAmount,
    required this.scheduleRideNotificationStatus,
    required this.nightCharges,
    required this.vehicleDetails,
    required this.deliveryPersonName,
    required this.ratingDetails,
    required this.serviceType,
    required this.customerRatingObj,
    required this.isRating,
    required this.remainingBalance,
    required this.completedAt,
    required this.userId,
    required this.driverId,
    required this.userProfilePic,
    required this.userName,
    required this.deliveryBoyImage,
    required this.vehicleImage,
  });

  late final String id;
  late final String bookingId;
  late final String customerId;
  late final String sourceLatitude;
  late final String sourceLongitude;
  late final String destinationLatitude;
  late final String destinationLongitude;
  late final List<DestinationLatlngAr> destinationLatlngAr;
  late final Null newSourceLatitude;
  late final Null newSourceLongitude;
  late final Null newSourceAddress;
  late final Null newDestinationLat;
  late final Null newDestinationLong;
  late final String newDestinationAddress;
  late final String forWhom;
  late final String someoneMobile;
  late final String someoneName;
  late final String fromLocation;
  late final String toLocation;
  late final String vehicleType;
  late final String vehicleName;
  late final String cabVehicleNameId;
  late final String paymentMode;
  late final String tipAmount;
  late final String followedRules;
  late final String scheduleType;
  late final String pickupDate;
  late final String pickupTime;
  late final String pin;
  late final String distance;
  late final String duration;
  late final String pickupTimeDuration;
  late final String status;
  late final String cancelReasonNote;
  late final String fareCharges;
  late final String otherTax;
  late final String grandTotal;
  late final String newFareCharge;
  late final String newOtherTax;
  late final String newGrandTotal;
  late final String isPinValidated;
  late final String couponCode;
  late final String couponCodeId;
  late final String couponCodeDiscount;
  late final String isWalletPartPaymentUsed;
  late final String isWalletChecked;
  late final String walletPartPayment;
  late final String deliveryBoyId;
  late final String deliveryBoyName;
  late final String deliveryBoyMobile;
  late final String remark;
  late final String createdAt;
  late final String updatedAt;
  late final Null reachedTime;
  late final Null pinVerifiedTime;
  late final Null waitingCharges;
  late final String cityId;
  late final Null reason;
  late final String cancellationAmount;
  late final String scheduleRideNotificationStatus;
  late final String nightCharges;
  late final String vehicleDetails;
  late final String deliveryPersonName;
  late final String ratingDetails;
  late final String serviceType;
  late final String customerRatingObj;
  late final bool isRating;
  late final String remainingBalance;
  late final String completedAt;
  late final String userId;
  late final String driverId;
  late final String userProfilePic;
  late final String userName;
  late final String deliveryBoyImage;
  late final String vehicleImage;

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    bookingId = json['boking_id'];
    customerId = json['customer_id'];
    sourceLatitude = json['source_latitude'];
    sourceLongitude = json['source_longitude'];
    destinationLatitude = json['destination_latitude'];
    destinationLongitude = json['destination_longitude'];
    destinationLatlngAr = List.from(json['destination_latlng_ar'])
        .map((e) => DestinationLatlngAr.fromJson(e))
        .toList();
    newSourceLatitude = null;
    newSourceLongitude = null;
    newSourceAddress = null;
    newDestinationLat = null;
    newDestinationLong = null;
    newDestinationAddress = json['new_destination_address'];
    forWhom = json['for_whom'];
    someoneMobile = json['someone_mobile'];
    someoneName = json['someone_name'];
    fromLocation = json['from_location'];
    toLocation = json['to_location'];
    vehicleType = json['vehicle_type'];
    vehicleName = json['vehicle_name'];
    cabVehicleNameId = json['cab_vehicle_name_id'];
    paymentMode = json['payment_mode'];
    tipAmount = json['tip_amount'];
    followedRules = json['followed_rules'];
    scheduleType = json['schedule_type'];
    pickupDate = json['pickup_date'];
    pickupTime = json['pickup_time'];
    pin = json['pin'];
    distance = json['distance'];
    duration = json['duration'];
    pickupTimeDuration = json['pickup_time_duration'];
    status = json['status'];
    cancelReasonNote = json['cancel_reason_note'];
    fareCharges = json['fare_charges'];
    otherTax = json['other_tax'];
    grandTotal = json['grand_total'];
    newFareCharge = json['new_fare_charge'];
    newOtherTax = json['new_other_tax'];
    newGrandTotal = json['new_grand_total'];
    isPinValidated = json['isPinValidated'];
    couponCode = json['coupon_code'];
    couponCodeId = json['coupon_code_id'];
    couponCodeDiscount = json['coupon_code_discount'];
    isWalletPartPaymentUsed = json['is_wallet_part_payment_used'];
    isWalletChecked = json['is_wallet_checked'];
    walletPartPayment = json['wallet_part_payment'];
    deliveryBoyId = json['delivery_boy_id'];
    deliveryBoyName = json['delivery_boy_name'];
    deliveryBoyMobile = json['delivery_boy_mobile'];
    remark = json['remark'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    reachedTime = null;
    pinVerifiedTime = null;
    waitingCharges = null;
    cityId = json['city_id'];
    reason = null;
    cancellationAmount = json['cancellation_amount'];
    scheduleRideNotificationStatus = json['schedule_ride_notification_status'];
    nightCharges = json['night_charges'];
    vehicleDetails = json['vehicle_details'];
    deliveryPersonName = json['delivery_person_name'];
    ratingDetails = json['rating_details'];
    serviceType = json['service_type'];
    customerRatingObj = json['customer_rating_obj'];
    isRating = json['isRating'];
    remainingBalance = json['remaining_balance'];
    completedAt = json['completed_at'];
    userId = json['user_id'];
    driverId = json['driver_id'];
    userProfilePic = json['user_profile_pic'];
    userName = json['user_name'];
    deliveryBoyImage = json['delivery_boy_image'];
    vehicleImage = json['vehicle_image'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['boking_id'] = bookingId;
    _data['customer_id'] = customerId;
    _data['source_latitude'] = sourceLatitude;
    _data['source_longitude'] = sourceLongitude;
    _data['destination_latitude'] = destinationLatitude;
    _data['destination_longitude'] = destinationLongitude;
    _data['destination_latlng_ar'] =
        destinationLatlngAr.map((e) => e.toJson()).toList();
    _data['new_source_latitude'] = newSourceLatitude;
    _data['new_source_longitude'] = newSourceLongitude;
    _data['new_source_address'] = newSourceAddress;
    _data['new_destination_lat'] = newDestinationLat;
    _data['new_destination_long'] = newDestinationLong;
    _data['new_destination_address'] = newDestinationAddress;
    _data['for_whom'] = forWhom;
    _data['someone_mobile'] = someoneMobile;
    _data['someone_name'] = someoneName;
    _data['from_location'] = fromLocation;
    _data['to_location'] = toLocation;
    _data['vehicle_type'] = vehicleType;
    _data['vehicle_name'] = vehicleName;
    _data['cab_vehicle_name_id'] = cabVehicleNameId;
    _data['payment_mode'] = paymentMode;
    _data['tip_amount'] = tipAmount;
    _data['followed_rules'] = followedRules;
    _data['schedule_type'] = scheduleType;
    _data['pickup_date'] = pickupDate;
    _data['pickup_time'] = pickupTime;
    _data['pin'] = pin;
    _data['distance'] = distance;
    _data['duration'] = duration;
    _data['pickup_time_duration'] = pickupTimeDuration;
    _data['status'] = status;
    _data['cancel_reason_note'] = cancelReasonNote;
    _data['fare_charges'] = fareCharges;
    _data['other_tax'] = otherTax;
    _data['grand_total'] = grandTotal;
    _data['new_fare_charge'] = newFareCharge;
    _data['new_other_tax'] = newOtherTax;
    _data['new_grand_total'] = newGrandTotal;
    _data['isPinValidated'] = isPinValidated;
    _data['coupon_code'] = couponCode;
    _data['coupon_code_id'] = couponCodeId;
    _data['coupon_code_discount'] = couponCodeDiscount;
    _data['is_wallet_part_payment_used'] = isWalletPartPaymentUsed;
    _data['is_wallet_checked'] = isWalletChecked;
    _data['wallet_part_payment'] = walletPartPayment;
    _data['delivery_boy_id'] = deliveryBoyId;
    _data['delivery_boy_name'] = deliveryBoyName;
    _data['delivery_boy_mobile'] = deliveryBoyMobile;
    _data['remark'] = remark;
    _data['created_at'] = createdAt;
    _data['updated_at'] = updatedAt;
    _data['reached_time'] = reachedTime;
    _data['pin_verified_time'] = pinVerifiedTime;
    _data['waiting_charges'] = waitingCharges;
    _data['city_id'] = cityId;
    _data['reason'] = reason;
    _data['cancellation_amount'] = cancellationAmount;
    _data['schedule_ride_notification_status'] = scheduleRideNotificationStatus;
    _data['night_charges'] = nightCharges;
    _data['vehicle_details'] = vehicleDetails;
    _data['delivery_person_name'] = deliveryPersonName;
    _data['rating_details'] = ratingDetails;
    _data['service_type'] = serviceType;
    _data['customer_rating_obj'] = customerRatingObj;
    _data['isRating'] = isRating;
    _data['remaining_balance'] = remainingBalance;
    _data['completed_at'] = completedAt;
    _data['user_id'] = userId;
    _data['driver_id'] = driverId;
    _data['user_profile_pic'] = userProfilePic;
    _data['user_name'] = userName;
    _data['delivery_boy_image'] = deliveryBoyImage;
    _data['vehicle_image'] = vehicleImage;
    return _data;
  }
}

class DestinationLatlngAr {
  DestinationLatlngAr({
    required this.lat,
    required this.lng,
    required this.address,
  });

  late final String lat;
  late final String lng;
  late final String address;

  DestinationLatlngAr.fromJson(Map<String, dynamic> json) {
    lat = json['lat'];
    lng = json['lng'];
    address = json['address'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['lat'] = lat;
    _data['lng'] = lng;
    _data['address'] = address;
    return _data;
  }
}*/
class RideDetailsResponseModel {
  RideDetailsDataModel rideDetailsDataModel;
  String errCode;
  String message;

  RideDetailsResponseModel({
    required this.errCode,
    required this.message,
    required this.rideDetailsDataModel,
  });

  factory RideDetailsResponseModel.fromJson(Map<String, dynamic> json) {
    return RideDetailsResponseModel(
      errCode: json['err_code'] ?? "",
      message: json['message'] ?? "",
      rideDetailsDataModel: RideDetailsDataModel.fromJson(json['data'] ?? {}),
    );
  }
}

class RideDetailsDataModel {
  String id;
  String bookingId;
  String deliveryPersonsId;
  String deliveryPersonName;
  String customerId;
  String sourceLatitude;
  String sourceLongitude;
  String destinationLatitude;
  String destinationLongitude;
  List<RidesLatLngAddressModel> destinationLatLngAr;
  String forWhom;
  String someoneMobile;
  String someoneName;
  String fromLocation;
  String toLocation;
  String vehicleType;
  String vehicleName;
  String cabVehicleNameId;
  String paymentMode;
  String tipAmount;
  String followedRules;
  String scheduleType;
  String pickupDate;
  String pickupTime;
  String pin;
  String distance;
  String duration;
  String pickupTimeDuration;
  String status;
  String fareCharges;
  String otherTax;
  String grandTotal;
  String isPinValidated;
  String couponCode;
  String couponCodeId;
  String couponCodeDiscount;
  String cancelReasonNote;
  String goodsType;

  String earningsAmountAddedToDeliveryPersonWallet;
  String createdAt;
  String updatedAt;
  String vehicleDetails;
  String ratingDetails;
  String serviceType;
  String reasonNote;

  CustomerRating? customerRatingObj;
  bool isRating;
  String walletPartPayment;
  String isWalletChecked;
  String isWalletPartPaymentUsed;
  String completedAt;
  String remainingBalance;
  String userId;
  String driverId;
  String waitingCharges;
  String nightCharges;
  String cancellationAmount;
  String deliveryboyImage;
  late final List<BillDetails> billDetails;
  String pickupImage;
  String dropImage;
  String waiting_charges;

  // "pickup_time_duration": "",
//         "cancel_reason_note": "",
//         "goods_type": "General Materials",

  RideDetailsDataModel(
      {required this.id,
      required this.bookingId,
      required this.deliveryPersonsId,
      required this.deliveryPersonName,
      required this.customerId,
      required this.sourceLatitude,
      required this.sourceLongitude,
      required this.destinationLatitude,
      required this.destinationLongitude,
      required this.destinationLatLngAr,
      required this.forWhom,
      required this.someoneMobile,
      required this.someoneName,
      required this.fromLocation,
      required this.toLocation,
      required this.vehicleType,
      required this.vehicleName,
      required this.cabVehicleNameId,
      required this.paymentMode,
      required this.tipAmount,
      required this.followedRules,
      required this.scheduleType,
      required this.pickupDate,
      required this.pickupTime,
      required this.pin,
      required this.distance,
      required this.duration,
      required this.pickupTimeDuration,
      required this.status,
      required this.fareCharges,
      required this.otherTax,
      required this.grandTotal,
      required this.isPinValidated,
      required this.couponCode,
      required this.couponCodeId,
      required this.couponCodeDiscount,
      required this.cancelReasonNote,
      required this.goodsType,
      required this.earningsAmountAddedToDeliveryPersonWallet,
      required this.createdAt,
      required this.updatedAt,
      required this.vehicleDetails,
      required this.ratingDetails,
      required this.serviceType,
      required this.reasonNote,
      required this.customerRatingObj,
      required this.isRating,
      required this.walletPartPayment,
      required this.isWalletChecked,
      required this.isWalletPartPaymentUsed,
      required this.completedAt,
      required this.remainingBalance,
      required this.userId,
      required this.driverId,
      required this.waitingCharges,
      required this.nightCharges,
      required this.cancellationAmount,
      required this.deliveryboyImage,
      required this.billDetails,
      required this.pickupImage,
      required this.dropImage,
      required this.waiting_charges});

  factory RideDetailsDataModel.fromJson(Map<String, dynamic> json) {
    return RideDetailsDataModel(
        id: json['id'] ?? "",
        bookingId: json['boking_id'] ?? "",
        deliveryPersonsId: json['delivery_persons_id'] ?? '',
        deliveryPersonName: json['delivery_person_name'] ?? '',
        customerId: json['customer_id'] ?? "",
        sourceLatitude: json['source_latitude'] ?? "",
        sourceLongitude: json['source_longitude'] ?? "",
        destinationLatitude: json['destination_latitude'] ?? "",
        destinationLongitude: json['destination_longitude'] ?? "",
        destinationLatLngAr: json['destination_latlng_ar'] == null
            ? []
            : List<RidesLatLngAddressModel>.from(json['destination_latlng_ar']
                .map((x) => RidesLatLngAddressModel.fromJson(x))),
        forWhom: json['for_whom'] ?? "",
        someoneMobile: json['someone_mobile'] ?? "",
        someoneName: json['someone_name'] ?? "",
        fromLocation: json['from_location'] ?? "",
        toLocation: json['to_location'] ?? "",
        vehicleType: json['vehicle_type'] ?? "",
        vehicleName: json['vehicle_name'] ?? "",
        cabVehicleNameId: json['cab_vehicle_name_id'] ?? "",
        paymentMode: json['payment_mode'] ?? "",
        tipAmount: json['tip_amount'] ?? "",
        followedRules: json['followed_rules'] ?? "",
        scheduleType: json['schedule_type'] ?? "",
        pickupDate: json['pickup_date'] ?? "",
        pickupTime: json['pickup_time'] ?? "",
        pin: json['pin'] ?? "",
        distance: json['distance'] ?? "",
        duration: json['duration'] ?? "",
        pickupTimeDuration: json['pickup_time_duration'] ?? "",
        status: json['status'] ?? "",
        fareCharges: json['fare_charges'] ?? "",
        otherTax: json['other_tax'] ?? "",
        grandTotal: json['grand_total'].toString() ?? "",
        isPinValidated: json['isPinValidated'] ?? "",
        couponCode: json['coupon_code'] ?? "",
        couponCodeId: json['coupon_code_id'] ?? "",
        couponCodeDiscount: json['coupon_code_discount'] ?? '',
        cancelReasonNote: json['cancel_reason_note'] ?? '',
        goodsType: json['goods_type'] ?? '',
        earningsAmountAddedToDeliveryPersonWallet:
            json['earnings_amount_added_to_delivery_person_wallet'] ?? '',
        createdAt: json['created_at'] ?? "",
        updatedAt: json['updated_at'] ?? "",
        vehicleDetails: json['vehicle_details'] ?? "",
        ratingDetails: json['rating_details'] ?? "",
        serviceType: json['service_type'] ?? "",
        reasonNote: json['cancel_reason_note'] ?? "",
        customerRatingObj: json["customer_rating_obj"] != ""
            ? CustomerRating.fromJson(json["customer_rating_obj"] ?? {})
            : null,
        isRating: json['isRating'] ?? false,
        isWalletPartPaymentUsed: json['is_wallet_part_payment_used'] ?? '',
        isWalletChecked: json['is_wallet_checked'] ?? "",
        walletPartPayment: json['wallet_part_payment'] ?? "",
        completedAt: json['completed_at'] ?? '',
        remainingBalance: json['remaining_balance'] ?? '',
        userId: json['user_id'] ?? "",
        driverId: json['driver_id'] ?? '',
        waitingCharges: json['waiting_charges'] ?? '',
        nightCharges: json['night_charges'] ?? '',
        cancellationAmount: json['cancellation_amount'] ?? "",
        billDetails: List.from(json['bill_details'] ?? {})
            .map((e) => BillDetails.fromJson(e))
            .toList(),
        deliveryboyImage: json['delivery_boy_image'] ?? '',
        pickupImage: json['pickup_image'] ?? '',
        dropImage: json['drop_image'] ?? "",
        waiting_charges: json['waiting_charges'] ?? '');
  }
}

//  {
//         "destination_latlng_ar": [
//             {
//                 "lat": "17.720595967683384",
//                 "lng": "83.29000387340784",
//                 "address": "P7CR+63V, Pedestrian Opas, Railway Quarters, Railway New Colony, Visakhapatnam, Andhra Pradesh 530004, India",
//                 "person_name": "Eswar",
//                 "person_number": "9618599623"
//             }
//         ],
//         "pickup_time_duration": "",
//         "cancel_reason_note": "",
//         "goods_type": "General Materials",
//     }

class RidesLatLngAddressModel {
  final String lat;
  final String lng;
  final String address;
  final String personName;
  final String personNumber;

  RidesLatLngAddressModel({
    required this.lat,
    required this.lng,
    required this.address,
    required this.personName,
    required this.personNumber,
  });

  factory RidesLatLngAddressModel.fromJson(Map<String, dynamic> json) {
    return RidesLatLngAddressModel(
      lat: json['lat'] ?? '',
      lng: json['lng'] ?? '',
      address: json['address'] ?? '',
      personName: json['person_name'] ?? '',
      personNumber: json['person_number'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lat': lat.toString(),
      'lng': lng.toString(),
      'address': address,
      'person_name': personName,
      'person_number': personNumber,
    };
  }
}

class BillDetails {
  BillDetails({
    required this.key,
    required this.value,
  });

  late final String key;
  late final String value;

  BillDetails.fromJson(Map<String, dynamic> json) {
    key = json['key'] ?? "";
    value = json['value'].toString() ?? "";
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['key'] = key;
    _data['value'] = value;
    return _data;
  }
}
