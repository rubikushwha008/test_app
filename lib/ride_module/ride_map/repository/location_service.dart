import 'package:geolocator/geolocator.dart';

class LocationService {
  final GeolocatorPlatform _geolocatorPlatform = GeolocatorPlatform.instance;

  Stream<Position> getPositionStream() {
    return _geolocatorPlatform.getPositionStream(
      locationSettings: LocationSettings(accuracy: LocationAccuracy.high),
    );
  }
}
