import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:info_popup/info_popup.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import '../../../../../location/logic/asset_marker_creator/asset_marker_creator_cubit.dart';
import '../../../../../location/logic/current_location_lat_long/current_location_lat_long_cubit.dart';
import '../../../../../location/logic/current_location_lat_long/current_locatton_lat_long_state.dart';
import '../../../../../location/models/location_address_with_latlong.dart';
import '../../../../../location/repository/location_repository.dart';
import '../../../../../location/screens/search_placess_screen.dart';
import '../../../../../utility/constant/application_colours.dart';
import '../../../../../utility/constant/assets_images.dart';
import '../../../../../widgets/common_text_widget.dart';
import '../../../../../widgets/default_location.dart';
import '../../../../../widgets/text_field_validator.dart';
import '../../../../../widgets/theme_elevated_button.dart';
import '../../../../../widgets/theme_text_field.dart';
/*import '../../../../accounts/repository/account_details_repository.dart';
import '../../../../ride_booking_module/ride_map/widgets/no_trips_widget.dart';*/
import '../../../main_home/accounts/repository/account_details_repository.dart';
import '../../../ride_module/ride_map/widgets/no_trips_widget.dart';
import '../logic/address/cubit/pick_drop_address_cubit.dart';
import '../logic/pick_drop_details/pick_drop_confirm_ride/cubit/pick_drop_confirm_ride_cubit.dart';
import '../models/change_drop_address_model.dart';
import '../wedgets/changed_drop_address_pop_widget.dart';

class ChangePickAndDropFinalDropLocationScreen extends StatefulWidget {
  final String rideId;

  const ChangePickAndDropFinalDropLocationScreen(
      {super.key, required this.rideId});

  @override
  State<ChangePickAndDropFinalDropLocationScreen> createState() =>
      _ChangePickAndDropFinalDropLocationScreenState();
}

class _ChangePickAndDropFinalDropLocationScreenState
    extends State<ChangePickAndDropFinalDropLocationScreen> {
  LatLng googleMapLocation = defaultLocation;

  final assetMarkerCreatorCubit = AssetMarkerCreatorCubit();
  LocationAddressWithLatLngNew? userSelectedLocation;

  TextEditingController locationController = TextEditingController();
  // TextEditingController houseNumberController = TextEditingController();
  //TextEditingController landMarkController = TextEditingController();
  //TextEditingController howToReachController = TextEditingController();
  TextEditingController personNumberController = TextEditingController();
  TextEditingController personNameController = TextEditingController();
  TextEditingController otherController = TextEditingController();

  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  late CurrentLocationServiceCubit locationServiceControllerCubit =
      CurrentLocationServiceCubit();
  dynamic cameraLat;
  dynamic cameralng;
  GoogleMapController? mapController;
  bool fromSearch = false;

  void _setLocation(LocationAddressWithLatLngNew locationAddressWithLatLng) {
    userSelectedLocation = locationAddressWithLatLng;
    _updateLocation(LatLng(
      locationAddressWithLatLng.latitude,
      locationAddressWithLatLng.longitude,
    ));
  }

  void _updateLocation(LatLng latLng) {
    _setGoogleMapLocation(
      latitude: latLng.latitude,
      longitude: latLng.longitude,
    );
    //create marker
    assetMarkerCreatorCubit.createAssetMarker(
      selectedLocation: latLng,
      assetImageMapMarker: PNGAssetsImages.mapMarker,
    );
  }

  void _setGoogleMapLocation({
    required double latitude,
    required double longitude,
  }) {
    googleMapLocation = LatLng(latitude, longitude);

    print("By search");
    print(googleMapLocation);
  }

  bool isLoad = false;
  void _featchCurrentLocation() async {
    if (mounted) {
      setState(() {
        isLoad = true;
      });
    }

    final location =
        await LocationServiceRepository().fetchAddressByGPSPosition();
    _updateLocation(LatLng(location.latitude, location.longitude));
    locationController.text = location.address;
    if (mounted) {
      setState(() {
        isLoad = false;
      });
    }
  }

  void _updateLocationTap(LatLng latLng) async {
    print("I am heree");
    _setGoogleMapLocation(
      latitude: latLng.latitude,
      longitude: latLng.longitude,
    );

    try {
      if (mounted) {
        setState(() {
          isLoad = true;
        });
      }
      googleMapLocation = LatLng(latLng.latitude, latLng.longitude);
      final location = await LocationServiceRepository().addressfromPosition(
          latitude: latLng.latitude, longitude: latLng.longitude);
      if (fromSearch == false) {
        locationController.text = location.address;
      }
      // mapController?.animateCamera(CameraUpdate.newCameraPosition(
      //     CameraPosition(target: googleMapLocation, zoom: 12)));

      // Update the address text field with the new location
      //create marker
      assetMarkerCreatorCubit.createAssetMarker(
        selectedLocation: latLng,
        assetImageMapMarker: PNGAssetsImages.mapMarker,
      );
      if (mounted) {
        setState(() {
          isLoad = false;
          fromSearch = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoad = false;
          fromSearch = false;
        });
      }
      return;
    }
  }

  bool willPopScope(bool allowPop) {
    return allowPop;
  }

  Future<void> _onSearchChanged() async {
    final customerDetails = await ProfileDataRepository().featchProfileData();
    if (customerDetails.customerName != '' || customerDetails.mobile != '') {
      personNameController.text = customerDetails.customerName;
      personNumberController.text = customerDetails.mobile;
    }
  }

  @override
  void initState() {
    super.initState();

    //location model
    LocationAddressWithLatLngNew? locationAddressWithLatLngNew;

    //If the address is not available on the profile setting then, fetch the address using the GPS
    //emitting default feedRadius data
    // Set initial values based on provided data or default location
    // Access the arguments passed from the previous screen

    _onSearchChanged();

    // context
    //     .read<PickDropAddressCubit>()
    //     .setSelectedType(widget.addressType.toString());
    context.read<PickDropAddressCubit>().setAddressSet(true);

    googleMapLocation = defaultLocation;
    _featchCurrentLocation();
  }

  @override
  void dispose() {
    super.dispose();
    locationController.dispose();
    //houseNumberController.dispose();
    // landMarkController.dispose();
    //howToReachController.dispose();
    personNameController.dispose();
    personNumberController.dispose();
    otherController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CurrentLocationServiceCubit,
        CurrentLocationServiceState>(
      listener: (context, locationServiceState) {},
      builder: (context, locationServiceState) {
        return Scaffold(
          appBar: AppBar(
              backgroundColor: ApplicationColours.whiteColor,
              elevation: 0,
              leading: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                child: InkWell(
                  onTap: () {
                    if (isLoad || locationServiceState == LocationLoading()) {
                    } else {
                      Navigator.pop(context);
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xffECECEC),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(
                      Icons.chevron_left,
                      color: ApplicationColours.blackColor,
                    ),
                  ),
                ),
              ),
              titleSpacing: 0,
              title: const CommonProximaNovaTextWidget(
                text: 'Update Address',
                color: ApplicationColours.blackColor,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              )),
          body: Column(
            children: [
              StatefulBuilder(builder: (context, searchBoxState) {
                return Padding(
                  padding: const EdgeInsets.only(left: 10, right: 5),
                  child: ThemeTextFormField(
                    readOnly: true,
                    controller: locationController,
                    keyboardType: TextInputType.text,
                    fillColor: const Color.fromRGBO(249, 249, 249, 1),
                    hint: locationServiceState == LocationLoading()
                        ? "Fetching location..."
                        : "Search here",
                    hintStyle: const TextStyle(fontSize: 15),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Color.fromRGBO(193, 193, 194, 1),
                    ),
                    onTap: locationServiceState == LocationLoading()
                        ? null
                        : () async {
                            await Navigator.of(context)
                                .push(MaterialPageRoute(
                              builder: (context) => SearchLocationPlacessScreen(
                                extra:
                                    context.read<CurrentLocationServiceCubit>(),
                              ),
                            ))
                                .then((selectedLocaton) {
                              setState(() {
                                fromSearch = true;
                              });
                              if (selectedLocaton != null) {
                                locationController.text =
                                    selectedLocaton.address;
                                _setLocation(selectedLocaton);
                                mapController?.animateCamera(
                                    CameraUpdate.newCameraPosition(
                                        CameraPosition(
                                            target: LatLng(
                                              selectedLocaton.latitude,
                                              selectedLocaton.longitude,
                                            ),
                                            zoom: 17)));
                              }
                            });
                          },
                    suffixIcon: locationController.text.isEmpty
                        ? GestureDetector(
                            onTap: locationServiceState == LocationLoading()
                                ? null
                                : () {
                                    _featchCurrentLocation();
                                  },
                            child: const Icon(
                              Icons.gps_fixed,
                              color: ApplicationColours.blackColor,
                              size: 20,
                            ),
                          )
                        : IconButton(
                            onPressed: () {
                              locationController.clear();
                              searchBoxState(() {});
                            },
                            icon: const Icon(Icons.cancel),
                          ),
                  ),
                );
              }),
              Expanded(
                child: BlocBuilder<AssetMarkerCreatorCubit,
                    AssetMarkerCreatorState>(
                  bloc: assetMarkerCreatorCubit,
                  builder: (context, assetMarkerCreatorState) {
                    return Stack(
                      children: [
                        Stack(
                          children: [
                            GoogleMap(
                              onMapCreated: (controller) {
                                if (mounted) {
                                  setState(() {
                                    mapController = controller;
                                  });
                                }
                              },
                              onCameraMove: (CameraPosition cameraPosition) {
                                if (mounted) {
                                  setState(() {
                                    cameraLat = cameraPosition.target.latitude
                                        .toString();
                                    cameralng = cameraPosition.target.longitude
                                        .toString();
                                  });
                                }
                              },
                              onCameraIdle: () {
                                if (cameraLat != null || cameralng != null) {
                                  _updateLocationTap(LatLng(
                                      double.parse(cameraLat),
                                      double.parse(cameralng)));
                                }
                              },
                              scrollGesturesEnabled: true,
                              zoomGesturesEnabled: false,
                              zoomControlsEnabled: true,
                              initialCameraPosition: CameraPosition(
                                target: LatLng(
                                  googleMapLocation.latitude,
                                  googleMapLocation.longitude,
                                ),
                                zoom: 12, //zoom
                              ),
                            ),
                            Center(
                              child: InfoPopupWidget(
                                arrowTheme: const InfoPopupArrowTheme(
                                    arrowDirection: ArrowDirection.down),
                                enableHighlight: false,
                                contentTitle:
                                    'Place the pin accurately on the map',
                                child: SvgPicture.asset(
                                  SVGAssetsImages.blackPin,
                                  height: 40,
                                  width: 45,
                                ),
                              ),
                            ),
                          ],
                        ),
                        BlocBuilder<PickDropAddressCubit, PickDropAddressState>(
                          builder: (context, updateAddressState) {
                            String selectedType =
                                updateAddressState.selectedType;
                            return Align(
                              alignment: Alignment.bottomCenter,
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    GestureDetector(
                                      onTap: locationServiceState ==
                                              LocationLoading()
                                          ? null
                                          : () async {
                                              final location =
                                                  await LocationServiceRepository()
                                                      .fetchAddressByGPSPosition();
                                              mapController?.animateCamera(
                                                  CameraUpdate
                                                      .newCameraPosition(
                                                          CameraPosition(
                                                              target: LatLng(
                                                                location
                                                                    .latitude,
                                                                location
                                                                    .longitude,
                                                              ),
                                                              zoom: 17)));
                                              _featchCurrentLocation();

                                              // context
                                              //     .read<CurrentLocationServiceCubit>()
                                              //     .locationFetchByDeviceGPS();
                                            },
                                      child: Card(
                                        color: Colors.white,
                                        elevation: 2,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 5, vertical: 3),
                                          child: RichText(
                                            text: const TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: "LOCATE ME",
                                                  style: TextStyle(
                                                      fontFamily:
                                                          'ProximaNova', //<-- fontFamily
                                                      fontSize: 18.0,
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w600),
                                                ),
                                                WidgetSpan(
                                                  child: Icon(Icons.gps_fixed,
                                                      size: 20),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Card(
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            left: 10, bottom: 10, right: 10),
                                        child: Form(
                                          key: formkey,
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              isLoad ||
                                                      locationServiceState ==
                                                          LocationLoading()
                                                  ? const LinearProgressIndicator(
                                                      backgroundColor:
                                                          Colors.black,
                                                      color: Colors.orange,
                                                      minHeight: 2,
                                                    )
                                                  : const SizedBox.shrink(),
                                              10.ph,
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  const CommonProximaNovaTextWidget(
                                                    text:
                                                        "SET YOUR DELIVERY LOCATION",
                                                    color: ApplicationColours
                                                        .blackColor,
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  updateAddressState
                                                              .isAddressVisible ==
                                                          false
                                                      ? const SizedBox.shrink()
                                                      : InkWell(
                                                          onTap: () {
                                                            context
                                                                .read<
                                                                    PickDropAddressCubit>()
                                                                .setSelectedType(
                                                                    'Home');
                                                            context
                                                                .read<
                                                                    PickDropAddressCubit>()
                                                                .setAddressSet(
                                                                    false);
                                                            // houseNumberController
                                                            //     .clear();
                                                            // landMarkController
                                                            //     .clear();
                                                          },
                                                          child: const Icon(
                                                              Icons.close,
                                                              color:
                                                                  Colors.red),
                                                          //     CommonProximaNovaTextWidget(
                                                          //   text: "HIDE",
                                                          //   color: ApplicationColours
                                                          //       .themeorangeColor,
                                                          //   fontSize: 15,
                                                          //   fontWeight:
                                                          //       FontWeight.bold,
                                                          // ),
                                                        ),
                                                ],
                                              ),
                                              CommonProximaNovaTextWidget(
                                                text: locationController.text,
                                                color: ApplicationColours
                                                    .blackColor,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              5.ph,
                                              Visibility(
                                                visible: updateAddressState
                                                    .isAddressVisible,
                                                child: Column(
                                                  children: [
                                                    // ThemeTextFormField(
                                                    //   controller:
                                                    //       houseNumberController,
                                                    //   hint: 'House No*',
                                                    //   hintStyle:
                                                    //       const TextStyle(
                                                    //           fontFamily:
                                                    //               'ProximaNova',
                                                    //           fontSize: 14,
                                                    //           fontWeight:
                                                    //               FontWeight
                                                    //                   .w500),
                                                    //   inputFormatters: [
                                                    //     FilteringTextInputFormatter
                                                    //         .allow(
                                                    //       RegExp(
                                                    //           r'[a-zA-Z0-9/.\-, ]'),
                                                    //     ),
                                                    //   ],
                                                    //   keyboardType:
                                                    //       TextInputType.name,
                                                    //   textInputAction:
                                                    //       TextInputAction.next,
                                                    //   autofillHints: const [
                                                    //     AutofillHints.name
                                                    //   ],
                                                    //   style: const TextStyle(
                                                    //       fontSize: 14,
                                                    //       fontFamily:
                                                    //           'ProximaNova',
                                                    //       color:
                                                    //           ApplicationColours
                                                    //               .blackColor),
                                                    //   validator: (text) =>
                                                    //       TextFieldValidator
                                                    //           .standardValidator(
                                                    //               text),
                                                    // ),
                                                    // 5.ph,
                                                    // ThemeTextFormField(
                                                    //   controller:
                                                    //       landMarkController,
                                                    //   hint: 'Landmark *',
                                                    //   hintStyle:
                                                    //       const TextStyle(
                                                    //           fontFamily:
                                                    //               'ProximaNova',
                                                    //           fontSize: 14,
                                                    //           fontWeight:
                                                    //               FontWeight
                                                    //                   .w500),
                                                    //   inputFormatters: [
                                                    //     FilteringTextInputFormatter
                                                    //         .allow(
                                                    //       RegExp(
                                                    //           '[a-z,A-Z,/,.,-,0-9,@,*, ]'),
                                                    //     ),
                                                    //   ],
                                                    //   keyboardType:
                                                    //       TextInputType.name,
                                                    //   textInputAction:
                                                    //       TextInputAction.next,
                                                    //   autofillHints: const [
                                                    //     AutofillHints.name
                                                    //   ],
                                                    //   style: const TextStyle(
                                                    //       fontSize: 14,
                                                    //       fontFamily:
                                                    //           'ProximaNova',
                                                    //       color:
                                                    //           ApplicationColours
                                                    //               .blackColor),
                                                    //   validator: (text) =>
                                                    //       TextFieldValidator
                                                    //           .standardValidator(
                                                    //               text),
                                                    // ),
                                                    // 5.ph,
                                                    // ThemeTextFormField(
                                                    //   controller:
                                                    //       howToReachController,
                                                    //   hint:
                                                    //       'How to reach(Optional)',
                                                    //   hintStyle:
                                                    //       const TextStyle(
                                                    //           fontFamily:
                                                    //               'ProximaNova',
                                                    //           fontSize: 14,
                                                    //           fontWeight:
                                                    //               FontWeight
                                                    //                   .w500),
                                                    // ),
                                                    // 5.ph,
                                                    ThemeTextFormField(
                                                      controller:
                                                          personNameController,
                                                      hint: 'Person Name*',
                                                      hintStyle:
                                                          const TextStyle(
                                                              fontFamily:
                                                                  'ProximaNova',
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                      validator: (text) =>
                                                          TextFieldValidator
                                                              .standardValidator(
                                                                  text),
                                                    ),
                                                    5.ph,
                                                    ThemeTextFormField(
                                                      controller:
                                                          personNumberController,
                                                      keyboardType:
                                                          TextInputType.number,
                                                      hint:
                                                          'Person Mobile Number*',
                                                      hintStyle:
                                                          const TextStyle(
                                                              fontFamily:
                                                                  'ProximaNova',
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                      inputFormatters: [
                                                        LengthLimitingTextInputFormatter(
                                                            10),
                                                        FilteringTextInputFormatter
                                                            .allow(
                                                          RegExp(r'[0-9]'),
                                                        ),
                                                        FilteringTextInputFormatter
                                                            .deny(
                                                          RegExp(
                                                              r'^0+'), //users can't type 0 at 1st position
                                                        ),
                                                        FilteringTextInputFormatter
                                                            .digitsOnly,
                                                      ],
                                                      validator: (text) =>
                                                          TextFieldValidator
                                                              .standardValidator(
                                                                  text),
                                                    ),
                                                    5.ph,
                                                    // Row(
                                                    //   children: [
                                                    //     Expanded(
                                                    //       child:
                                                    //           AddressTypeButtons(
                                                    //         image:
                                                    //             'assets/images/home.png',
                                                    //         type: 'Home',
                                                    //         isSelected:
                                                    //             selectedType ==
                                                    //                 'Home',
                                                    //         onTapType: () {
                                                    //           context
                                                    //               .read<
                                                    //                   PickDropAddressCubit>()
                                                    //               .setSelectedType(
                                                    //                   'Home');
                                                    //         },
                                                    //       ),
                                                    //     ),
                                                    //     5.pw,
                                                    //     Expanded(
                                                    //       child:
                                                    //           AddressTypeButtons(
                                                    //         image:
                                                    //             'assets/images/workplace.png',
                                                    //         type: 'Work',
                                                    //         isSelected:
                                                    //             selectedType ==
                                                    //                 'Work',
                                                    //         onTapType: () {
                                                    //           context
                                                    //               .read<
                                                    //                   PickDropAddressCubit>()
                                                    //               .setSelectedType(
                                                    //                   'Work');
                                                    //         },
                                                    //       ),
                                                    //     ),
                                                    //     5.pw,
                                                    //     Expanded(
                                                    //       child:
                                                    //           AddressTypeButtons(
                                                    //         image:
                                                    //             'assets/images/otheraddress.png',
                                                    //         type: 'Other',
                                                    //         isSelected:
                                                    //             selectedType ==
                                                    //                 'Other',
                                                    //         onTapType: () {
                                                    //           context
                                                    //               .read<
                                                    //                   PickDropAddressCubit>()
                                                    //               .setSelectedType(
                                                    //                   'Other');
                                                    //         },
                                                    //       ),
                                                    //     ),
                                                    //   ],
                                                    // ),
                                                  ],
                                                ),
                                              ),
                                              // selectedType == 'Other'
                                              //     ? 5.ph
                                              //     : 0.ph,
                                              // selectedType == 'Other'
                                              //     ? ThemeTextFormField(
                                              //         controller:
                                              //             otherController,
                                              //         hint: 'Other',
                                              //         hintStyle:
                                              //             const TextStyle(
                                              //                 fontFamily:
                                              //                     'ProximaNova',
                                              //                 fontSize: 14,
                                              //                 fontWeight:
                                              //                     FontWeight
                                              //                         .w500),
                                              //       )
                                              //     : const SizedBox.shrink(),
                                              // 5.ph,
                                              BlocListener<PickDropAddressCubit,
                                                  PickDropAddressState>(
                                                listener:
                                                    (context, suceesState) {
                                                  if (suceesState
                                                          .addAddressSucess ==
                                                      true) {
                                                    context
                                                        .read<
                                                            PickDropAddressCubit>()
                                                        .setAddressSet(false);
                                                    // context
                                                    //     .read<
                                                    //         PickDropAddressCubit>()
                                                    //     .setSelectedType(
                                                    //         'Home');
                                                    Navigator.pop(context);
                                                    Navigator.pop(context);
                                                  }
                                                },
                                                child: BlocBuilder<
                                                    PickDropAddressCubit,
                                                    PickDropAddressState>(
                                                  builder: (context,
                                                      pickDropAddressState) {
                                                    return BlocConsumer<
                                                        PickDropConfirmRideCubit,
                                                        PickDropConfirmRideState>(
                                                      listener: (context,
                                                          pickDropConfirmRideState) {
                                                        if (pickDropConfirmRideState
                                                                .changeSuccess ==
                                                            true) {
                                                          print('Hello Suc');

                                                          Navigator.pop(
                                                              context);
                                                          print(pickDropConfirmRideState
                                                              .newFareModel!
                                                              .serviceStatus);
                                                          if (pickDropConfirmRideState
                                                                  .newFareModel!
                                                                  .serviceStatus ==
                                                              'notavailble') {
                                                            showModalBottomSheet<
                                                                void>(
                                                              context: context,
                                                              builder:
                                                                  (BuildContext
                                                                      context) {
                                                                return NoTripsWidget(
                                                                    message: pickDropConfirmRideState
                                                                        .newFareModel!
                                                                        .message);
                                                              },
                                                            );
                                                          } else {
                                                            showDialog(
                                                                barrierDismissible:
                                                                    false,
                                                                context:
                                                                    context,
                                                                builder:
                                                                    (BuildContext
                                                                        context) {
                                                                  return ChangeDropUpdateLocation(
                                                                      onback:
                                                                          () {
                                                                    Navigator.pop(
                                                                        context);
                                                                  });
                                                                });
                                                          }
                                                        }
                                                      },
                                                      builder: (context,
                                                          pickDropConfirmRideState) {
                                                        return ThemeElevatedButton(
                                                          key: const Key(
                                                              "saveaddresspick"),
                                                          buttonName:
                                                              "CONTINUE",
                                                          backgroundColor:
                                                              Colors.black,
                                                          textFontSize: 16,
                                                          showLoadingSpinner:
                                                              pickDropConfirmRideState
                                                                  .changeLoading,
                                                          onPressed:
                                                              pickDropConfirmRideState
                                                                      .changeLoading
                                                                  ? () {}
                                                                  : () {
                                                                      context
                                                                          .read<
                                                                              PickDropAddressCubit>()
                                                                          .setAddressSet(
                                                                              true);
                                                                      if (formkey
                                                                          .currentState!
                                                                          .validate()) {
                                                                        print(
                                                                            'HHHHHH');
                                                                        ChangedAddressDataModel changeDataModel = ChangedAddressDataModel(
                                                                            address:
                                                                                locationController.text,
                                                                            lat: googleMapLocation.latitude,
                                                                            lng: googleMapLocation.longitude,
                                                                            name: personNameController.text,
                                                                            number: personNumberController.text);

                                                                        print(widget
                                                                            .rideId);
                                                                        print(
                                                                            '************Start call');
                                                                        context.read<PickDropConfirmRideCubit>().setFinalDropLocation(
                                                                            context:
                                                                                context,
                                                                            rideId:
                                                                                widget.rideId,
                                                                            changedAddressDataModel: changeDataModel);
                                                                      }
                                                                    },
                                                        );
                                                      },
                                                    );
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
