part of 'pick_and_drop_details_cubit.dart';

class PickAndDropDetailsState extends Equatable {
  //pick up start
  final String? pickUpAddress;
  final double? pickUpLatitude;
  final double? pickUpLongitude;
  final String? pickUpCustomerName;
  final String? pickUpCustomerNumber;
  //pick up end
  //drop start
  final String? dropAddress1;
  final double? dropLatitude1;
  final double? dropLongitude1;
  final String? dropCustomerName1;
  final String? dropCustomerNumber1;
  //drop end
  //drop two start
  final String? dropAddress2;
  final double? dropLatitude2;
  final double? dropLongitude2;
  final String? dropCustomerName2;
  final String? dropCustomerNumber2;
  //drop twq end
  //drop three start
  final String? dropAddress3;
  final double? dropLatitude3;
  final double? dropLongitude3;
  final String? dropCustomerName3;
  final String? dropCustomerNumber3;
  //drop three end
  //drop four start
  final String? dropAddress4;
  final double? dropLatitude4;
  final double? dropLongitude4;
  final String? dropCustomerName4;
  final String? dropCustomerNumber4;
  //drop four end
  //goods type
  final String? goodsType;
  final TextEditingController? dateController;
  final TextEditingController? timeController;
  //near by riders model
  final PickUpNearByRidersResponseModel? pickUpNearByRidersResponseModel;
  final bool hitPickProceedLoad;
  final bool currentlocationLoad;

  final bool hitPickProceedSucess;
  final bool isFutureTrip;

  final String? hitPickProceederror;
  //goods type
  final bool goodsLoad;
  final String? goodsError;
  final int selectedIndex;
  final int selectedVehicleIndex;
  final bool keepThingsLoad;
  final bool confirmRideLoad;
  final bool isConfireRideSucess;
  final String sechduleType;

  final int? rideId;

  final String? keepThingsError;

  final GoodsDataResponseModel? goodsDataResponseModel;
  final ThingsToKeepInMindResponseModel? thingsToKeepInMindResponseModel;
  final CheckRideStatueResponse checkRideStatueResponse;

  ///store selected vechile
  final AvailableVehicleModel? availableVehicleModel;

  ///to map markers
  final bool isLoading;
  final List<Marker> markers;
  final String errorMessage;
  final List<LatLng> polylineCoordinates;
  final String? dropLocations;

  final String confirmMessage;

  final String errType;
  final PickupPhonepe? phonepeData;

  const PickAndDropDetailsState(
      {
      //pick up start
      this.pickUpAddress,
      this.pickUpLatitude,
      this.pickUpLongitude,
      this.pickUpCustomerName,
      this.pickUpCustomerNumber,
      //pick up end
      //drop start
      this.dropAddress1,
      this.dropLatitude1,
      this.dropLongitude1,
      this.dropCustomerName1,
      this.dropCustomerNumber1,
      //drop end
      //drop two start
      this.dropAddress2,
      this.dropLatitude2,
      this.dropLongitude2,
      this.dropCustomerName2,
      this.dropCustomerNumber2,
      //drop two end
      //drop three start
      this.dropAddress3,
      this.dropLatitude3,
      this.dropLongitude3,
      this.dropCustomerName3,
      this.dropCustomerNumber3,
      //drop three end
      //drop four start
      this.dropAddress4,
      this.dropLatitude4,
      this.dropLongitude4,
      this.dropCustomerName4,
      this.dropCustomerNumber4,
      //drop four end
      //goods type
      this.goodsType,
      this.dateController,
      this.timeController,
      //near by riders model
      this.pickUpNearByRidersResponseModel,
      this.hitPickProceedLoad = false,
      this.hitPickProceedSucess = false,
      this.goodsLoad = false,
      this.goodsError,
      this.keepThingsLoad = false,
      this.confirmRideLoad = false,
      this.currentlocationLoad = false,
      this.isConfireRideSucess = false,
      this.sechduleType = 'no',
      this.isFutureTrip = true,
      this.keepThingsError,
      this.hitPickProceederror,
      this.goodsDataResponseModel,
      this.thingsToKeepInMindResponseModel,
      required this.checkRideStatueResponse,
      this.selectedIndex = -1,
      this.selectedVehicleIndex = 0,
      this.rideId,
      this.availableVehicleModel,
      required this.isLoading,
      this.markers = const [],
      this.errorMessage = '',
      this.polylineCoordinates = const [],
      this.dropLocations,
      this.confirmMessage = '',
      this.errType = '',
      this.phonepeData});

  @override
  List<Object?> get props => [
        //pick up start
        pickUpAddress,
        pickUpLatitude,
        pickUpLongitude,
        pickUpCustomerName,
        pickUpCustomerNumber,
        //pick up end
        //drop start
        dropAddress1,
        dropLatitude1,
        dropLongitude1,
        dropCustomerName1,
        dropCustomerNumber1,
        //drop end
        //drop two start
        dropAddress2,
        dropLatitude2,
        dropLongitude2,
        dropCustomerName2,
        dropCustomerNumber2,
        //drop two end
        //drop three start
        dropAddress3,
        dropLatitude3,
        dropLongitude3,
        dropCustomerName3,
        dropCustomerNumber3,
        //drop three end
        //drop four start
        dropAddress4,
        dropLatitude4,
        dropLongitude4,
        dropCustomerName4,
        dropCustomerNumber4,
        //drop four end
        //goods type
        goodsType,
        dateController,
        timeController,
        //newr by
        pickUpNearByRidersResponseModel,
        hitPickProceedLoad,
        hitPickProceedSucess,
        hitPickProceederror,
        goodsError,
        goodsLoad,
        keepThingsLoad,
        confirmRideLoad,
        currentlocationLoad,
        isConfireRideSucess,
        sechduleType,
        isFutureTrip,
        keepThingsError,
        goodsDataResponseModel,
        thingsToKeepInMindResponseModel,
        checkRideStatueResponse,
        selectedIndex,
        selectedVehicleIndex,
        rideId,

        ///selected vechile data
        availableVehicleModel,
        isLoading,
        markers,
        errorMessage,
        polylineCoordinates,
        dropLocations,
        confirmMessage,
        errType,
        phonepeData
      ];

  PickAndDropDetailsState copyWith(
      {List<Map<String, String>>? items,
      String? pickUpAddress,
      double? pickUpLatitude,
      double? pickUpLongitude,
      String? pickUpCustomerName,
      String? pickUpCustomerNumber,
      //drop start

      String? dropAddress1,
      double? dropLatitude1,
      double? dropLongitude1,
      String? dropCustomerName1,
      String? dropCustomerNumber1,
      //drop end
      //drop two start

      String? dropAddress2,
      double? dropLatitude2,
      double? dropLongitude2,
      String? dropCustomerName2,
      String? dropCustomerNumber2,
      //drop two end
      //drop three start

      String? dropAddress3,
      double? dropLatitude3,
      double? dropLongitude3,
      String? dropCustomerName3,
      String? dropCustomerNumber3,
      //drop three end
      //drop four start

      String? dropAddress4,
      double? dropLatitude4,
      double? dropLongitude4,
      String? dropCustomerName4,
      String? dropCustomerNumber4,
      //drop four end
      String? goodsType,
      TextEditingController? dateController,
      TextEditingController? timeController,
      //near by riders
      PickUpNearByRidersResponseModel? pickUpNearByRidersResponseModel,
      bool? hitPickProceedLoad,
      bool? currentlocationLoad,
      bool? hitPickProceedSucess,
      bool? goodsLoad,
      String? hitPickProceederror,
      String? goodsError,
      bool? keepThingsLoad,
      bool? confirmRideLoad,
      bool? isConfireRideSucess,
      String? sechduleType,
      bool? isFutureTrip,
      String? keepThingsError,
      int? selectedIndex,
      int? selectedVehicleIndex,
      int? rideId,
      CheckRideStatueResponse? checkRideStatueResponse,
      GoodsDataResponseModel? goodsDataResponseModel,
      ThingsToKeepInMindResponseModel? thingsToKeepInMindResponseModel,

      ///selected vehicle data
      String? vehicleId,
      String? vehicleName,
      String? vehicleImage,
      String? maxNumberOfPersons,
      FareDetailsModel? fareDetailsModel,
      AvailableVehicleModel? availableVehicleModel,
      String? grandTotal,
      String? estimatedTimeMinutes,
      bool? isLoading,
      List<Marker>? markers,
      String? errorMessage,
      List<LatLng>? polylineCoordinates,
      String? dropLocations,
      String? confirmMessage,
      String? errType,
      PickupPhonepe? phonepeData}) {
    return PickAndDropDetailsState(
        //pick up start
        pickUpAddress: pickUpAddress ?? this.pickUpAddress,
        pickUpLatitude: pickUpLatitude ?? this.pickUpLatitude,
        pickUpLongitude: pickUpLongitude ?? this.pickUpLongitude,
        pickUpCustomerName: pickUpCustomerName ?? this.pickUpCustomerName,
        pickUpCustomerNumber: pickUpCustomerNumber ?? this.pickUpCustomerNumber,
        //pick up end
        //drop start
        dropAddress1: dropAddress1 ?? this.dropAddress1,
        dropLatitude1: dropLatitude1 ?? this.dropLatitude1,
        dropLongitude1: dropLongitude1 ?? this.dropLongitude1,
        dropCustomerName1: dropCustomerName1 ?? this.dropCustomerName1,
        dropCustomerNumber1: dropCustomerNumber1 ?? this.dropCustomerNumber1,
        //drop end
        //drop two start
        dropAddress2: dropAddress2 ?? this.dropAddress2,
        dropLatitude2: dropLatitude2 ?? this.dropLatitude2,
        dropLongitude2: dropLongitude2 ?? this.dropLongitude2,
        dropCustomerName2: dropCustomerName2 ?? this.dropCustomerName2,
        dropCustomerNumber2: dropCustomerNumber2 ?? this.dropCustomerNumber2,
        //drop two end
        //drop three start
        dropAddress3: dropAddress3 ?? this.dropAddress3,
        dropLatitude3: dropLatitude3 ?? this.dropLatitude3,
        dropLongitude3: dropLongitude3 ?? this.dropLongitude3,
        dropCustomerName3: dropCustomerName3 ?? this.dropCustomerName3,
        dropCustomerNumber3: dropCustomerNumber3 ?? this.dropCustomerNumber3,
        //drop three end
        //drop four start
        dropAddress4: dropAddress4 ?? this.dropAddress4,
        dropLatitude4: dropLatitude4 ?? this.dropLatitude4,
        dropLongitude4: dropLongitude4 ?? this.dropLongitude4,
        dropCustomerName4: dropCustomerName4 ?? this.dropCustomerName4,
        dropCustomerNumber4: dropCustomerNumber4 ?? this.dropCustomerNumber4,
        //drop four end
        //goods type
        goodsType: goodsType ?? this.goodsType,
        dateController: dateController ?? this.dateController,
        timeController: timeController ?? this.timeController,
        hitPickProceedLoad: hitPickProceedLoad ?? false,
        hitPickProceedSucess: hitPickProceedSucess ?? false,
        goodsLoad: goodsLoad ?? false,
        isFutureTrip: isFutureTrip ?? true,
        goodsError: goodsError,
        keepThingsLoad: keepThingsLoad ?? false,
        confirmRideLoad: confirmRideLoad ?? false,
        currentlocationLoad: currentlocationLoad ?? false,
        isConfireRideSucess: isConfireRideSucess ?? false,
        sechduleType: sechduleType ?? this.sechduleType,
        rideId: rideId ?? this.rideId,
        keepThingsError: keepThingsError,
        selectedIndex: selectedIndex ?? this.selectedIndex,
        selectedVehicleIndex: selectedVehicleIndex ?? this.selectedVehicleIndex,
        hitPickProceederror: hitPickProceederror,
        pickUpNearByRidersResponseModel: pickUpNearByRidersResponseModel ??
            this.pickUpNearByRidersResponseModel,
        checkRideStatueResponse:
            checkRideStatueResponse ?? this.checkRideStatueResponse,
        goodsDataResponseModel:
            goodsDataResponseModel ?? this.goodsDataResponseModel,
        thingsToKeepInMindResponseModel: thingsToKeepInMindResponseModel ??
            this.thingsToKeepInMindResponseModel,
        availableVehicleModel:
            availableVehicleModel ?? this.availableVehicleModel,
        isLoading: isLoading ?? this.isLoading,
        markers: markers ?? this.markers,
        errorMessage: errorMessage ?? this.errorMessage,
        polylineCoordinates: polylineCoordinates ?? this.polylineCoordinates,
        dropLocations: dropLocations ?? this.dropLocations,
        confirmMessage: confirmMessage ?? this.confirmMessage,
        errType: errType ?? '',
        phonepeData: phonepeData);
  }
}
