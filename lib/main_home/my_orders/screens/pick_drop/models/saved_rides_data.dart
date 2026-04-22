SavedRidesData savedRidesFromJson(Map<String, dynamic> json) =>
    SavedRidesData.fromJson(json);

class SavedRidesData {
  SavedRidesData({
    required this.errCode,
    required this.data,
  });

  late final String errCode;
  late final List<Data> data;

  SavedRidesData.fromJson(Map<String, dynamic> json) {
    errCode = json['err_code'];
    data = List.from(json['data']).map((e) => Data.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['err_code'] = errCode;
    _data['data'] = data.map((e) => e.toJson()).toList();
    return _data;
  }
}

class Data {
  Data({
    required this.id,
    required this.sourceLatitude,
    required this.sourceLongitude,
    required this.destinationLatitude,
    required this.destinationLongitude,
    required this.destinationLatlngAr,
    required this.fromLocation,
    required this.cabVehicleNameId,
    required this.forWhom,
    required this.someoneMobile,
    required this.someoneName,
    required this.goodsType,
  });

  late final String id;
  late final String sourceLatitude;
  late final String sourceLongitude;
  late final String destinationLatitude;
  late final String destinationLongitude;
  late final List<DestinationLatlngAr> destinationLatlngAr;
  late final String fromLocation;
  late final String cabVehicleNameId;
  late final String forWhom;
  late final String someoneMobile;
  late final String someoneName;
  late final String goodsType;

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sourceLatitude = json['source_latitude'] ?? "";
    sourceLongitude = json['source_longitude'] ?? "";
    destinationLatitude = json['destination_latitude'] ?? "";
    destinationLongitude = json['destination_longitude'] ?? "";
    destinationLatlngAr = List.from(json['destination_latlng_ar'] ?? [])
        .map((e) => DestinationLatlngAr.fromJson(e))
        .toList();
    fromLocation = json['from_location'] ?? "";
    cabVehicleNameId = json['cab_vehicle_name_id'] ?? "";
    forWhom = json['for_whom'] ?? "";
    someoneMobile = json['someone_mobile'] ?? "";
    someoneName = json['someone_name'] ?? "";
    goodsType = json['goods_type'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['source_latitude'] = sourceLatitude;
    _data['source_longitude'] = sourceLongitude;
    _data['destination_latitude'] = destinationLatitude;
    _data['destination_longitude'] = destinationLongitude;
    _data['destination_latlng_ar'] =
        destinationLatlngAr.map((e) => e.toJson()).toList();
    _data['from_location'] = fromLocation;
    _data['cab_vehicle_name_id'] = cabVehicleNameId;
    _data['for_whom'] = forWhom;
    _data['someone_mobile'] = someoneMobile;
    _data['someone_name'] = someoneName;
    _data['goods_type'] = goodsType;
    return _data;
  }
}

class DestinationLatlngAr {
  DestinationLatlngAr({
    required this.lat,
    required this.lng,
    required this.address,
    required this.personName,
    required this.personNumber,
  });

  late final String lat;
  late final String lng;
  late final String address;
  late final String personName;
  late final String personNumber;

  DestinationLatlngAr.fromJson(Map<String, dynamic> json) {
    lat = json['lat'] ?? "";
    lng = json['lng'] ?? "";
    address = json['address'] ?? "";
    personName = json['person_name'] ?? "";
    personNumber = json['person_number'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['lat'] = lat;
    _data['lng'] = lng;
    _data['address'] = address;
    _data['person_name'] = personName;
    _data['person_number'] = personNumber;
    return _data;
  }
}
