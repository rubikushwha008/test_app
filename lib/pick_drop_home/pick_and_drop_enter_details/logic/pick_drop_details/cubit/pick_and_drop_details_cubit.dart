import 'dart:convert';
import 'dart:ui' as ui;

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart' as poly;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:willcartfood/main_home/accounts/repository/account_details_repository.dart';
import 'package:willcartfood/pick_drop_home/pick_and_drop_enter_details/models/near_by_riders_model.dart';

import '../../../../../location/repository/location_repository.dart';
import '../../../../../ride_module/ride_map/model/near_by_riders_model.dart';
import '../../../../../utility/api_manager/config/env/env.dart';
import '../../../../../widgets/theme_toaste.dart';
import '../../../models/check_rides_model.dart';
import '../../../models/drop_locations_model.dart';
import '../../../models/goods_types_model.dart';
import '../../../models/keep_things_in_mind_model.dart';
import '../../../models/pickup_phonepe_model.dart';
import '../../../models/sever_send_data_model.dart';
import '../../../repository/enter_pick_up_drop_repository.dart';

part 'pick_and_drop_details_state.dart';

class PickAndDropDetailsCubit extends Cubit<PickAndDropDetailsState> {
  final EnterPickDropDetailsRepository enterPickDropDetailsRepository;
  PickAndDropDetailsCubit(this.enterPickDropDetailsRepository)
      : super(PickAndDropDetailsState(
            dateController: TextEditingController(),
            timeController: TextEditingController(),
            isLoading: false,
            checkRideStatueResponse:
                CheckRideStatueResponse(errCode: 'invalid', message: '')));

  Future<void> featchProfileDataNew() async {
    try {
      emit(state.copyWith(currentlocationLoad: true));
      final customerDetails = await ProfileDataRepository().featchProfileData();
      if (customerDetails.customerName != '' && customerDetails.mobile != '') {
        emit(state.copyWith(
          pickUpCustomerName: customerDetails.customerName,
          pickUpCustomerNumber: customerDetails.mobile,
        ));
      } else {
        emit(state.copyWith(
          pickUpCustomerName: 'default',
          pickUpCustomerNumber: 'default',
        ));
      }
    } catch (e) {
      emit(state.copyWith(
          pickUpLatitude: 0.0,
          pickUpLongitude: 0.0,
          pickUpAddress: 'default',
          pickUpCustomerName: 'default',
          pickUpCustomerNumber: 'default',
          currentlocationLoad: false));
    }
  }

  Future<void> getLocation() async {
    try {
      final location =
          await LocationServiceRepository().fetchAddressByGPSPosition();

      emit(state.copyWith(
        pickUpLatitude: location.latitude,
        pickUpLongitude: location.longitude,
        pickUpAddress: location.address,
      ));
    } catch (e) {
      emit(state.copyWith(
        pickUpLatitude: 0.0,
        pickUpLongitude: 0.0,
        pickUpAddress: 'default',
        pickUpCustomerName: 'default',
        pickUpCustomerNumber: 'default',
      ));
    }
  }

  void resetState() {
    emit(state.copyWith());
  }

  void selectItem(int index) {
    emit(state.copyWith(selectedIndex: index));
  }

  void selecVehicletItem(int index) {
    emit(state.copyWith(selectedVehicleIndex: index));
  }

  // Inside PickAndDropDetailsCubit
  void setFutureTrip(bool value) {
    emit(state.copyWith(isFutureTrip: value));
  }

  void storeSelectedVehicle(AvailableVehicleModel availableVehicleModel) async {
    emit(
      state.copyWith(
        availableVehicleModel: availableVehicleModel,
      ),
    );
    loadPolyline();
  }

  void initialState() {
    emit(state.copyWith(
      isLoading: false,
      errorMessage: '',
    ));
  }

  void setPickUpLocation({
    required String? address,
    required double? latitude,
    required double? longitude,
    required String? customerName,
    required String? customerNumber,
  }) {
    final updatedState = state.copyWith(
      pickUpAddress: address ?? state.pickUpAddress,
      pickUpLatitude: latitude ?? state.pickUpLatitude,
      pickUpLongitude: longitude ?? state.pickUpLongitude,
      pickUpCustomerName: customerName ?? state.pickUpCustomerName,
      pickUpCustomerNumber: customerNumber ?? state.pickUpCustomerNumber,
    );
    emit(updatedState);
  }

  void initializePickUpDetails() {
    // Define your initial values here, for example:
    const initialPickUpAddress = "default";
    const initialLatitude = 0.0; // Your default latitude
    const initialLongitude = 0.0; // Your default longitude
    const initialCustomerName = "default";
    const initialCustomerNumber = "default";

    // Dispatch an action to set the initial values
    setPickUpLocation(
      address: initialPickUpAddress,
      latitude: initialLatitude,
      longitude: initialLongitude,
      customerName: initialCustomerName,
      customerNumber: initialCustomerNumber,
    );
  }

  void setDropLocation({
    required String? addressDrop1,
    required double? latitudeDrop1,
    required double? longitudeDrop1,
    required String? customerNameDrop1,
    required String? customerNumberDrop1,
  }) {
    final updatedDropState = state.copyWith(
      dropAddress1: addressDrop1 ?? state.dropAddress1,
      dropLatitude1: latitudeDrop1 ?? state.dropLatitude1,
      dropLongitude1: longitudeDrop1 ?? state.dropLongitude1,
      dropCustomerName1: customerNameDrop1 ?? state.dropCustomerName1,
      dropCustomerNumber1: customerNumberDrop1 ?? state.dropCustomerNumber1,
    );
    emit(updatedDropState);
  }

  void initializeDropDetails() {
    // Define your initial values here, for example:
    const initialDropAddress = "default_drop_one";
    const initialDropLatitude = 0.0; // Your default latitude
    const initialDropLongitude = 0.0; // Your default longitude
    const initialDropCustomerName = "default_drop_one";
    const initialDropCustomerNumber = "default_drop_one";

    // Dispatch an action to set the initial values
    setDropLocation(
      addressDrop1: initialDropAddress,
      latitudeDrop1: initialDropLatitude,
      longitudeDrop1: initialDropLongitude,
      customerNameDrop1: initialDropCustomerName,
      customerNumberDrop1: initialDropCustomerNumber,
    );
  }

  void setDropTwoLocation({
    required String? addressDrop2,
    required double? latitudeDrop2,
    required double? longitudeDrop2,
    required String? customerNameDrop2,
    required String? customerNumberDrop2,
  }) {
    final updatedDropState = state.copyWith(
      dropAddress2: addressDrop2 ?? state.dropAddress2,
      dropLatitude2: latitudeDrop2 ?? state.dropLatitude2,
      dropLongitude2: longitudeDrop2 ?? state.dropLongitude2,
      dropCustomerName2: customerNameDrop2 ?? state.dropCustomerName2,
      dropCustomerNumber2: customerNumberDrop2 ?? state.dropCustomerNumber2,
    );
    emit(updatedDropState);
  }

  void initializeDropTwoDetails() {
    // Define your initial values here, for example:
    const initialDropTwoAddress = "default_droop_two";
    const initialDropTwoLatitude = 0.0; // Your default latitude
    const initialDropTwoLongitude = 0.0; // Your default longitude
    const initialDropTwoCustomerName = "default_droop_two";
    const initialDropTwoCustomerNumber = "default_droop_two";

    // Dispatch an action to set the initial values
    setDropTwoLocation(
      addressDrop2: initialDropTwoAddress,
      latitudeDrop2: initialDropTwoLatitude,
      longitudeDrop2: initialDropTwoLongitude,
      customerNameDrop2: initialDropTwoCustomerName,
      customerNumberDrop2: initialDropTwoCustomerNumber,
    );
  }

  void setDropThreeLocation({
    required String? addressDrop3,
    required double? latitudeDrop3,
    required double? longitudeDrop3,
    required String? customerNameDrop3,
    required String? customerNumberDrop3,
  }) {
    final updatedDropState = state.copyWith(
      dropAddress3: addressDrop3 ?? state.dropAddress3,
      dropLatitude3: latitudeDrop3 ?? state.dropLatitude3,
      dropLongitude3: longitudeDrop3 ?? state.dropLongitude3,
      dropCustomerName3: customerNameDrop3 ?? state.dropCustomerName3,
      dropCustomerNumber3: customerNumberDrop3 ?? state.dropCustomerNumber3,
    );
    emit(updatedDropState);
  }

  void initializeDropThreeDetails() {
    // Define your initial values here, for example:
    const initialDropThreeAddress = "default_droop_three";
    const initialDropThreeLatitude = 0.0; // Your default latitude
    const initialDropThreeLongitude = 0.0; // Your default longitude
    const initialDropThreeCustomerName = "default_droop_three";
    const initialDropThreeCustomerNumber = "default_droop_three";

    // Dispatch an action to set the initial values
    setDropThreeLocation(
      addressDrop3: initialDropThreeAddress,
      latitudeDrop3: initialDropThreeLatitude,
      longitudeDrop3: initialDropThreeLongitude,
      customerNameDrop3: initialDropThreeCustomerName,
      customerNumberDrop3: initialDropThreeCustomerNumber,
    );
  }

  void setDropFourLocation({
    required String? addressDrop4,
    required double? latitudeDrop4,
    required double? longitudeDrop4,
    required String? customerNameDrop4,
    required String? customerNumberDrop4,
  }) {
    final updatedDrop4State = state.copyWith(
      dropAddress4: addressDrop4 ?? state.dropAddress4,
      dropLatitude4: latitudeDrop4 ?? state.dropLatitude4,
      dropLongitude4: longitudeDrop4 ?? state.dropLongitude4,
      dropCustomerName4: customerNameDrop4 ?? state.dropCustomerName4,
      dropCustomerNumber4: customerNumberDrop4 ?? state.dropCustomerNumber4,
    );
    emit(updatedDrop4State);
  }

  void initializeDropFourDetails() {
    // Define your initial values here, for example:
    const initialDropFourAddress = "default_droop_four";
    const initialDropFourLatitude = 0.0; // Your default latitude
    const initialDropFourLongitude = 0.0; // Your default longitude
    const initialDropFourCustomerName = "default_droop_four";
    const initialDropFourCustomerNumber = "default_droop_four";

    // Dispatch an action to set the initial values
    setDropFourLocation(
      addressDrop4: initialDropFourAddress,
      latitudeDrop4: initialDropFourLatitude,
      longitudeDrop4: initialDropFourLongitude,
      customerNameDrop4: initialDropFourCustomerName,
      customerNumberDrop4: initialDropFourCustomerNumber,
    );
  }

  void setGoodsType({
    required String? goods,
  }) {
    print(state.goodsType);
    final updatedGoodsState = state.copyWith(
      goodsType: goods ?? state.goodsType,
    );
    emit(updatedGoodsState);
  }

  void initializeGoodsDetails() {
    // Define your initial values here, for example:
    const initialGoodsTypeAddress = "non_of_goods";

    // Dispatch an action to set the initial values
    setGoodsType(
      goods: initialGoodsTypeAddress,
    );
  }

  CameraPosition cameraPosition = const CameraPosition(
    target: LatLng(20.2961, 85.8245),
    zoom: 14.4746,
  );

  void updateCameraPosition(CameraPosition newPosition) {
    cameraPosition = newPosition;
  }

  Future<void> fetchNearData({bool showLoading = true}) async {
    // List<Map<String, String>> dropLocations = [];

    // if (state.dropAddress2 == 'default_droop_two' &&
    //     state.dropAddress3 == 'default_droop_three') {
    //   dropLocations = [
    //     {
    //       'lat': state.dropLatitude1.toString(),
    //       'lng': state.dropLongitude1.toString(),
    //       'address': state.dropAddress1!,
    //     },
    //   ];
    // } else if (state.dropAddress2 != 'default_droop_two' &&
    //     state.dropAddress3 == 'default_droop_three') {
    //   dropLocations = [
    //     {
    //       'lat': state.dropLatitude2.toString(),
    //       'lng': state.dropLongitude2.toString(),
    //       'address': state.dropAddress2!,
    //     },
    //     {
    //       'lat': state.dropLatitude1.toString(),
    //       'lng': state.dropLongitude1.toString(),
    //       'address': state.dropAddress1!,
    //     },
    //   ];
    // } else if (state.dropAddress2 != 'default_droop_two' &&
    //     state.dropAddress3 != 'default_droop_three') {
    //   dropLocations = [
    //     {
    //       'lat': state.dropLatitude2.toString(),
    //       'lng': state.dropLongitude2.toString(),
    //       'address': state.dropAddress2!,
    //     },
    //     {
    //       'lat': state.dropLatitude3.toString(),
    //       'lng': state.dropLongitude3.toString(),
    //       'address': state.dropAddress3!,
    //     },
    //     {
    //       'lat': state.dropLatitude1.toString(),
    //       'lng': state.dropLongitude1.toString(),
    //       'address': state.dropAddress1!,
    //     },
    //   ];
    // }
    //  List<Map<String, String>> dropLocations = [
    //   //default_droop_three
    //   //default_drop_one
    //   {
    //     'lat': state.dropLatitude2.toString(),
    //     'lng': state.dropLongitude2.toString(),
    //     'address': state.dropAddress2!,
    //   },
    //   {
    //     'lat': state.dropLatitude3.toString(),
    //     'lng': state.dropLongitude3.toString(),
    //     'address': state.dropAddress3!,
    //   },
    // {
    //   'lat': state.dropLatitude1.toString(),
    //   'lng': state.dropLongitude1.toString(),
    //   'address': state.dropAddress1!,
    // },
    //   // Add more drop locations as needed
    // ];
    List<DropLocationsDataModel> dropLocations = [];

    if (state.dropAddress2 == 'default_droop_two' &&
        state.dropAddress3 == 'default_droop_three' &&
        state.dropAddress4 == 'default_droop_four') {
      dropLocations = [
        DropLocationsDataModel(
          lat: state.dropLatitude1.toString(),
          lng: state.dropLongitude1.toString(),
          address: state.dropAddress1!,
          personName: state.dropCustomerName1!,
          personNumber: state.dropCustomerNumber1!,
        ),
      ];
    } else if (state.dropAddress2 != 'default_droop_two' &&
        state.dropAddress3 == 'default_droop_three' &&
        state.dropAddress4 == 'default_droop_four') {
      dropLocations = [
        DropLocationsDataModel(
          lat: state.dropLatitude1.toString(),
          lng: state.dropLongitude1.toString(),
          address: state.dropAddress1!,
          personName: state.dropCustomerName1!,
          personNumber: state.dropCustomerNumber1!,
        ),
        DropLocationsDataModel(
          lat: state.dropLatitude2.toString(),
          lng: state.dropLongitude2.toString(),
          address: state.dropAddress2!,
          personName: state.dropCustomerName2!,
          personNumber: state.dropCustomerNumber2!,
        ),
      ];
    } else if (state.dropAddress2 != 'default_droop_two' &&
        state.dropAddress3 != 'default_droop_three' &&
        state.dropAddress4 == 'default_droop_four') {
      dropLocations = [
        DropLocationsDataModel(
          lat: state.dropLatitude1.toString(),
          lng: state.dropLongitude1.toString(),
          address: state.dropAddress1!,
          personName: state.dropCustomerName1!,
          personNumber: state.dropCustomerNumber1!,
        ),
        DropLocationsDataModel(
          lat: state.dropLatitude2.toString(),
          lng: state.dropLongitude2.toString(),
          address: state.dropAddress2!,
          personName: state.dropCustomerName2!,
          personNumber: state.dropCustomerNumber2!,
        ),
        DropLocationsDataModel(
          lat: state.dropLatitude3.toString(),
          lng: state.dropLongitude3.toString(),
          address: state.dropAddress3!,
          personName: state.dropCustomerName3!,
          personNumber: state.dropCustomerNumber3!,
        ),
      ];
    } else if (state.dropAddress2 != 'default_droop_two' &&
        state.dropAddress3 != 'default_droop_three' &&
        state.dropAddress4 != 'default_droop_four') {
      dropLocations = [
        DropLocationsDataModel(
          lat: state.dropLatitude1.toString(),
          lng: state.dropLongitude1.toString(),
          address: state.dropAddress1!,
          personName: state.dropCustomerName1!,
          personNumber: state.dropCustomerNumber1!,
        ),
        DropLocationsDataModel(
          lat: state.dropLatitude2.toString(),
          lng: state.dropLongitude2.toString(),
          address: state.dropAddress2!,
          personName: state.dropCustomerName2!,
          personNumber: state.dropCustomerNumber2!,
        ),
        DropLocationsDataModel(
          lat: state.dropLatitude3.toString(),
          lng: state.dropLongitude3.toString(),
          address: state.dropAddress3!,
          personName: state.dropCustomerName3!,
          personNumber: state.dropCustomerNumber3!,
        ),
        DropLocationsDataModel(
          lat: state.dropLatitude4.toString(),
          lng: state.dropLongitude4.toString(),
          address: state.dropAddress4!,
          personName: state.dropCustomerName4!,
          personNumber: state.dropCustomerNumber4!,
        ),
      ];
    }
    // Convert the list of drop locations to a JSON string
    String dropLocationsJson =
        jsonEncode(dropLocations.map((location) => location.toJson()).toList());
    print('******************');
    print(dropLocationsJson);
    print('******************');

    emit(state.copyWith(
        dropLocations: dropLocationsJson, hitPickProceedLoad: true));
    try {
      final pickDropNearByVehicleDetailsModel =
          await enterPickDropDetailsRepository.featchNreaByRiders(
              state.pickUpLatitude.toString(),
              state.pickUpLongitude.toString(),
              state.pickUpCustomerName.toString(),
              state.pickUpCustomerNumber.toString(),
              state.pickUpAddress.toString(),
              dropLocations.last.lat.toString(),
              dropLocations.last.lng.toString(),
              dropLocationsJson,
              state.goodsType.toString());
      emit(state.copyWith(
        pickUpNearByRidersResponseModel: pickDropNearByVehicleDetailsModel,
        hitPickProceedSucess: true,
        availableVehicleModel: pickDropNearByVehicleDetailsModel
                .pickUpUserDataModel.availableVehicles.isNotEmpty
            ? pickDropNearByVehicleDetailsModel
                .pickUpUserDataModel.availableVehicles[0]
            : null,
        hitPickProceedLoad: false,
      ));
      if (pickDropNearByVehicleDetailsModel.errCode == 'valid') {
        loadPolyline();
      }
    } catch (e) {
      emit(state.copyWith(hitPickProceederror: e.toString()));
    }
  }

  // void loadMarkers() async {
  //   try {
  //     // Your logic to load markers here
  //     List<Marker> markers = await fetchMarkers();

  //     emit(state.copyWith(
  //       markers: markers,
  //     ));
  //   } catch (e) {
  //     emit(state.copyWith(errorMessage: "Marker issue ${e.toString()}"));
  //   }
  // }

  Future<List<Marker>> fetchMarkers() async {
    List<Marker> markers = [];
    if (state.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo
            .destinationLatLngAr.length >
        1) {
      final Uint8List dropIcon =
          await getBytesFromAssets('assets/taxi_user/drop.png', 45);
      markers.add(
        Marker(
          markerId: const MarkerId("drop"),
          position: LatLng(
            double.parse(state.pickUpNearByRidersResponseModel!
                .pickUpUserDataModel.userInfo.destinationLatLngAr.last.lat),
            double.parse(state.pickUpNearByRidersResponseModel!
                .pickUpUserDataModel.userInfo.destinationLatLngAr.last.lng),
          ),
          icon: BitmapDescriptor.fromBytes(dropIcon),
          infoWindow: InfoWindow(
              title: state.pickUpNearByRidersResponseModel!.pickUpUserDataModel
                  .userInfo.destinationLatLngAr.last.address),
        ),
      );
    } else {
      final Uint8List dropIcon =
          await getBytesFromAssets('assets/taxi_user/drop.png', 45);
      markers.add(
        Marker(
          markerId: const MarkerId("drop"),
          position: LatLng(
            double.parse(state.pickUpNearByRidersResponseModel!
                .pickUpUserDataModel.userInfo.destinationLatLngAr[0].lat),
            double.parse(state.pickUpNearByRidersResponseModel!
                .pickUpUserDataModel.userInfo.destinationLatLngAr[0].lng),
          ),
          icon: BitmapDescriptor.fromBytes(dropIcon),
          infoWindow: InfoWindow(
              title: state.pickUpNearByRidersResponseModel!.pickUpUserDataModel
                  .userInfo.destinationLatLngAr[0].address),
        ),
      );
    }
    final Uint8List pickupIcon =
        await getBytesFromAssets('assets/taxi_user/pickup.png', 35);
    markers.add(
      Marker(
        markerId: const MarkerId("pickup"),
        position: LatLng(
          double.parse(state.pickUpNearByRidersResponseModel!
              .pickUpUserDataModel.userInfo.sourceLatitude),
          double.parse(state.pickUpNearByRidersResponseModel!
              .pickUpUserDataModel.userInfo.sourceLongitude),
        ),
        icon: BitmapDescriptor.fromBytes(pickupIcon),
        infoWindow: const InfoWindow(title: 'Helloooo'),
      ),
    );

    for (var i = 0;
        i <
            state.pickUpNearByRidersResponseModel!.pickUpUserDataModel
                .deliveryPersonsResults.length;
        i++) {
      var deliveryPerson = state.pickUpNearByRidersResponseModel!
          .pickUpUserDataModel.deliveryPersonsResults[i];
      double lat = double.parse(deliveryPerson.latitude);
      double lng = double.parse(deliveryPerson.longitude);

      String? assetPath;
      if ((state.availableVehicleModel!.cabVehicleNameId ==
              deliveryPerson.cabVehicleNameId) ||
          (state.availableVehicleModel!.cabVehicleNameId == '5' &&
              deliveryPerson.cabVehicleNameId == '0')) {
        switch (state.availableVehicleModel!.cabVehicleNameId) {
          case '5':
            assetPath = 'assets/pick_and_drop/trimmit_bike.png';
            break;
          case '6':
            assetPath = 'assets/pick_and_drop/trimmit_auto.png';
            break;
          case '7':
            assetPath = 'assets/pick_and_drop/trimmit_ace.png';
            break;
          case '8':
            assetPath = 'assets/pick_and_drop/trimmit_ace_closed.png';
            break;
          default:
            assetPath =
                null; // No valid assetPath found, will not create a marker.
        }

        if (assetPath != null) {
          final Uint8List markerIcon = await getBytesFromAssets(assetPath, 65);
          markers.add(Marker(
            markerId: MarkerId(deliveryPerson.id),
            position: LatLng(lat, lng),
            icon: BitmapDescriptor.fromBytes(markerIcon),
            infoWindow: InfoWindow(title: deliveryPerson.personName),
          ));
        }
        // If assetPath is null, it means no matching condition was met, so no marker is added.
      }
    }

    return markers;
  }

  Future<Uint8List> getBytesFromAssets(String path, int width) async {
    ByteData data = await rootBundle.load(path);
    ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List(),
        targetWidth: width);
    ui.FrameInfo fi = await codec.getNextFrame();
    return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!
        .buffer
        .asUint8List();
  }

  // Future<Uint8List?> getBytesFromUrl(String url, int width) async {
  //   try {
  //     final response = await http.get(Uri.parse(url));
  //     if (response.statusCode == 200) {
  //       final imageData = response.bodyBytes;
  //       // You might want to handle the width here if needed
  //       return Uint8List.fromList(imageData);
  //     } else {
  //       print('Failed to load image from URL: ${response.statusCode}');
  //       return null;
  //     }
  //   } catch (e) {
  //     print('Error loading image from URL: $e');
  //     return null;
  //   }
  // }

  // Add polyline to map
  void _addPolylineToMap(List<LatLng> polylineCoordinates) {
    emit(state.copyWith(polylineCoordinates: polylineCoordinates));
  }

  void loadPolyline() async {
    try {
      List<LatLng> polylineCoordinates = [];
      List<Marker> markers = await fetchMarkers();
      if (state.pickUpNearByRidersResponseModel!.pickUpUserDataModel.userInfo
              .destinationLatLngAr.length >
          1) {
        List<LatLng> segment2 = await _getPolylineCoordinates(
          state.pickUpLatitude!,
          state.pickUpLongitude!,
          double.parse(state.pickUpNearByRidersResponseModel!
              .pickUpUserDataModel.userInfo.destinationLatLngAr[0].lat),
          double.parse(state.pickUpNearByRidersResponseModel!
              .pickUpUserDataModel.userInfo.destinationLatLngAr[0].lng),
        );
        polylineCoordinates.addAll(segment2);
        for (var i = 0;
            i <
                state.pickUpNearByRidersResponseModel!.pickUpUserDataModel
                        .userInfo.destinationLatLngAr.length -
                    1;
            i++) {
          List<LatLng> segment = await _getPolylineCoordinates(
            double.parse(state.pickUpNearByRidersResponseModel!
                .pickUpUserDataModel.userInfo.destinationLatLngAr[i].lat),
            double.parse(state.pickUpNearByRidersResponseModel!
                .pickUpUserDataModel.userInfo.destinationLatLngAr[i].lng),
            double.parse(state.pickUpNearByRidersResponseModel!
                .pickUpUserDataModel.userInfo.destinationLatLngAr[i + 1].lat),
            double.parse(state.pickUpNearByRidersResponseModel!
                .pickUpUserDataModel.userInfo.destinationLatLngAr[i + 1].lng),
          );
          polylineCoordinates.addAll(segment);
          // Add marker for destination
          String? assetPath;
          switch (i + 1) {
            case 1:
              assetPath = 'assets/taxi_user/stop1.png';
              break;
            case 2:
              assetPath = 'assets/taxi_user/stop2.png';
              break;
            case 3:
              assetPath = 'assets/taxi_user/stop3.png';
              break;
            case 4:
              assetPath = 'assets/taxi_user/stop4.png';
              break;
            default:
              assetPath =
                  null; // No valid assetPath found, will not create a marker.
          }
          if (assetPath != null) {
            // ignore: unnecessary_nullable_for_final_variable_declarations
            final Uint8List? markerIcon =
                await getBytesFromAssets(assetPath, 30);
            if (markerIcon != null) {
              markers.add(Marker(
                markerId: MarkerId('destination $i'), // Unique marker id
                position: LatLng(
                    double.parse(state
                        .pickUpNearByRidersResponseModel!
                        .pickUpUserDataModel
                        .userInfo
                        .destinationLatLngAr[i]
                        .lat),
                    double.parse(state
                        .pickUpNearByRidersResponseModel!
                        .pickUpUserDataModel
                        .userInfo
                        .destinationLatLngAr[i]
                        .lng)),
                icon: BitmapDescriptor.fromBytes(markerIcon),
                infoWindow: InfoWindow(title: "Stop ${i + 1}"),
              ));
            }
          }
        }
      } else {
        List<LatLng> segment1 = await _getPolylineCoordinates(
          state.pickUpLatitude!,
          state.pickUpLongitude!,
          state.dropLatitude1!,
          state.dropLongitude1!,
        );
        polylineCoordinates.addAll(segment1);
      }
      emit(state.copyWith(
          polylineCoordinates: polylineCoordinates, markers: markers));
      // Update state with concatenated polyline
      // _addPolylineToMap(polylineCoordinates);
    } catch (e) {
      emit(state.copyWith(polylineCoordinates: []));
    }
  }

  Future<List<LatLng>> _getPolylineCoordinates(double pickupLatitude,
      double pickupLongitude, double dropLatitude, double dropLongitude) async {
    /*   final poly.PolylineResult result =
        await poly.PolylinePoints().getRouteBetweenCoordinates(
      googleAPIKey,
      poly.PointLatLng(pickupLatitude, pickupLongitude),
      poly.PointLatLng(dropLatitude, dropLongitude),
    );*/
    try {
      final poly.PolylineResult result = await poly.PolylinePoints()
          .getRouteBetweenCoordinates(
              googleApiKey: routeApi,
              request: poly.PolylineRequest(
                  origin: poly.PointLatLng(pickupLatitude, pickupLongitude),
                  destination: poly.PointLatLng(dropLatitude, dropLongitude),
                  mode: poly.TravelMode.driving));
      if (result.points.isNotEmpty) {
        return result.points
            .map((point) => LatLng(point.latitude, point.longitude))
            .toList();
      } else {
        print("poly error ");
        throw Exception("Failed to fetch polyline coordinates");
      }
    } catch (e) {
      print("poly error  $e");
      throw Exception("Failed to fetch polyline coordinates");
    }
  }

  void pickDate(BuildContext context) async {
    final startDate = DateTime.now();
    final DateTime? newDate = await showDatePicker(
      context: context,
      initialDate: startDate,
      firstDate: startDate,
      lastDate: DateTime.now().add(const Duration(days: 7)),
    );

    if (newDate != null) {
      // Format the date
      String formattedDate = DateFormat('dd-MM-yyyy').format(newDate);

      // Update the text editing controller for date
      final dateController = TextEditingController(text: formattedDate);
      state.timeController!.clear();
      // Pass the updated date value to the ForPickDateTimeSheet widget
      emit(state.copyWith(dateController: dateController));
    }
  }

  void pickTime(BuildContext context) async {
    final TimeOfDay currentTime = TimeOfDay.now();
    final TimeOfDay? newTime = await showTimePicker(
      context: context,
      initialTime: currentTime,
    );

    if (newTime != null) {
      // Check if the date controller has the current date
      bool isCurrentDate = isDateControllerCurrentDate();

      if (isCurrentDate) {
        // Calculate the minimum allowed time (current time + 15 minutes)
        final now = DateTime.now();
        final minimumAllowedTime =
            TimeOfDay.fromDateTime(now.add(const Duration(minutes: 15)));

        // If the selected time is before the minimum allowed time
        if (newTime.hour < minimumAllowedTime.hour ||
            (newTime.hour == minimumAllowedTime.hour &&
                newTime.minute < minimumAllowedTime.minute)) {
          // Show an error message or handle it accordingly
          ThemeToast.errorToast(
              'Please select a time at least 15 minutes from now');
          return; // Exit the function without updating the state
        }
      }

      // Format the selected time
      String formattedTime = _formatTime(newTime);

      // Update the text editing controller for time
      final timeController = TextEditingController(text: formattedTime);

      // Pass the updated time value to the ForPickDateTimeSheet widget
      emit(state.copyWith(timeController: timeController));
    }
  }

  bool isDateControllerCurrentDate() {
    // Get the selected date from dateController
    DateTime selectedDate =
        DateFormat('dd-MM-yyyy').parse(state.dateController!.text);

    // Get current date
    DateTime currentDate = DateTime.now();

    // Check if the selected date is the current date
    return selectedDate.year == currentDate.year &&
        selectedDate.month == currentDate.month &&
        selectedDate.day == currentDate.day;
  }
  // void pickTime(BuildContext context) async {
  //   final TimeOfDay? newTime = await showTimePicker(
  //     context: context,
  //     initialTime: TimeOfDay.now(),
  //   );

  //   if (newTime != null) {
  //     // Format the selected time
  //     String formattedTime = _formatTime(newTime);

  //     // Update the text editing controller for time
  //     final timeController = TextEditingController(text: formattedTime);
  //      final DateTime currentDate = DateTime.now();
  //      if (state.dateController!.text ==
  //         DateFormat('dd-MM-yyyy').format(currentDate)) {
  //       // Convert selected TimeOfDay to DateTime
  //       print('111111111111111111');
  //       DateTime selectedDateTime = DateTime(
  //         currentDate.year,
  //         currentDate.month,
  //         currentDate.day,
  //         newTime.hour,
  //         newTime.minute,
  //       );

  //       // Compare selected time with current time
  //       if (selectedDateTime.isBefore(DateTime.now())) {
  //       print('222222222222222222');
  //         ThemeToast.errorToast('Please select future time only',);
  //         return; // Exit the function without updating the state
  //       }
  //     }
  //     print('3333333333');

  //     // Pass the updated time value to the ForPickDateTimeSheet widget
  //     emit(state.copyWith(timeController: timeController));
  //   }
  // }

  String _formatTime(TimeOfDay timeOfDay) {
    String period = timeOfDay.period == DayPeriod.am ? 'AM' : 'PM';
    int hour = timeOfDay.hourOfPeriod;
    String hourStr = (hour % 12).toString().padLeft(2, '0');
    String minuteStr = timeOfDay.minute.toString().padLeft(2, '0');
    return '$hourStr:$minuteStr $period';
  }

  /*void pickTime(BuildContext context) async {
    final DateTime currentDate = DateTime.now();
    final TimeOfDay currentTime = TimeOfDay.now();

    final TimeOfDay? newTime = await showTimePicker(
      context: context,
      initialTime: currentTime,
    );

    if (newTime != null) {
      // If the selected date is the current date
      if (state.dateController!.text ==
          DateFormat('dd-MM-yyyy').format(currentDate)) {
        // Convert selected TimeOfDay to DateTime
        DateTime selectedDateTime = DateTime(
          currentDate.year,
          currentDate.month,
          currentDate.day,
          newTime.hour,
          newTime.minute,
        );

        // Compare selected time with current time
        if (selectedDateTime.isBefore(DateTime.now())) {
          // Selected time is in the past, show an error message or handle it accordingly
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text('Cannot select past time for today.'),
          ));
          return; // Exit the function without updating the state
        }
      }

      // Format the selected time
      String formattedTime = _formatTime(newTime);

      // Update the text editing controller for time
      final timeController = TextEditingController(text: formattedTime);

      // Pass the updated time value to the ForPickDateTimeSheet widget
      emit(state.copyWith(timeController: timeController));
    }
  }

  String _formatTime(TimeOfDay time) {
    final now = DateTime.now();
    final dateTime =
        DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat.Hm().format(dateTime);
  } */

  void clearDateTime() {
    // Clear both date and time controllers
    state.dateController!.clear();
    state.timeController!.clear();
    emit(state.copyWith(
        dateController: TextEditingController(),
        timeController: TextEditingController()));
  }

  ///goods type api
  Future<void> fetchGoodsTypeList({bool showLoading = false}) async {
    try {
      if (showLoading) {
        emit(state.copyWith(goodsLoad: true));
      }
      final goodsDataResponseModel =
          await enterPickDropDetailsRepository.featchGoodsData();
      print('HelloAddress Featch Goods Cubit');

      emit(state.copyWith(
          goodsDataResponseModel: goodsDataResponseModel, goodsLoad: false));
    } catch (e) {
      emit(state.copyWith(goodsError: e.toString(), goodsLoad: false));
    }
  }

  ///goods type api
  Future<void> featchKeepThingsDataList({bool showLoading = false}) async {
    try {
      if (showLoading) {
        emit(state.copyWith(keepThingsLoad: true));
      }
      final thingsToKeepInMindResponseModel =
          await enterPickDropDetailsRepository.featchKeepThingsData();

      emit(state.copyWith(
          thingsToKeepInMindResponseModel: thingsToKeepInMindResponseModel));
    } catch (e) {
      emit(state.copyWith(keepThingsError: e.toString()));
    }
  }

  void setSechduleType(String type) {
    emit(state.copyWith(sechduleType: type));
  }

  //goods type api
  Future<void> confirmRide(
      final ConfirmRideServerRequestData confirmRideServerRequestData) async {
    print("resssss");
    try {
      emit(state.copyWith(confirmRideLoad: true));
      final res = await enterPickDropDetailsRepository
          .confirmRide(confirmRideServerRequestData);
      print("widget confirm ride $res");
      if (res['err_type'] != 'ONLINE') {
        emit(state.copyWith(
            isConfireRideSucess: true,
            rideId: res['ride_id'],
            errType: res['err_type'],
            confirmMessage: res['message']));
        emit(state.copyWith());
      } else {
        emit(state.copyWith(
            confirmRideLoad: true,
            isConfireRideSucess: false,
            rideId: res['ride_id'],
            phonepeData: PickupPhonepe.fromJson(res),
            errType: res['err_type'],
            confirmMessage: res['message']));
        emit(state.copyWith(confirmRideLoad: true));
      }
    } catch (e) {
      print("errorrrrr ${e.toString()}");

      emit(state.copyWith());
    }
  }

  Future<void> checkRides(String type,
      final ConfirmRideServerRequestData confirmRideServerRequestData) async {
    try {
      emit(state.copyWith(isLoading: true));
      final checkRideStatueResponse =
          await enterPickDropDetailsRepository.checkconfirmRide(type);
      if (checkRideStatueResponse.errCode == 'valid') {
        ThemeToast.errorToast(checkRideStatueResponse.message.toString());
        emit(state.copyWith(
            checkRideStatueResponse: checkRideStatueResponse,
            isLoading: false));
      } else {
        try {
          emit(state.copyWith(confirmRideLoad: true));
          final res = await enterPickDropDetailsRepository
              .confirmRide(confirmRideServerRequestData);
          emit(state.copyWith(isConfireRideSucess: true, rideId: res));

          print('ConfirmRideBook$res');

          emit(state.copyWith());
        } catch (e) {
          print('CATCH ERROR');
          print(e);
          emit(state.copyWith(keepThingsError: e.toString()));
        }
      }
    } catch (e) {
      emit(state.copyWith(
          checkRideStatueResponse: state.checkRideStatueResponse,
          isLoading: false));
    }
  }

  moneyPickUpdate(refId, type) async {
    try {
      emit(state.copyWith(confirmRideLoad: true));
      bool status =
          await enterPickDropDetailsRepository.pickMoneyStatus(refId, type);
      if (status == true) {
        emit(state.copyWith(isConfireRideSucess: true));
      } else {
        emit(state.copyWith(confirmRideLoad: false));
      }
    } catch (e) {
      emit(state.copyWith(keepThingsError: e.toString()));
    }
  }
}
