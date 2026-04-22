
// class PickDropNearByVehicleDetailsModel {
//   final PickDropUserInfoModel pickDropUserInfo;
//   final List<PickDropDeliveryPersonModel> pickDropDeliveryPersonsResults;
//   final List<PickDropAvailableVehicleModel> pickDropAvailableVehicles;

//   PickDropNearByVehicleDetailsModel({
//     required this.pickDropUserInfo,
//     required this.pickDropDeliveryPersonsResults,
//     required this.pickDropAvailableVehicles,
//   });

//   factory PickDropNearByVehicleDetailsModel.fromJson(Map<String, dynamic> json) {
//     return PickDropNearByVehicleDetailsModel(
//       pickDropUserInfo: PickDropUserInfoModel.fromJson(json['data']['user_info'] ?? {}),
//       // deliveryPersonsResults:
//       //     (json['data']['delivery_persons_results'] as List<dynamic>? ?? [])
//       //         .map((e) => DeliveryPersonModel.fromJson(e))
//       //         .toList(),
//                 pickDropDeliveryPersonsResults: List<PickDropDeliveryPersonModel>.from(
//           json['data']
//               ['delivery_persons_results']
//           .map((x) => PickDropDeliveryPersonModel.fromJson(x))),
//       pickDropAvailableVehicles:
//           List<PickDropAvailableVehicleModel>.from(json['data']['availble_vehicles']
//           .map((e) => PickDropAvailableVehicleModel.fromJson(e)))
//           ,
//     );
//   }
// }

// class PickDropUserInfoModel {
//   final String sourceLatitude;
//   final String sourceLongitude;
//   final String destinationLatitude;
//   final String destinationLongitude;
//   final List<PickDropLatLngAddressModel> pickDropDestinationLatLngAr;
//   final String goodsType;

//   PickDropUserInfoModel({
//     required this.sourceLatitude,
//     required this.sourceLongitude,
//     required this.destinationLatitude,
//     required this.destinationLongitude,
//     required this.pickDropDestinationLatLngAr,
//     required this.goodsType,
//   });

//   factory PickDropUserInfoModel.fromJson(Map<String, dynamic> json) {
//     return PickDropUserInfoModel(
//       sourceLatitude: json['source_latitude'] ?? '',
//       sourceLongitude: json['source_longitude'] ?? '',
//       destinationLatitude: json['destination_latitude'] ?? '',
//       destinationLongitude: json['destination_longitude'] ?? '',
//       pickDropDestinationLatLngAr:
//          List<PickDropLatLngAddressModel>.from(json['destination_latlng_ar'].map((e) => PickDropLatLngAddressModel.fromJson(e))),
//       goodsType: json['goods_type'] ?? '',
//     );
//   }
// }

// class PickDropLatLngAddressModel {
//   final String lat;
//   final String lng;
//   final String address;

//   PickDropLatLngAddressModel({
//     required this.lat,
//     required this.lng,
//     required this.address,
//   });

//   factory PickDropLatLngAddressModel.fromJson(Map<String, dynamic> json) {
//     return PickDropLatLngAddressModel(
//       lat: json['lat'] ?? '',
//       lng: json['lng'] ?? '',
//       address: json['address'] ?? '',
//     );
//   }
// }

// class PickDropDeliveryPersonModel {
//   final String id;
//   final double latitude;
//   final double longitude;
//   final String personName;
//   final String cabVehicleNameId;
//   final String distance;
//   final String vehicleName;

//   PickDropDeliveryPersonModel({
//     required this.id,
//     required this.latitude,
//     required this.longitude,
//     required this.personName,
//     required this.cabVehicleNameId,
//     required this.distance,
//     required this.vehicleName,
//   });

//   factory PickDropDeliveryPersonModel.fromJson(Map<String, dynamic> json) {
//     return PickDropDeliveryPersonModel(
//       id: json['id'] ?? '',
//       latitude: double.parse(json['latitude'] ?? '0'),
//       longitude: double.parse(json['longitude'] ?? '0'),
//       personName: json['person_name'] ?? '',
//       cabVehicleNameId: json['cab_vehicle_name_id'] ?? '',
//       distance: json['distance'] ?? '',
//       vehicleName: json['vehiclename'] ?? '',
//     );
//   }
// }

// class PickDropAvailableVehicleModel {
//   final String id;
//   final String cabVehicleNameId;
//   final String distance;
//   final String vehicleName;
//   final String vehicleImage;
//   final String maxNumberOfPersons;
//   final PickUpFareDetailsModel pickUpFareDetailsModel;
//   final String grandTotal;
//   final String estimatedTimeMinutes;

//   PickDropAvailableVehicleModel({
//     required this.id,
//     required this.cabVehicleNameId,
//     required this.distance,
//     required this.vehicleName,
//     required this.vehicleImage,
//     required this.maxNumberOfPersons,
//     required this.pickUpFareDetailsModel,
//     required this.grandTotal,
//     required this.estimatedTimeMinutes,
//   });

//   factory PickDropAvailableVehicleModel.fromJson(Map<String, dynamic> json) {
//     return PickDropAvailableVehicleModel(
//       id: json['id'] ?? '',
//       cabVehicleNameId: json['cab_vehicle_name_id'] ?? '',
//       distance: json['distance'] ?? '',
//       vehicleName: json['vehicle_name'] ?? '',
//       vehicleImage: json['vehicle_image'] ?? '',
//       maxNumberOfPersons: json['max_number_of_persons'] ?? '',
//       pickUpFareDetailsModel: PickUpFareDetailsModel.fromJson(json['fare_details'] ?? {}),
//       grandTotal: json['grand_total'] ?? '',
//       estimatedTimeMinutes: json['estimated_time_minutes'] ?? '',
//     );
//   }
// }

// class PickUpFareDetailsModel {
//   final String basicFareAmount;
//   final String otherCharges;
//   final String grandTotal;

//   PickUpFareDetailsModel({
//     required this.basicFareAmount,
//     required this.otherCharges,
//     required this.grandTotal,
//   });

//   factory PickUpFareDetailsModel.fromJson(Map<String, dynamic> json) {
//     return PickUpFareDetailsModel(
//       basicFareAmount: json['basic_fare_amount'] ?? '',
//       otherCharges: json['other_charges'] ?? '',
//       grandTotal: json['grand_total'] ?? '',
//     );
//   }
// }
