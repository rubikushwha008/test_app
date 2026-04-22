// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';

class GoogleMapWidget extends StatefulWidget {
  final LatLng location;
  final void Function()? onCameraIdle;
  final void Function(CameraPosition)? onCameraMove;
  final void Function(LatLng)? onMapTap;
  final bool setInitialMarker;
  final bool mapGesturesControl;
  final bool zoomControlsEnabled;
  final bool zoomGesturesEnabled;
  final Set<Circle> circles;
  final double? circleRadius;
  final double zoom;
  final bool staticZoom;
  final Set<Marker> markers;
  final void Function(LatLng)? onMarkerDragEnd;
  const GoogleMapWidget({
    super.key,
    required this.location,
    this.onCameraIdle,
    this.onCameraMove,
    this.onMapTap,
    this.setInitialMarker = false,
    this.mapGesturesControl = true,
    this.zoomControlsEnabled = false,
    this.zoomGesturesEnabled = true,
    this.zoom = 12,
    this.circleRadius,
    this.staticZoom = false,
    this.markers = const {},
    this.circles = const <Circle>{},
    this.onMarkerDragEnd,
  });

  @override
  State<GoogleMapWidget> createState() => _GoogleMapWidgetState();
}

class _GoogleMapWidgetState extends State<GoogleMapWidget> {
  Set<Marker> markers = <Marker>{};
  MarkerId markerId = const MarkerId("location");
  GoogleMapController? mapController;
  late LatLng selectedLocation;

  BitmapDescriptor markerIcon = BitmapDescriptor.defaultMarker;

  Future<void> addCustomIcon(String assetImageMapMarker) async {
    await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(),
      assetImageMapMarker,
    ).then(
      (icon) {
        setState(() {
          markerIcon = icon;
        });
      },
    );
  }

  Future<void> assignMarkers() async {
    markers = widget.markers;
  }

  // double _calculateZoomLevel(double circleRadius) {
  //   double zoomValue = 15;

  //   if (circleRadius <= 1000) {
  //     zoomValue = 15;
  //   } else {
  //     double logRadius = math.log(circleRadius);
  //     zoomValue = 16 - (logRadius - 6) * 1.1;
  //   }

  //   if (zoomValue >= 12 && zoomValue < 14) {
  //     zoomValue -= 1;
  //   } else if (zoomValue >= 11 && zoomValue < 12) {
  //     zoomValue -= 1.5;
  //   } else if (zoomValue < 11) {
  //     zoomValue -= 2;
  //   }

  //   // Ensure the zoom level doesn't go below a certain threshold
  //   zoomValue = math.max(zoomValue, 2);

  //   return zoomValue;
  // }

  Future<void> _animateCamera() async {
    if (mapController != null && mounted) {
      await mapController!.animateCamera(
        CameraUpdate.newLatLngZoom(
          selectedLocation,
          widget.zoom,
        ),
      );
    }
  }

  void initMapSetting() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      //tasks after widget tree render
      selectedLocation = widget.location;
      if (widget.setInitialMarker) {
        assignMarkers();
        Future.delayed(const Duration(seconds: 0), () async {
          await _animateCamera();
        });
      }
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void initState() {
    super.initState();
    initMapSetting();
  }

  @override
  void dispose() {
    super.dispose();
    if (mapController != null) {
      mapController!.dispose();
    }
  }

  @override
  void didUpdateWidget(covariant GoogleMapWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget != widget) {
      initMapSetting();
    }
  }

  void _handleMarkerDragEnd(MarkerId markerId, LatLng position) {
    widget.onMarkerDragEnd?.call(position);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GoogleMap(
          onMapCreated: (controller) {
            mapController = controller;
          },
          onCameraMove: (position) {
            print(position);
            widget.onCameraMove?.call(position);
          },
          onCameraIdle: () {
            widget.onCameraIdle?.call();
          },

          // onTap: (LatLng tappedLocation) {
          //   // Add this line
          //   print("tappedLocation");
          //   print(tappedLocation);
          //   widget.onMapTap?.call(tappedLocation); // Add this line
          // },
          // circles: widget.circles,
          scrollGesturesEnabled: widget.mapGesturesControl,
          zoomGesturesEnabled: widget.zoomGesturesEnabled,
          zoomControlsEnabled: widget.zoomControlsEnabled,
          initialCameraPosition: CameraPosition(
            target: LatLng(
              widget.location.latitude,
              widget.location.longitude,
            ),
            zoom: widget.zoom, //zoom
          ),
          markers: Set<Marker>.of(widget.markers.map((marker) => Marker(
                markerId: marker.markerId,
                position: marker.position,
                onTap: () {
                  // _showCustomInfoWindow(context);
                },
                onDragEnd: (LatLng position) =>
                    _handleMarkerDragEnd(marker.markerId, position),
                // Add onDragEnd handler
                icon: marker.icon,
                infoWindow: const InfoWindow(
                    title: 'Tap On Map To Set the Marker',
                    snippet: 'And Set Youre Address'),
                visible: true,
                draggable: marker.draggable,
              ))),
        ),
        const Center(
          child: Image(width: 50, image: AssetImage(PNGAssetsImages.mapMarker)),
        ),
      ],
    );
  }
}
