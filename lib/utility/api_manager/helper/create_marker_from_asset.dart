import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';






Future<BitmapDescriptor> _addCustomIcon(String assetImageMapMarker) async {
  BitmapDescriptor markerIcon = BitmapDescriptor.defaultMarker;
  return await BitmapDescriptor.fromAssetImage(
    const ImageConfiguration(),
    assetImageMapMarker,
  ).then(
    (icon) {
      markerIcon = icon;
      return markerIcon;
    },
  );
}

Future<Set<Marker>> createMarker({
  required LatLng selectedLocation,
  required String assetImageMapMarker,
}) async {
  final markerIcon = await _addCustomIcon(assetImageMapMarker);

  Set<Marker> markers = <Marker>{};

  markers.clear();
  markers.add(
    Marker(
      markerId: const MarkerId("location"),
      position: selectedLocation,
      icon: markerIcon,
    ),
  );

  return markers;
}

