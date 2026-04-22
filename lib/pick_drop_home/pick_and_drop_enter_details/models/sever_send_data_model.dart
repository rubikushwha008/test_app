class ConfirmRideServerRequestData {
  final String sourceLatitude;
  final String sourceLongitude;
  final String destinationLatitude;
  final String destinationLongitude;
  final String destinationLatLngAr;
  final String forWhom;
  final String someoneMobile;
  final String someoneName;
  final String fromLocation;
  final String vehicleName;
  final String cabVehicleNameId;
  final String paymentMode;
  final String tipAmount;
  final String scheduleType;
  final String pickupDate;
  final String pickupTime;
  final String distance;
  final String time;
  final String fareCharges;
  final String otherTax;
  final String grandTotal;
  final String couponCode;
  final String couponCodeId;
  final String couponCodeDiscount;
  final String goodsType;
  final String isWalletChecked;
  final String isWalletPartPaymentUsed;
  final String walletPartPayment;

  ConfirmRideServerRequestData(
      {required this.sourceLatitude,
      required this.sourceLongitude,
      required this.destinationLatitude,
      required this.destinationLongitude,
      required this.destinationLatLngAr,
      required this.forWhom,
      required this.someoneMobile,
      required this.someoneName,
      required this.fromLocation,
      required this.vehicleName,
      required this.cabVehicleNameId,
      required this.paymentMode,
      required this.tipAmount,
      required this.scheduleType,
      required this.pickupDate,
      required this.pickupTime,
      required this.distance,
      required this.time,
      required this.fareCharges,
      required this.otherTax,
      required this.grandTotal,
      required this.couponCode,
      required this.couponCodeId,
      required this.couponCodeDiscount,
      required this.goodsType,
      required this.isWalletChecked,
      required this.isWalletPartPaymentUsed,
      required this.walletPartPayment});

  Map<String, dynamic> toMap() {
    return {
      'source_latitude': sourceLatitude,
      'source_longitude': sourceLongitude,
      'destination_latitude': destinationLatitude,
      'destination_longitude': destinationLongitude,
      'destination_latlng_ar': destinationLatLngAr,
      'for_whom': forWhom,
      'someone_mobile': someoneMobile,
      'someone_name': someoneName,
      'from_location': fromLocation,
      'vehicle_name': vehicleName,
      'cab_vehicle_name_id': cabVehicleNameId,
      'payment_mode': paymentMode,
      'is_wallet_checked': isWalletChecked,
      'is_wallet_part_payment_used': isWalletPartPaymentUsed,
      'wallet_part_payment': walletPartPayment.replaceAll(",", ""),
      'tip_amount': tipAmount,
      'schedule_type': scheduleType,
      'pickup_date': pickupDate,
      'pickup_time': pickupTime,
      'distance': distance,
      'time': time,
      'fare_charges': fareCharges.replaceAll(",", ""),
      'other_tax': otherTax.replaceAll(",", ""),
      'grand_total': grandTotal.replaceAll(",", ""),
      'coupon_code': couponCode,
      'coupon_code_id': couponCodeId,
      'coupon_code_discount': couponCodeDiscount.replaceAll(",", ""),
      'goods_type': goodsType,
    };
  }
}

class LatLngServerAddressModel {
  final String lat;
  final String lng;
  final String address;

  LatLngServerAddressModel({
    required this.lat,
    required this.lng,
    required this.address,
  });

  // Convert LatLngAddressModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'lng': lng,
      'address': address,
    };
  }
}
