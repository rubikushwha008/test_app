import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:willcartfood/location/widgets/location_search_widget.dart';
import 'package:willcartfood/ride_module/book_ride/widgets/search_text_widget.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/dotted_line_widget.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

import '../../../pick_drop_home/pick_and_drop_enter_details/wedgets/dotted_line.dart';
import '../../ride_map/cubit/ride_map_cubit.dart';
import '../../ride_map/screens/ride_map_screen.dart';
import '../../ride_map/widgets/no_trips_widget.dart';
import '../cubit/location_by_prediction_cubit.dart';
import '../cubit/ride_address_list_cubit.dart';
import '../cubit/select_ride_address_cubit.dart';
import '../model/location_by_prediction_model.dart';
import '../repository/location_by_prediction_repository.dart';
import '../widgets/ride_address_widget.dart';
import 'ride_add_address_screen.dart';

class BookRideScreen extends StatefulWidget {
  const BookRideScreen({super.key});

  static const routeName = 'bookRideScreen';

  @override
  State<BookRideScreen> createState() => _BookRideScreenState();
}

class _BookRideScreenState extends State<BookRideScreen> {
  final pickFocusNode = FocusNode();
  final dropFocusNode = FocusNode();
  ScrollController controller = ScrollController();
  double? lat;
  double? lng;

  // List<Map<String, dynamic>> textFieldData = [];
  bool isNavigating = false;

  @override
  void initState() {
    // TODO: implement initState

    context.read<SelectRideAddressCubit>().setHome();
    context.read<SelectRideAddressCubit>().clearController();
    context.read<LocationByPredictionCubit>().emptySuggestion();
    context.read<SelectRideAddressCubit>().resetState();
    context.read<SelectRideAddressCubit>().getLocation();
    context
        .read<RideAddressListCubit>()
        .fetchRideAddressList(showLoading: true);

    context.read<RideMapCubit>().initialState();
    dropFocusNode.requestFocus();
    context.read<RideAddressListCubit>().fetchSavedRides(type: "cab");

    super.initState();
  }

  @override
  void dispose() {
    pickFocusNode.dispose();
    dropFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RideMapCubit, RideMapState>(
      listener: (context, rideMapState) {
        // TODO: implement listener
        print(rideMapState.isLoading);
        if (!isNavigating && rideMapState.hitRideProceedSucess == true) {
          if (mounted) {
            setState(() {
              isNavigating = true;
            }); // Set flag to true before navigation
          }
          if (rideMapState.rideMapTrips!.errCode == 'invalid') {
            // Show modal

            showModalBottomSheet<void>(
              context: context,
              builder: (BuildContext context) {
                return NoTripsWidget(
                    message: rideMapState.rideMapTrips!.message);
              },
            ).then((_) {
              if (mounted) {
                setState(() {
                  isNavigating = false;
                });
              }
            });
          } else {
            print(rideMapState.rideMapTrips!.errCode);
            print("latlat$lat");
            print("lng$lng");
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => RideMapScreen(
                          lat: lat,
                          lng: lng,
                        ))).then((_) {
              // Reset flag when navigation is complete
              if (mounted) {
                setState(() {
                  isNavigating = false;
                });
              }
            });
          }
        }
      },
      builder: (context, rideMapState) {
        return BlocBuilder<SelectRideAddressCubit, SelectRideAddressState>(
          builder: (context, selectAddressState) {
            return Scaffold(
              backgroundColor: Colors.white,
              appBar: AppBar(
                  titleSpacing: 0,
                  backgroundColor: ApplicationColours.backgroundColor,
                  elevation: 0,
                  automaticallyImplyLeading: false,
                  leading: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 12),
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
                    'Book Ride',
                    style: TextStyle(
                      color: ApplicationColours.darkColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  )),
              body: SingleChildScrollView(
                controller: controller,
                child: BlocBuilder<LocationByPredictionCubit,
                    LocationByPredictionState>(
                  builder: (context, state) {
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8, right: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                          'assets/pick_and_drop/svg_data/pickL.svg',
                                          height: 20,
                                          width: 20),
                                      if (selectAddressState
                                          .textFieldData!.isEmpty)
                                        SizedBox(
                                          height: 70,
                                          width: 1,
                                          child: CustomPaint(
                                              size: const Size(
                                                  1, double.infinity),
                                              painter:
                                                  DashedLineVerticalPainter()),
                                        ),
                                      if (selectAddressState
                                          .textFieldData!.isEmpty)
                                        SvgPicture.asset(
                                            'assets/pick_and_drop/svg_data/dropL.svg',
                                            height: 20,
                                            width: 20),
                                      ...selectAddressState.textFieldData!
                                          .asMap()
                                          .entries
                                          .map((entry) {
                                        return Column(
                                          children: [
                                            SizedBox(
                                              height: 70,
                                              width: 1,
                                              child: CustomPaint(
                                                  size: const Size(
                                                      1, double.infinity),
                                                  painter:
                                                      DashedLineVerticalPainter()),
                                            ),
                                            selectAddressState.textFieldData!
                                                            .length -
                                                        1 ==
                                                    entry.key
                                                ? SvgPicture.asset(
                                                    'assets/pick_and_drop/svg_data/dropL.svg',
                                                    height: 20,
                                                    width: 20)
                                                : Container(
                                                    decoration:
                                                        const BoxDecoration(
                                                            color:
                                                                Colors.black),
                                                    child: Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 3.0,
                                                          horizontal: 5.0),
                                                      child: Text(
                                                        (entry.key + 1)
                                                            .toString(),
                                                        style: const TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 10),
                                                      ),
                                                    ))
                                          ],
                                        );
                                      }),
                                    ],
                                  ),
                                ),
                                5.pw,
                                Expanded(
                                  flex: 10,
                                  child: Column(
                                    children: [
                                      Column(
                                        children: [
                                          SearchTextField(
                                            focusNode: pickFocusNode,
                                            dataLoading: selectAddressState
                                                    .pickController.text
                                                    .trim()
                                                    .isEmpty
                                                ? false
                                                : state.isLoading,
                                            hint: "Enter Pickup Location",
                                            onQuery: (query) {
                                              if (query.isEmpty) {
                                                context
                                                    .read<
                                                        LocationByPredictionCubit>()
                                                    .showBlankScreen();
                                              } else {
                                                context
                                                    .read<
                                                        LocationByPredictionCubit>()
                                                    .getRideAddressSuggestions(
                                                        query);
                                              }
                                            },
                                            controller: selectAddressState
                                                .pickController,
                                          ),
                                          if (selectAddressState
                                              .textFieldData!.isEmpty)
                                            15.ph,
                                          if (selectAddressState
                                              .textFieldData!.isEmpty)
                                            Container(
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          4.0),
                                                  border: Border.all(
                                                      color: const Color(
                                                          0xffE8E8E8))),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  // Text(dropFocusNode.hasFocus
                                                  //     .toString()),
                                                  SearchTextField(
                                                    dataLoading:
                                                        selectAddressState
                                                                .dropController
                                                                .text
                                                                .trim()
                                                                .isEmpty
                                                            ? false
                                                            : state.isLoading,
                                                    focusNode: dropFocusNode,
                                                    hint:
                                                        "Enter Dropping Location",
                                                    onQuery: (query) {
                                                      print(query);
                                                      if (query.isEmpty) {
                                                        context
                                                            .read<
                                                                LocationByPredictionCubit>()
                                                            .showBlankScreen();
                                                      } else {
                                                        context
                                                            .read<
                                                                LocationByPredictionCubit>()
                                                            .getRideAddressSuggestions(
                                                                query);
                                                      }
                                                    },
                                                    controller:
                                                        selectAddressState
                                                            .dropController,
                                                    // onAddButton: () {
                                                    //   context
                                                    //       .read<
                                                    //           SelectRideAddressCubit>()
                                                    //       .addTextField();
                                                    // }
                                                  ),
                                                  if (selectAddressState
                                                      .textFieldData!.isEmpty)
                                                    CustomPaint(
                                                      painter:
                                                          DottedLinePainter(),
                                                      child: const SizedBox(
                                                        width: double.infinity,
                                                        height: 1,
                                                      ),
                                                    ),
                                                  if (selectAddressState
                                                      .textFieldData!.isEmpty)
                                                    SizedBox(
                                                      height: 25,
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .end,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        children: [
                                                          InkWell(
                                                            onTap: () {
                                                              context
                                                                  .read<
                                                                      SelectRideAddressCubit>()
                                                                  .addTextField();
                                                            },
                                                            child:
                                                                const CommonProximaNovaTextWidget(
                                                              text: ' +   ',
                                                              fontSize: 20,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w800,
                                                              color:
                                                                  ApplicationColours
                                                                      .blackColor,
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                    )
                                                ],
                                              ),
                                            ),
                                          ...selectAddressState.textFieldData!
                                              .asMap()
                                              .entries
                                              .map((entry) {
                                            int index = entry.key;
                                            TextEditingController controller =
                                                entry.value['controller'];
                                            FocusNode focusNode =
                                                entry.value['focusNode'];
                                            String hint = selectAddressState
                                                        .textFieldData!
                                                        .length ==
                                                    index + 1
                                                ? "Enter Dropping Location"
                                                : entry.value['hint'];
                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 15),
                                              child: GestureDetector(
                                                onTap: () {
                                                  setState(() {
                                                    focusNode = entry
                                                        .value['focusNode'];
                                                  });
                                                },
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4.0),
                                                      border: Border.all(
                                                          color: const Color(
                                                              0xffE8E8E8))),
                                                  child: Column(
                                                    children: [
                                                      SearchTextField(
                                                        controller: controller,
                                                        focusNode: focusNode,
                                                        hint: hint,
                                                        // onRemoveButton: () {
                                                        //   context
                                                        //       .read<
                                                        //           SelectRideAddressCubit>()
                                                        //       .removeTextField(
                                                        //           index,
                                                        //           'stop$index');
                                                        // },
                                                        dataLoading: controller
                                                                .text
                                                                .trim()
                                                                .isEmpty
                                                            ? false
                                                            : state.isLoading,
                                                        onQuery: (query) {
                                                          if (query.isEmpty) {
                                                            context
                                                                .read<
                                                                    LocationByPredictionCubit>()
                                                                .showBlankScreen();
                                                          } else {
                                                            context
                                                                .read<
                                                                    LocationByPredictionCubit>()
                                                                .getRideAddressSuggestions(
                                                                    query);
                                                          }
                                                        },
                                                      ),
                                                      CustomPaint(
                                                        painter:
                                                            DottedLinePainter(),
                                                        child: const SizedBox(
                                                          width:
                                                              double.infinity,
                                                          height: 1,
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height: 25,
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .end,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: [
                                                            if (index != 0)
                                                              GestureDetector(
                                                                onTap: () {
                                                                  context
                                                                      .read<
                                                                          SelectRideAddressCubit>()
                                                                      .removeTextField(
                                                                          index,
                                                                          hint);
                                                                },
                                                                child:
                                                                    const CommonProximaNovaTextWidget(
                                                                  text:
                                                                      ' Remove   ',
                                                                  fontSize: 10,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w800,
                                                                  color: Colors
                                                                      .red,
                                                                ),
                                                              ),
                                                            if (index < 4)
                                                              if (selectAddressState
                                                                          .textFieldData!
                                                                          .length -
                                                                      1 ==
                                                                  index)
                                                                InkWell(
                                                                  onTap: () {
                                                                    // ignore: unrelated_type_equality_checks

                                                                    if (controller
                                                                            .text !=
                                                                        '') {
                                                                      context
                                                                          .read<
                                                                              SelectRideAddressCubit>()
                                                                          .addTextField();
                                                                    } else {
                                                                      ThemeToast.errorToast(selectAddressState.textFieldData!.length ==
                                                                              index + 1
                                                                          ? "Please add drop address"
                                                                          : "Please add stop${index + 1} address");
                                                                    }
                                                                  },
                                                                  child:
                                                                      const CommonProximaNovaTextWidget(
                                                                    text:
                                                                        ' +   ',
                                                                    fontSize:
                                                                        20,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w800,
                                                                    color: ApplicationColours
                                                                        .blackColor,
                                                                  ),
                                                                )
                                                          ],
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            );
                                          }),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                5.pw,
                                // InkWell(
                                //   onTap: () {
                                //     context
                                //         .read<SelectRideAddressCubit>()
                                //         .addTextField();
                                //   },
                                //   child: Container(
                                //       decoration: const BoxDecoration(
                                //           color: ApplicationColours.shadowColor,
                                //           shape: BoxShape.circle),
                                //       child: const Padding(
                                //         padding: EdgeInsets.all(8.0),
                                //         child: Icon(
                                //           Icons.add,
                                //           size: 14,
                                //         ),
                                //       )),
                                // ),
                              ],
                            ),
                          ),
                        ),
                        // Text(state.addressSugegstions.length.toString()),

                        GestureDetector(
                          onTap: () async {
                            var type = '';
                            if (pickFocusNode.hasFocus == true) {
                              type = 'Enter Pickup Location';
                            } else if (selectAddressState
                                .textFieldData!.isEmpty) {
                              if (dropFocusNode.hasFocus) {
                                type = 'Enter Dropping Location';
                              }
                            } else {
                              for (var i = 0;
                                  i < selectAddressState.textFieldData!.length;
                                  i++) {
                                FocusNode focusNodeToSelect = selectAddressState
                                    .textFieldData![i]['focusNode'];
                                if (focusNodeToSelect.hasFocus) {
                                  type = selectAddressState.textFieldData![i]
                                      ['hint'];
                                }
                              }
                            }
                            print("pic ${type}");

                            await Navigator.of(context)
                                .push(MaterialPageRoute(
                                    builder: (context) =>
                                        const RideAddAddressScreen(
                                            type: 'Map')))
                                .then((selectedLocaton) {
                              print("picafter ${type}");
                              if (selectedLocaton != null) {
                                SearchAddressDataModel addressData =
                                    SearchAddressDataModel(
                                        lat: double.parse(selectedLocaton
                                            .latitude
                                            .toString()),
                                        lng: double.parse(selectedLocaton
                                            .longitude
                                            .toString()),
                                        address: selectedLocaton.address);
                                if (type == 'Enter Pickup Location') {
                                  context
                                      .read<SelectRideAddressCubit>()
                                      .setPickUpLocation(data: addressData);
                                } else if (type == 'Enter Dropping Location') {
                                  if (selectAddressState
                                      .textFieldData!.isEmpty) {
                                    context
                                        .read<SelectRideAddressCubit>()
                                        .setDropLocation(
                                            data: addressData, type: '');
                                  } else {
                                    print(selectAddressState
                                        .textFieldData!.length);
                                    for (var i = 0;
                                        i <
                                            selectAddressState
                                                .textFieldData!.length;
                                        i++) {
                                      print(
                                          'FocusNode $i has focus: ${selectAddressState.textFieldData![i]['hint']}');
                                      if (selectAddressState.textFieldData![i]
                                              ['hint'] ==
                                          type) {
                                        context
                                            .read<SelectRideAddressCubit>()
                                            .setDropLocation(
                                                data: addressData,
                                                type: 'stop$i');
                                      }
                                    }
                                  }
                                } else {
                                  print(
                                      selectAddressState.textFieldData!.length);
                                  for (var i = 0;
                                      i <
                                          selectAddressState
                                              .textFieldData!.length;
                                      i++) {
                                    print(
                                        'FocusNode $i has focus: ${selectAddressState.textFieldData![i]['hint']}');
                                    if (selectAddressState.textFieldData![i]
                                            ['hint'] ==
                                        type) {
                                      context
                                          .read<SelectRideAddressCubit>()
                                          .setDropLocation(
                                              data: addressData,
                                              type: 'stop$i');
                                    }
                                  }
                                }
                                controller.animateTo(
                                  controller.position.minScrollExtent,
                                  duration: const Duration(milliseconds: 500),
                                  // Specify the duration of the animation
                                  curve: Curves.easeInOut,
                                );
                              }
                            });
                          },
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey),
                                    borderRadius: BorderRadius.circular(5)),
                                child: const Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: CommonProximaNovaTextWidget(
                                    textAlign: TextAlign.start,
                                    text: "Set from map",
                                    fontSize: 14,
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const Divider(),
                        (state.addressSugegstions.isEmpty)
                            ? GetRideAddressWidget(
                                controller: controller,
                                pickFocusNode: pickFocusNode,
                                dropFocusNode: dropFocusNode,
                                textFieldData:
                                    selectAddressState.textFieldData!)
                            : const SizedBox.shrink(),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: state.showBlankScreen
                              ? const SizedBox.shrink()
                              : (state.addressSugegstions.isEmpty)
                                  ? const SizedBox.shrink()
                                  : Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          "SEARCH RESULT",
                                          style: TextStyle(
                                            color: Color(0xff4d4d4d),
                                            fontSize: 14,
                                          ),
                                        ),
                                        ListView.builder(
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          padding: EdgeInsets.zero,
                                          itemCount:
                                              state.addressSugegstions.length,
                                          itemBuilder: (context, index) {
                                            final address =
                                                state.addressSugegstions[index];
                                            return address.addressData.address
                                                    .isNotEmpty
                                                ? Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        vertical: 10),
                                                    child: GestureDetector(
                                                      onTap: () async {
                                                        var addressData =
                                                            await LocationByPredictionRepository()
                                                                .fetchLocationByPlaceId(
                                                                    address
                                                                        .placeId,
                                                                    address
                                                                        .description);
                                                        if (pickFocusNode
                                                            .hasFocus) {
                                                          context
                                                              .read<
                                                                  SelectRideAddressCubit>()
                                                              .setPickUpLocation(
                                                                  data:
                                                                      addressData);
                                                        } else if (dropFocusNode
                                                            .hasFocus) {
                                                          context
                                                              .read<
                                                                  SelectRideAddressCubit>()
                                                              .setDropLocation(
                                                                  data:
                                                                      addressData,
                                                                  type: '');
                                                        } else {
                                                          for (var i = 0;
                                                              i <
                                                                  selectAddressState
                                                                      .textFieldData!
                                                                      .length;
                                                              i++) {
                                                            FocusNode
                                                                focusNodeToSelect =
                                                                selectAddressState
                                                                        .textFieldData![i]
                                                                    [
                                                                    'focusNode'];
                                                            if (focusNodeToSelect
                                                                .hasFocus) {
                                                              context
                                                                  .read<
                                                                      SelectRideAddressCubit>()
                                                                  .setDropLocation(
                                                                      data:
                                                                          addressData,
                                                                      type:
                                                                          'stop$i');
                                                            }
                                                          }
                                                        }
                                                        context
                                                            .read<
                                                                LocationByPredictionCubit>()
                                                            .emptySuggestion();
                                                      },
                                                      child: AbsorbPointer(
                                                        child: LocationListTile(
                                                          title: address.title
                                                              .toString(),
                                                          location: address
                                                              .addressData
                                                              .address,
                                                        ),
                                                      ),
                                                    ),
                                                  )
                                                : const SizedBox.shrink();
                                          },
                                        ),
                                      ],
                                    ),
                        ),
                        70.ph,
                      ],
                    );
                  },
                ),
              ),
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerDocked,
              floatingActionButton: Padding(
                padding: const EdgeInsets.all(8.0),
                child: rideMapState.hitRideProceedLoad == false
                    ? ThemeElevatedButton(
                        buttonName: "Confirm Request",
                        onPressed: () {
                          if (selectAddressState.pickupSelectAddress!.lat ==
                              0.0) {
                            ThemeToast.errorToast('Select pickup location');
                          } else if (selectAddressState
                              .textFieldData!.isEmpty) {
                            print(selectAddressState.dropSelectAddress!.lat);
                            print(selectAddressState.drop1SelectAddress!.lat);
                            if (selectAddressState.dropSelectAddress!.lat ==
                                0.0) {
                              ThemeToast.errorToast('Select drop location');
                            } else {
                              FocusManager.instance.primaryFocus?.unfocus();
                              print(
                                  "ifffff${selectAddressState.pickupSelectAddress?.lat}");
                              lat = selectAddressState.pickupSelectAddress?.lat;
                              lng = selectAddressState.pickupSelectAddress?.lng;
                              context.read<RideMapCubit>().fetchRideMapTrips(
                                  selectRideAddressState: selectAddressState);
                            }
                          } else if (selectAddressState
                              .textFieldData!.isNotEmpty) {
                            if (selectAddressState.textFieldData!.length == 1) {
                              print(selectAddressState.dropSelectAddress!.lat);
                              print(selectAddressState.drop1SelectAddress!.lat);
                              if (selectAddressState.drop1SelectAddress!.lat ==
                                  0.0) {
                                ThemeToast.errorToast('Select drop location');
                              } else {
                                print(
                                    "efff${selectAddressState.pickupSelectAddress?.lat}");
                                print("navigatingggg");
                                lat =
                                    selectAddressState.pickupSelectAddress?.lat;
                                lng =
                                    selectAddressState.pickupSelectAddress?.lng;
                                FocusManager.instance.primaryFocus?.unfocus();
                                context.read<RideMapCubit>().fetchRideMapTrips(
                                    selectRideAddressState: selectAddressState);
                              }
                            }
                            if (selectAddressState.textFieldData!.length == 2) {
                              print(selectAddressState.drop2SelectAddress!.lat);
                              print(selectAddressState.drop1SelectAddress!.lat);
                              if (selectAddressState.drop1SelectAddress!.lat ==
                                  0.0) {
                                ThemeToast.errorToast('Select stop 1 location');
                              } else if (selectAddressState
                                      .drop2SelectAddress!.lat ==
                                  0.0) {
                                ThemeToast.errorToast('Select drop location');
                              } else {
                                FocusManager.instance.primaryFocus?.unfocus();
                                context.read<RideMapCubit>().fetchRideMapTrips(
                                    selectRideAddressState: selectAddressState);
                              }
                            }
                            if (selectAddressState.textFieldData!.length == 3) {
                              if (selectAddressState.drop1SelectAddress!.lat ==
                                  0.0) {
                                ThemeToast.errorToast('Select stop 1 location');
                              } else if (selectAddressState
                                      .drop2SelectAddress!.lat ==
                                  0.0) {
                                ThemeToast.errorToast('Select stop 2 location');
                              } else if (selectAddressState
                                      .drop3SelectAddress!.lat ==
                                  0.0) {
                                ThemeToast.errorToast('Select drop location');
                              } else {
                                FocusManager.instance.primaryFocus?.unfocus();
                                context.read<RideMapCubit>().fetchRideMapTrips(
                                    selectRideAddressState: selectAddressState);
                              }
                            }
                            if (selectAddressState.textFieldData!.length == 4) {
                              if (selectAddressState.drop1SelectAddress!.lat ==
                                  0.0) {
                                ThemeToast.errorToast('Select stop 1 location');
                              } else if (selectAddressState
                                      .drop2SelectAddress!.lat ==
                                  0.0) {
                                ThemeToast.errorToast('Select stop 2 location');
                              } else if (selectAddressState
                                      .drop3SelectAddress!.lat ==
                                  0.0) {
                                ThemeToast.errorToast('Select stop 3 location');
                              } else if (selectAddressState
                                      .drop4SelectAddress!.lat ==
                                  0.0) {
                                ThemeToast.errorToast('Select drop location');
                              } else {
                                FocusManager.instance.primaryFocus?.unfocus();
                                context.read<RideMapCubit>().fetchRideMapTrips(
                                    selectRideAddressState: selectAddressState);
                              }
                            }
                            if (selectAddressState.textFieldData!.length == 5) {
                              if (selectAddressState.drop1SelectAddress!.lat ==
                                  0.0) {
                                ThemeToast.errorToast('Select stop 1 location');
                              } else if (selectAddressState
                                      .drop2SelectAddress!.lat ==
                                  0.0) {
                                ThemeToast.errorToast('Select stop 2 location');
                              } else if (selectAddressState
                                      .drop3SelectAddress!.lat ==
                                  0.0) {
                                ThemeToast.errorToast('Select stop 3 location');
                              } else if (selectAddressState
                                      .drop4SelectAddress!.lat ==
                                  0.0) {
                                ThemeToast.errorToast('Select stop 4 location');
                              } else if (selectAddressState
                                      .drop5SelectAddress!.lat ==
                                  0.0) {
                                ThemeToast.errorToast('Select drop location');
                              } else {
                                FocusManager.instance.primaryFocus?.unfocus();
                                context.read<RideMapCubit>().fetchRideMapTrips(
                                    selectRideAddressState: selectAddressState);
                              }
                            }
                          } else {
                            FocusManager.instance.primaryFocus?.unfocus();
                            context.read<RideMapCubit>().fetchRideMapTrips(
                                selectRideAddressState: selectAddressState);
                          }
                        },
                      )
                    : MaterialButton(
                        onPressed: () {},
                        height: 50,
                        minWidth: double.infinity,
                        color: ApplicationColours.mainColor,
                        shape: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide.none),
                        child: const SizedBox(
                            height: 12,
                            width: 12,
                            child: CircularProgressIndicator(
                                color: Colors.white, strokeWidth: 2))),
              ),
            );
          },
        );
      },
    );
  }
}
