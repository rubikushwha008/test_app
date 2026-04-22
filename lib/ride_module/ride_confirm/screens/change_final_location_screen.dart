import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/location/widgets/location_search_widget.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';

import '../../../../utility/constant/application_colours.dart';
import '../../book_ride/cubit/location_by_prediction_cubit.dart';
import '../../book_ride/repository/location_by_prediction_repository.dart';
import '../../book_ride/widgets/search_text_widget.dart';
import '../../ride_map/widgets/no_trips_widget.dart';
import '../cubit/ride_confirm_cubit.dart';
import '../widgets/update_location_widget.dart';

class ChangeFinalLocationScreen extends StatefulWidget {
  const ChangeFinalLocationScreen({super.key});

  @override
  State<ChangeFinalLocationScreen> createState() =>
      _ChangeFinalLocationScreenState();
}

class _ChangeFinalLocationScreenState extends State<ChangeFinalLocationScreen> {
  final changeFocusNode = FocusNode();

  @override
  void initState() {
    // TODO: implement initState
    context.read<RideConfirmCubit>().inititalFinalLocation();
    super.initState();
  }

  @override
  void dispose() {
    // Dispose of all controllers and focus nodes
    changeFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RideConfirmCubit, RideConfirmState>(
      listener: (context, rideConfirmState) {
        if (rideConfirmState.changeAddressSelected == true) {
          context.read<LocationByPredictionCubit>().emptySuggestion();
          Navigator.pop(context);
          print(rideConfirmState.newFareData!.serviceStatus);
          if (rideConfirmState.newFareData!.serviceStatus == 'notavailble') {
            showModalBottomSheet<void>(
              context: context,
              builder: (BuildContext context) {
                return NoTripsWidget(
                    message: rideConfirmState.newFareData!.message);
              },
            );
          } else {
            showDialog(
                context: context,
                builder: (BuildContext context) {
                  return UpdateLocation(onback: () {
                    Navigator.pop(context);
                  });
                });
          }
        }
      },
      builder: (context, rideConfirmState) {
        return Scaffold(
          appBar: AppBar(
              titleSpacing: 0,
              backgroundColor: ApplicationColours.backgroundColor,
              elevation: 0,
              automaticallyImplyLeading: false,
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
                      color: ApplicationColours.darkColor,
                    ),
                  ),
                ),
              ),
              title: const Text(
                'Change Final Location',
                style: TextStyle(
                  color: ApplicationColours.darkColor,
                  fontSize: 16,
                  fontFamily: ApplicationFont.proximaNovaFontFamily,
                  fontWeight: FontWeight.w700,
                ),
              )),
          body:
              BlocBuilder<LocationByPredictionCubit, LocationByPredictionState>(
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SearchTextField(
                        focusNode: changeFocusNode,
                        dataLoading: rideConfirmState
                                .changeLocationController.text
                                .trim()
                                .isEmpty
                            ? false
                            : state.isLoading,
                        hint: "Search Final Location",
                        onQuery: (query) {
                          if (query.isEmpty) {
                            context
                                .read<LocationByPredictionCubit>()
                                .showBlankScreen();
                          } else {
                            context
                                .read<LocationByPredictionCubit>()
                                .getRideAddressSuggestions(query);
                          }
                        },
                        controller: rideConfirmState.changeLocationController,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: state.showBlankScreen
                            ? const SizedBox.shrink()
                            : (state.addressSugegstions.isEmpty)
                                ? const SizedBox.shrink()
                                : Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        "SEARCH RESULT",
                                        style: TextStyle(
                                          fontFamily: ApplicationFont
                                              .proximaNovaFontFamily,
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
                                                      .symmetric(vertical: 10),
                                                  child: GestureDetector(
                                                    onTap: () async {
                                                      var addressData =
                                                          await LocationByPredictionRepository()
                                                              .fetchLocationByPlaceId(
                                                                  address
                                                                      .placeId,
                                                                  address
                                                                      .description);
                                                      context
                                                          .read<
                                                              RideConfirmCubit>()
                                                          .setFinalLocation(
                                                            context: context,
                                                            rideId: rideConfirmState
                                                                .confirmRideDetails!
                                                                .id,
                                                            data: addressData,
                                                          );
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
                    ],
                  ),
                ),
              );
            },
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          floatingActionButton: Padding(
            padding: const EdgeInsets.all(8.0),
            child: rideConfirmState.changeAddressLoad == false
                ? ThemeElevatedButton(
                    buttonName: "Confirm Request",
                    onPressed: () {},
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
  }
}
