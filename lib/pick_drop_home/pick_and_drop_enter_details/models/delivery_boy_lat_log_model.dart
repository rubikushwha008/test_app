class DeliveryBoyLocationData {
  final String previousLatitude;
  final String previousLongitude;
  final String latitude;
  final String longitude;

  DeliveryBoyLocationData({
    required this.previousLatitude,
    required this.previousLongitude,
    required this.latitude,
    required this.longitude,
  });

  factory DeliveryBoyLocationData.fromJson(Map<String, dynamic> json) {
    return DeliveryBoyLocationData(
      previousLatitude: json['previous_latitude'],
      previousLongitude: json['previous_longitude'],
      latitude: json['latitude'],
      longitude: json['longitude'],
    );
  }
}
