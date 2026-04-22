import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../cubit/ride_polyline_cubit.dart';
import '../repository/location_service.dart';

class MapScreen extends StatefulWidget {
  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController _controller;
  LatLng _initialPosition = LatLng(0, 0); // Fallback position
  bool _isMapReady = false;

  @override
  void initState() {
    super.initState();
    _setInitialLocation();
  }

  // Set the initial location of the camera
  Future<void> _setInitialLocation() async {
    final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    setState(() {
      _initialPosition = LatLng(position.latitude, position.longitude);
      _isMapReady = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (_) => RidePolylineCubit(LocationService()),
        child: BlocBuilder<RidePolylineCubit, RidePolylineState>(
          builder: (context, state) {
            if (!_isMapReady || state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.errorMessage != null) {
              return Text(state.errorMessage!);
            }

            return GoogleMap(
              initialCameraPosition: CameraPosition(
                target: _initialPosition,
                zoom: 14.0, // Adjust the zoom level as needed
              ),
              onMapCreated: (GoogleMapController controller) {
                _controller = controller;
              },
              polylines: {
                Polyline(
                  polylineId: PolylineId('route'),
                  points: state.polylineCoordinates,
                  color: Colors.blue,
                  width: 5,
                ),
              },
              // Other map properties, such as markers
            );
          },
        ),
      ),
    );
  }
}
