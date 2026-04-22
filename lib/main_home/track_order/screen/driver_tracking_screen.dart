import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

import '../logic/cubit/delivery_boy_tracking_cubit.dart';

class DriverTrackingScreen extends StatefulWidget {
  final String refID;
  const DriverTrackingScreen({super.key, required this.refID});

  @override
  State<DriverTrackingScreen> createState() => _DriverTrackingScreenState();
}

class _DriverTrackingScreenState extends State<DriverTrackingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animController;

  BitmapDescriptor destinationIcon = BitmapDescriptor.defaultMarker;

  Timer? _timer;
  GoogleMapController? _controller;
  final ValueNotifier<double> zoom = ValueNotifier<double>(19);
  final ValueNotifier<bool> _addedNotifier = ValueNotifier<bool>(false);

  @override
  void initState() {
    print("hii");

    _animController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    setCustomMarkerIcon();
    context
        .read<DeliveryBoyTrackingCubit>()
        .fetchDeliveryBoyStatus(widget.refID);
    tripStatusTimer();
    super.initState();
  }

  void tripStatusTimer() {
    // Start a periodic timer to call fetchConfirmTripDetails every 2 seconds
    _timer?.cancel(); // Cancel previous timer if exists
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) async {
      context
          .read<DeliveryBoyTrackingCubit>()
          .changeDeliveryBoyPossition(widget.refID);
    });
  }

  @override
  void dispose() {
    // Cancel the timer and close the bloc when the widget is disposed
    _timer?.cancel();
    //context.read<DeliveryBoyTrackingCubit>().close();
    super.dispose();
  }

  void setCustomMarkerIcon() {
    BitmapDescriptor.fromAssetImage(ImageConfiguration.empty,
            "assets/food_restaurant/driver_tracker_icon.png")
        .then(
      (icon) {
        destinationIcon = icon;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          titleSpacing: 0,
          backgroundColor: ApplicationColours.backgroundColor,
          elevation: 0,
          automaticallyImplyLeading: false,
          leading: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xffECECEC),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Icon(
                  Icons.chevron_left,
                  color: ApplicationColours.darkColor,
                ),
              ),
            ),
          ),
          title: const Text(
            'Driver Tracking',
            style: TextStyle(
              color: ApplicationColours.darkColor,
              fontSize: 16,
              fontFamily: ApplicationFont.manropeFontFamily,
              fontWeight: FontWeight.w700,
            ),
          )),
      body: BlocBuilder<DeliveryBoyTrackingCubit, DeliveryBoyTrackingState>(
        builder: (context, deliveryBoyTrackingState) {
          if (deliveryBoyTrackingState.dataLoading) {
            return const Center(
                child: ThemeSpinner(
              size: 50,
            ));
          } else if (deliveryBoyTrackingState.deliveryBoyTrackingModel !=
              null) {
            return SizedBox(
                height: MediaQuery.sizeOf(context).height,
                child: StreamBuilder<List<Marker>>(
                  stream: deliveryBoyTrackingState.confirmMarkers,
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      final List<Marker> markers = snapshot.data!;

                      deliveryBoyTrackingState.deliveryBoyLat != 0.0
                          ? _controller?.animateCamera(CameraUpdate.newLatLng(LatLng(
                              double.parse(deliveryBoyTrackingState
                                  .deliveryBoyLat
                                  .toString()),
                              double.parse(deliveryBoyTrackingState
                                  .deliveryBoyLon
                                  .toString()))))
                          : _controller?.animateCamera(CameraUpdate.newLatLng(LatLng(
                              double.parse(deliveryBoyTrackingState
                                  .deliveryBoyTrackingModel!
                                  .customerLocation
                                  .deliveryLat),
                              double.parse(
                                  deliveryBoyTrackingState.deliveryBoyTrackingModel!.customerLocation.deliveryLng))));

                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: MediaQuery.of(context).padding.bottom + 2.0,
                        ),
                        child: GoogleMap(
                          mapType: MapType.normal,
                          zoomControlsEnabled: false,
                          myLocationEnabled: true,
                          myLocationButtonEnabled: true,
                          initialCameraPosition: CameraPosition(
                            target: deliveryBoyTrackingState.deliveryBoyLat !=
                                    0.0
                                ? LatLng(
                                    double.parse(deliveryBoyTrackingState
                                        .deliveryBoyLat
                                        .toString()),
                                    double.parse(deliveryBoyTrackingState
                                        .deliveryBoyLon
                                        .toString()))
                                : LatLng(
                                    double.parse(deliveryBoyTrackingState
                                        .deliveryBoyTrackingModel!
                                        .customerLocation
                                        .deliveryLat),
                                    double.parse(deliveryBoyTrackingState
                                        .deliveryBoyTrackingModel!
                                        .customerLocation
                                        .deliveryLng)),
                            zoom: 16.4746,
                          ),
                          markers: markers.toSet(),
                          //  Set<Marker>.from(
                          //     rideConfirmState.confirmMarkers),
                          polylines: deliveryBoyTrackingState
                                  .confirmPolylineCoordinates.isNotEmpty
                              ? {
                                  Polyline(
                                    startCap: Cap.roundCap,
                                    endCap: Cap.roundCap,
                                    width: 4,
                                    color: Colors.black,
                                    polylineId: const PolylineId('polyline'),
                                    points: deliveryBoyTrackingState
                                        .confirmPolylineCoordinates,
                                  ),
                                }
                              : {},
                          onMapCreated: (GoogleMapController controller) {
                            if (_controller == null) {
                              _controller = controller;
                              _addedNotifier.value = true;
                            }
                          },
                        ),
                      );
                    } else if (snapshot.hasError) {
                      // Handle error
                      return Center(
                        child: Text(
                          'Something went wrong ${snapshot.error}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                      // return Text('Error: ${snapshot.error}');
                    } else {
                      // Show loading indicator or default map
                      return const Center(
                          child: ThemeSpinner(
                        size: 50,
                      ));
                    }
                  },
                ));
          } else {
            return const Center(
                child: ThemeSpinner(
              size: 50,
            ));
          }
        },
      ),
      // body: BlocBuilder<DeliveryBoyTrackingCubit, DeliveryBoyTrackingState>(
      //     builder: (context, state) {
      //   if (state.dataLoading) {
      //     return const Center(
      //         child: ThemeSpinner(
      //       size: 50,
      //     ));
      //   } else if(state.deliveryBoyTrackingModel!=null){
      //     _addMarker(
      //       LatLng(
      //         state.deliveryBoyLat!,
      //         state.deliveryBoyLon!,
      //       ),
      //       "origin",
      //       BitmapDescriptor.defaultMarker,
      //     );
      //     _addMarker(
      //         LatLng(
      //           double.parse(state
      //               .deliveryBoyTrackingModel!.customerLocation.deliveryLat),
      //           double.parse(state
      //               .deliveryBoyTrackingModel!.customerLocation.deliveryLng),
      //         ),
      //         "destination",
      //         destinationIcon);
      //     return GoogleMap(
      //       onMapCreated: (GoogleMapController controller) {
      //         LatLngBounds bounds = LatLngBounds(
      //           southwest: LatLng(
      //             double.parse(state.deliveryBoyTrackingModel!
      //                 .customerLocation.deliveryLat),
      //             double.parse(state.deliveryBoyTrackingModel!
      //                 .customerLocation.deliveryLng),
      //           ),
      //           northeast: LatLng(
      //             state.deliveryBoyLat!,
      //             state.deliveryBoyLon!,
      //           ),
      //         );
      //         controller.animateCamera(
      //           CameraUpdate.newLatLngBounds(
      //             bounds,
      //             100, // padding value
      //           ),
      //         );
      //         _getPolyline(
      //             state.deliveryBoyLat,
      //             state.deliveryBoyLon,
      //             state
      //                 .deliveryBoyTrackingModel!.customerLocation.deliveryLat,
      //             state.deliveryBoyTrackingModel!.customerLocation
      //                 .deliveryLng);
      //       },
      //       initialCameraPosition: CameraPosition(
      //         target: LatLng(state.deliveryBoyLat!, state.deliveryBoyLon!),
      //         zoom: 20.0,
      //       ),

      //       markers: Set<Marker>.of(markers.values),
      //       polylines: Set<Polyline>.of(polylines.values),
      //      );
      //   }else{
      //      return const Center(
      //         child: ThemeSpinner(
      //       size: 50,
      //     ));
      //   }
      // }),
    );
  }
}
