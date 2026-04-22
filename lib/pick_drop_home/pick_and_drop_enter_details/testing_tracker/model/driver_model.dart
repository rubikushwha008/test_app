import 'package:equatable/equatable.dart';

class FirebaseDriverProfileDetailsModel extends Equatable {
  final String driverId;
  final String driverName;
  final double driverlatitude;
  final double driverlongitude;
  const FirebaseDriverProfileDetailsModel({
    required this.driverId,
    required this.driverName,
    required this.driverlatitude,
    required this.driverlongitude,
  });

  factory FirebaseDriverProfileDetailsModel.fromJson(
          Map<String, dynamic> json) =>
      FirebaseDriverProfileDetailsModel(
        driverId: json["driver_id"],
        driverName: json["driver_name"],
        driverlatitude: json["driver_latitude"],
        driverlongitude: json["driver_longitude"],
      );

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      "rider_id": driverId,
      "rider_name": driverName,
      "rider_latitude": driverlatitude,
      "rider_longitude": driverlongitude,
    };
  }

  @override
  List<Object?> get props => [
        driverId,
        driverName,
        driverlatitude,
        driverlongitude,
      ];
}
