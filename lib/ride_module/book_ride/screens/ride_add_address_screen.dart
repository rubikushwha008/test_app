import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:info_popup/info_popup.dart';
import 'package:willcartfood/location/logic/asset_marker_creator/asset_marker_creator_cubit.dart';
import 'package:willcartfood/location/logic/current_location_lat_long/current_location_lat_long_cubit.dart';
import 'package:willcartfood/location/models/location_address_with_latlong.dart';
import 'package:willcartfood/location/repository/location_repository.dart';
import 'package:willcartfood/location/screens/search_placess_screen.dart';
import 'package:willcartfood/location/widgets/address_type_buttons.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/featch_profile_data_cubit.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/default_location.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';
import 'package:willcartfood/widgets/theme_text_field.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';
import 'package:flutter/services.dart' show rootBundle;

import '../cubit/ride_address_list_cubit.dart';

class RideAddAddressScreen extends StatefulWidget {
  final String type;
  final String? id;
  const RideAddAddressScreen({super.key, required this.type, this.id});

  @override
  State<RideAddAddressScreen> createState() => _RideAddAddressScreenState();
}

class _RideAddAddressScreenState extends State<RideAddAddressScreen> {
  TextEditingController locationController = TextEditingController();
  TextEditingController houseNumberController = TextEditingController();
  TextEditingController landMarkController = TextEditingController();
  TextEditingController howToReachController = TextEditingController();
  TextEditingController personNumberController = TextEditingController();
  TextEditingController personNameController = TextEditingController();
  TextEditingController otherController = TextEditingController();
  final assetMarkerCreatorCubit = AssetMarkerCreatorCubit();
  LatLng googleMapLocation = defaultLocation;
  dynamic cameraLat;
  dynamic cameralng;
  GoogleMapController? mapController;
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  bool isLoad = false;
  String selectedType = "Home";
  LocationAddressWithLatLngNew? userSelectedLocation;

  @override
  void initState() {
    // TODO: implement initState
    googleMapLocation = defaultLocation;
    setState(() {
      selectedType = widget.type;
    });

    context.read<RideAddressListCubit>().setAddressSet(false);
    _featchCurrentLocation();
    getProfile();
    super.initState();
  }

  getProfile() async {
    final profileDataCubit = context.read<FeatchProfileDataCubit>();
    await profileDataCubit.featchProfileDataNew();
    final profileData = profileDataCubit.state;
    if (profileData != null) {
      if (mounted) {
        setState(() {
          personNameController.text =
              profileData.profileDataModel.customerName ?? '';
          personNumberController.text =
              profileData.profileDataModel.mobile ?? '';
        });
      }
    }
  }

  @override
  void dispose() {
    super.dispose();
    locationController.dispose();
    houseNumberController.dispose();
    landMarkController.dispose();
    howToReachController.dispose();
    personNameController.dispose();
    personNumberController.dispose();
    otherController.dispose();
  }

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

      locationController.text = location.address;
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
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoad = false;
        });
      }
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: isLoad == false ? true : false,
      child: BlocBuilder<RideAddressListCubit, RideAddressListState>(
        builder: (context, addAddressState) {
          return Scaffold(
            backgroundColor: ApplicationColours.whiteColor,
            resizeToAvoidBottomInset: true,
            appBar: AppBar(
                backgroundColor: ApplicationColours.whiteColor,
                elevation: 0,
                leading: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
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
                        color: ApplicationColours.blackColor,
                      ),
                    ),
                  ),
                ),
                titleSpacing: 0,
                title: const CommonProximaNovaTextWidget(
                  text: 'Add New Address',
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
                      hint: "Search here",
                      hintStyle: const TextStyle(
                        fontSize: 15,
                      ),
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Color.fromRGBO(193, 193, 194, 1),
                      ),
                      onTap: () async {
                        await Navigator.of(context)
                            .push(MaterialPageRoute(
                          builder: (context) => SearchLocationPlacessScreen(
                            extra: context.read<CurrentLocationServiceCubit>(),
                          ),
                        ))
                            .then((selectedLocaton) {
                          if (selectedLocaton != null) {
                            locationController.text = selectedLocaton.address;
                            _setLocation(selectedLocaton);
                            mapController?.animateCamera(
                                CameraUpdate.newCameraPosition(CameraPosition(
                                    target: LatLng(
                                      selectedLocaton.latitude,
                                      selectedLocaton.longitude,
                                    ),
                                    zoom: 16)));
                          }
                        });
                      },
                      suffixIcon: locationController.text.isEmpty
                          ? GestureDetector(
                              onTap: () {
                                _featchCurrentLocation();
                                // context
                                //     .read<CurrentLocationServiceCubit>()
                                //     .locationFetchByDeviceGPS();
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
                              googleMapLocation.latitude != 0.0
                                  ? GoogleMap(
                                      onMapCreated: (controller) async {
                                        if (mounted) {
                                          setState(() {
                                            mapController = controller;
                                          });
                                          // String mapStyle = await rootBundle
                                          //     .loadString('assets/map_style.json');
                                          // mapController!.setMapStyle(mapStyle);
                                        }
                                      },
                                      onCameraMove:
                                          (CameraPosition cameraPosition) {
                                        if (mounted) {
                                          setState(() {
                                            cameraLat = cameraPosition
                                                .target.latitude
                                                .toString();
                                            cameralng = cameraPosition
                                                .target.longitude
                                                .toString();
                                          });
                                        }
                                      },
                                      onCameraIdle: () {
                                        if (cameraLat != null ||
                                            cameralng != null) {
                                          _updateLocationTap(LatLng(
                                              double.parse(cameraLat),
                                              double.parse(cameralng)));
                                        }
                                      },
                                      scrollGesturesEnabled: true,
                                      mapType: MapType.normal,
                                      zoomControlsEnabled: false,
                                      initialCameraPosition: CameraPosition(
                                        target: LatLng(
                                          googleMapLocation.latitude,
                                          googleMapLocation.longitude,
                                        ),
                                        zoom: 16, //zoom
                                      ),
                                    )
                                  : ThemeSpinner(),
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
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  GestureDetector(
                                    onTap: () async {
                                      final location =
                                          await LocationServiceRepository()
                                              .fetchAddressByGPSPosition();
                                      mapController?.animateCamera(
                                          CameraUpdate.newCameraPosition(
                                              CameraPosition(
                                                  target: LatLng(
                                                    location.latitude,
                                                    location.longitude,
                                                  ),
                                                  zoom: 16)));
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
                                                    fontFamily: ApplicationFont
                                                        .proximaNovaFontFamily,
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
                                            isLoad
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
                                                addAddressState
                                                            .isAddressVisible ==
                                                        false
                                                    ? const SizedBox.shrink()
                                                    : InkWell(
                                                        onTap: () {
                                                          context
                                                              .read<
                                                                  RideAddressListCubit>()
                                                              .setAddressSet(
                                                                  false);
                                                          // setAddressSet
                                                        },
                                                        child: const Icon(
                                                            Icons.close,
                                                            color: Colors.red),
                                                      ),
                                              ],
                                            ),
                                            CommonProximaNovaTextWidget(
                                              text: locationController.text,
                                              color:
                                                  ApplicationColours.blackColor,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                            ),
                                            5.ph,
                                            Visibility(
                                              visible: addAddressState
                                                  .isAddressVisible!,
                                              child: Column(
                                                children: [
                                                  ThemeTextFormField(
                                                    controller:
                                                        houseNumberController,
                                                    hint: 'House No(Optional)',
                                                    hintStyle: const TextStyle(
                                                        fontFamily: ApplicationFont
                                                            .proximaNovaFontFamily,
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                    inputFormatters: [
                                                      FilteringTextInputFormatter
                                                          .allow(
                                                        RegExp(
                                                            r'[a-zA-Z0-9/.\-, ]'),
                                                      ),
                                                    ],
                                                    keyboardType:
                                                        TextInputType.name,
                                                    textInputAction:
                                                        TextInputAction.next,
                                                    autofillHints: const [
                                                      AutofillHints.name
                                                    ],
                                                    style: const TextStyle(
                                                        fontSize: 14,
                                                        fontFamily: ApplicationFont
                                                            .proximaNovaFontFamily,
                                                        color:
                                                            ApplicationColours
                                                                .blackColor),
                                                  ),
                                                  5.ph,
                                                  ThemeTextFormField(
                                                    controller:
                                                        landMarkController,
                                                    hint: 'Landmark(Optional)',
                                                    hintStyle: const TextStyle(
                                                        fontFamily: ApplicationFont
                                                            .proximaNovaFontFamily,
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                    inputFormatters: [
                                                      FilteringTextInputFormatter
                                                          .allow(
                                                        RegExp(
                                                            '[a-z,A-Z,/,.,-,0-9,@,*, ]'),
                                                      ),
                                                    ],
                                                    keyboardType:
                                                        TextInputType.name,
                                                    textInputAction:
                                                        TextInputAction.next,
                                                    autofillHints: const [
                                                      AutofillHints.name
                                                    ],
                                                    style: const TextStyle(
                                                        fontSize: 14,
                                                        fontFamily: ApplicationFont
                                                            .proximaNovaFontFamily,
                                                        color:
                                                            ApplicationColours
                                                                .blackColor),
                                                  ),
                                                  5.ph,
                                                  ThemeTextFormField(
                                                    controller:
                                                        howToReachController,
                                                    hint:
                                                        'How to reach(Optional)',
                                                    hintStyle: const TextStyle(
                                                        fontFamily: ApplicationFont
                                                            .proximaNovaFontFamily,
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  5.ph,
                                                  ThemeTextFormField(
                                                    controller:
                                                        personNameController,
                                                    hint: 'Person Name',
                                                    hintStyle: const TextStyle(
                                                        fontFamily: ApplicationFont
                                                            .proximaNovaFontFamily,
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  5.ph,
                                                  ThemeTextFormField(
                                                    controller:
                                                        personNumberController,
                                                    keyboardType:
                                                        TextInputType.number,
                                                    hint:
                                                        'Person Mobile Number',
                                                    hintStyle: const TextStyle(
                                                        fontFamily: ApplicationFont
                                                            .proximaNovaFontFamily,
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500),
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
                                                  ),
                                                  5.ph,
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child:
                                                            AddressTypeButtons(
                                                          image:
                                                              'assets/images/home.png',
                                                          type: 'Home',
                                                          isSelected:
                                                              selectedType ==
                                                                  'Home',
                                                          onTapType: () {
                                                            setState(() {
                                                              selectedType =
                                                                  'Home';
                                                            });
                                                          },
                                                        ),
                                                      ),
                                                      5.pw,
                                                      Expanded(
                                                        child:
                                                            AddressTypeButtons(
                                                          image:
                                                              'assets/images/workplace.png',
                                                          type: 'Work',
                                                          isSelected:
                                                              selectedType ==
                                                                  'Work',
                                                          onTapType: () {
                                                            setState(() {
                                                              selectedType =
                                                                  'Work';
                                                            });
                                                          },
                                                        ),
                                                      ),
                                                      5.pw,
                                                      Expanded(
                                                        child:
                                                            AddressTypeButtons(
                                                          image:
                                                              'assets/images/otheraddress.png',
                                                          type: 'Other',
                                                          isSelected:
                                                              selectedType ==
                                                                  'Other',
                                                          onTapType: () {
                                                            setState(() {
                                                              selectedType =
                                                                  'Other';
                                                            });
                                                          },
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  selectedType == 'Other'
                                                      ? 5.ph
                                                      : 0.ph,
                                                  selectedType == 'Other'
                                                      ? ThemeTextFormField(
                                                          controller:
                                                              otherController,
                                                          hint: 'Other',
                                                          hintStyle: const TextStyle(
                                                              fontFamily:
                                                                  ApplicationFont
                                                                      .proximaNovaFontFamily,
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                        )
                                                      : const SizedBox.shrink(),
                                                ],
                                              ),
                                            ),
                                            5.ph,
                                            addAddressState.addAddressLoading ==
                                                    true
                                                ? const ThemeLoadingButton()
                                                : ThemeElevatedButton(
                                                    key: const Key(
                                                        "saveaddress"),
                                                    buttonName: "CONTINUE",
                                                    backgroundColor:
                                                        Colors.black,
                                                    textFontSize: 16,
                                                    onPressed: isLoad == false
                                                        ? () {
                                                            print(widget.type);
                                                            if (widget.type !=
                                                                "Map") {
                                                              context
                                                                  .read<
                                                                      RideAddressListCubit>()
                                                                  .setAddressSet(
                                                                      true);
                                                            } else {
                                                              LocationAddressWithLatLngNew
                                                                  location =
                                                                  LocationAddressWithLatLngNew(
                                                                      address: locationController
                                                                          .text,
                                                                      latitude:
                                                                          googleMapLocation
                                                                              .latitude,
                                                                      longitude:
                                                                          googleMapLocation
                                                                              .longitude);
                                                              Navigator.of(
                                                                      context)
                                                                  .pop(
                                                                      location);
                                                            }

                                                            if (addAddressState
                                                                .isAddressVisible!) {
                                                              BlocProvider.of<RideAddressListCubit>(context).addRideAddress(
                                                                  selectedType,
                                                                  locationController
                                                                      .text,
                                                                  houseNumberController
                                                                      .text,
                                                                  landMarkController
                                                                      .text,
                                                                  howToReachController
                                                                      .text,
                                                                  personNumberController
                                                                      .text,
                                                                  personNameController
                                                                      .text,
                                                                  otherController
                                                                      .text,
                                                                  googleMapLocation
                                                                      .latitude,
                                                                  googleMapLocation
                                                                      .longitude,
                                                                  widget.id);
                                                              Navigator.pop(
                                                                  context);
                                                            }
                                                          }
                                                        : null,
                                                  )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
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
      ),
    );
  }
}
