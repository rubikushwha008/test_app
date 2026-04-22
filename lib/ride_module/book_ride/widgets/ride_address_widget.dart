import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';
import '../../../main_home/food_module/get_cart/get_cart_test/widgets/cart_data_widget.dart';
import '../../../main_home/my_orders/screens/pick_drop/models/saved_rides_data.dart';
import '../../ride_map/cubit/ride_map_cubit.dart';
import '../cubit/ride_address_list_cubit.dart';
import '../cubit/select_ride_address_cubit.dart';
import '../model/location_by_prediction_model.dart';
import '../screens/ride_add_address_screen.dart';

class GetRideAddressWidget extends StatefulWidget {
  final FocusNode pickFocusNode;
  final FocusNode dropFocusNode;
  final List<Map<String, dynamic>> textFieldData;
  final ScrollController controller;

  const GetRideAddressWidget({
    super.key,
    required this.pickFocusNode,
    required this.dropFocusNode,
    required this.textFieldData,
    required this.controller,
  });

  @override
  State<GetRideAddressWidget> createState() => _GetRideAddressWidgetState();
}

class _GetRideAddressWidgetState extends State<GetRideAddressWidget> {
  @override
  void initState() {
    context
        .read<RideAddressListCubit>()
        .fetchSavedRides(type: "pickup_and_drop");
    context.read<RideAddressListCubit>().fetchSavedRides(type: "cab");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RideAddressListCubit, RideAddressListState>(
      builder: (context, state) {
        if (state.dataLoading == true) {
          return Container(
            height: 296,
            decoration: const ShapeDecoration(
              color: ApplicationColours.whiteColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  child: CommonProximaNovaTextWidget(
                    text: "Saved Places",
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      20.ph,
                      buildSimmer1(height: 45, width: double.infinity),
                      12.ph,
                      const CommonDottedWidget(),
                      buildSimmer1(height: 45, width: double.infinity),
                      12.ph,
                      const CommonDottedWidget(),
                      buildSimmer1(height: 45, width: double.infinity),
                    ],
                  ),
                ),
              ],
            ),
          );
        }
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: CommonProximaNovaTextWidget(
                    text: "Add Places",
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: AddressTypeWidget(
                        image: PNGAssetsImages.homepng,
                        title: "Add Home",
                        type: "Home",
                      ),
                    ),
                    Expanded(
                      child: AddressTypeWidget(
                        image: PNGAssetsImages.workPlace,
                        title: "Add Work",
                        type: "Work",
                      ),
                    ),
                    Expanded(
                      child: AddressTypeWidget(
                        image: PNGAssetsImages.otherAddress,
                        title: "Add Other",
                        type: "Other",
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (state.rideAddreseslist.isNotEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: CommonProximaNovaTextWidget(
                  text: "Saved Places",
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            if (state.rideAddreseslist.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 0, bottom: 15),
                child: ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: state.rideAddreseslist.length,
                  itemBuilder: (context, index) {
                    final addressList = state.rideAddreseslist[index];
                    return Column(
                      children: [
                        ListTile(
                          minLeadingWidth: 20,
                          onTap: () {
                            SearchAddressDataModel addressData =
                                SearchAddressDataModel(
                              lat: double.parse(addressList.latitude),
                              lng: double.parse(addressList.longitude),
                              address: addressList.address,
                            );
                            if (widget.pickFocusNode.hasFocus) {
                              context
                                  .read<SelectRideAddressCubit>()
                                  .setPickUpLocation(data: addressData);
                            } else if (widget.dropFocusNode.hasFocus) {
                              context
                                  .read<SelectRideAddressCubit>()
                                  .setDropLocation(data: addressData, type: '');
                            } else {
                              for (var i = 0;
                                  i < widget.textFieldData.length;
                                  i++) {
                                FocusNode focusNodeToSelect =
                                    widget.textFieldData[i]['focusNode'];
                                if (focusNodeToSelect.hasFocus) {
                                  context
                                      .read<SelectRideAddressCubit>()
                                      .setDropLocation(
                                          data: addressData, type: 'stop$i');
                                }
                              }
                            }
                            widget.controller.animateTo(
                              widget.controller.position.minScrollExtent,
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.easeInOut,
                            );
                          },
                          leading: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4.0),
                              color: Colors.white,
                              boxShadow: const [
                                BoxShadow(
                                  color: ApplicationColours.shadowColor,
                                  blurRadius: 4,
                                  offset: Offset(0, 0),
                                  spreadRadius: 0,
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(5.0),
                              child: Image.asset(
                                addressList.addressType == 'Home'
                                    ? PNGAssetsImages.homepng
                                    : addressList.addressType == "Work"
                                        ? PNGAssetsImages.workPlace
                                        : PNGAssetsImages.otherAddress,
                                height: 16,
                                width: 16,
                              ),
                            ),
                          ),
                          title: CommonProximaNovaTextWidget(
                            text: addressList.addressType,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          subtitle: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CommonProximaNovaTextWidget(
                                text: addressList.address,
                                fontSize: 12,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const Icon(Icons.person, size: 12),
                                  5.pw,
                                  Padding(
                                    padding: const EdgeInsets.only(top: 3.0),
                                    child: Row(
                                      children: [
                                        CommonProximaNovaTextWidget(
                                          text: addressList.customerName,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                        5.pw,
                                        Container(
                                          color: ApplicationColours.blackColor,
                                          width: 0.5,
                                          height: 10,
                                        ),
                                        5.pw,
                                        CommonProximaNovaTextWidget(
                                          text: addressList.contactNumber,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          trailing: GestureDetector(
                            onTap: state.deleteLoading
                                ? () {}
                                : () {
                                    context
                                        .read<RideAddressListCubit>()
                                        .deleteAddress(addressList.id);
                                  },
                            child: const Icon(
                              Icons.delete_outline_rounded,
                              size: 17,
                              color: ApplicationColours.redTextColor,
                            ),
                          ),
                        ),
                        if (index + 1 != state.rideAddreseslist.length) 7.ph,
                        if (index + 1 != state.rideAddreseslist.length)
                          const CommonDottedWidget(),
                      ],
                    );
                  },
                ),
              ),
            BlocBuilder<RideAddressListCubit, RideAddressListState>(
              builder: (context, rideState) {
                if (rideState.savedRidesLoading == true) {
                  return const ThemeSpinner();
                }

                if (rideState.savedRides != null &&
                    rideState.savedRides!.data.isNotEmpty) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                        child: CommonProximaNovaTextWidget(
                          text: "Past Rides",
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 10, bottom: 15),
                        child: ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: rideState.savedRides!.data.length,
                          itemBuilder: (context, index) {
                            Data addressList =
                                rideState.savedRides!.data[index];
                            return Column(
                              children: [
                                ListTile(
                                  minLeadingWidth: 20,
                                  onTap: () {
                                    context
                                        .read<SelectRideAddressCubit>()
                                        .clearController();
                                    context
                                        .read<SelectRideAddressCubit>()
                                        .resetState();
                                    SearchAddressDataModel pickUpAddress =
                                        SearchAddressDataModel(
                                      lat: double.parse(
                                          addressList.sourceLatitude),
                                      lng: double.parse(
                                          addressList.sourceLongitude),
                                      address: addressList.fromLocation,
                                    );
                                    context
                                        .read<SelectRideAddressCubit>()
                                        .setPickUpLocation(data: pickUpAddress);
                                    for (int i = 0;
                                        i <
                                            addressList
                                                .destinationLatlngAr.length;
                                        i++) {
                                      if (i > 0 ||
                                          addressList
                                                  .destinationLatlngAr.length >
                                              1) {
                                        context
                                            .read<SelectRideAddressCubit>()
                                            .addTextField();
                                      }
                                      SearchAddressDataModel dropAddress =
                                          SearchAddressDataModel(
                                        lat: double.parse(addressList
                                            .destinationLatlngAr[i].lat),
                                        lng: double.parse(addressList
                                            .destinationLatlngAr[i].lng),
                                        address: addressList
                                            .destinationLatlngAr[i].address,
                                      );
                                      context
                                          .read<SelectRideAddressCubit>()
                                          .setDropLocation(
                                            data: dropAddress,
                                            type: addressList
                                                            .destinationLatlngAr
                                                            .length ==
                                                        1 &&
                                                    i == 0
                                                ? ''
                                                : 'stop$i',
                                          );
                                    }
                                    widget.controller.animateTo(
                                      widget
                                          .controller.position.minScrollExtent,
                                      duration:
                                          const Duration(milliseconds: 500),
                                      curve: Curves.easeInOut,
                                    );
                                    context
                                        .read<SelectRideAddressCubit>()
                                        .makeBooking(true);
                                    context
                                        .read<RideMapCubit>()
                                        .fetchRideMapTrips(
                                          selectRideAddressState: context
                                              .read<SelectRideAddressCubit>()
                                              .state,
                                        );
                                  },
                                  subtitle: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          SvgPicture.asset(
                                              'assets/pick_and_drop/svg_data/pickL.svg',
                                              height: 15,
                                              width: 15),
                                          5.pw,
                                          Expanded(
                                            child: CommonProximaNovaTextWidget(
                                              text: addressList.fromLocation,
                                              fontSize: 12,
                                              maxLines: 1,
                                            ),
                                          ),
                                        ],
                                      ),
                                      8.ph,
                                      Row(
                                        children: [
                                          Image.asset(
                                            PNGAssetsImages.otherAddress,
                                            height: 15,
                                            width: 15,
                                          ),
                                          5.pw,
                                          Expanded(
                                            child: CommonProximaNovaTextWidget(
                                              text: addressList
                                                  .destinationLatlngAr
                                                  .last
                                                  .address,
                                              fontSize: 12,
                                              maxLines: 1,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  trailing: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 3, vertical: 2),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      border: Border.all(
                                          color: Colors.grey.shade200),
                                    ),
                                    child: GestureDetector(
                                      onTap: () {
                                        context
                                            .read<SelectRideAddressCubit>()
                                            .clearController();
                                        context
                                            .read<SelectRideAddressCubit>()
                                            .resetState();
                                        SearchAddressDataModel pickUpAddress =
                                            SearchAddressDataModel(
                                          lat: double.parse(
                                              addressList.sourceLatitude),
                                          lng: double.parse(
                                              addressList.sourceLongitude),
                                          address: addressList.fromLocation,
                                        );
                                        context
                                            .read<SelectRideAddressCubit>()
                                            .setPickUpLocation(
                                                data: pickUpAddress);
                                        for (int i = 0;
                                            i <
                                                addressList
                                                    .destinationLatlngAr.length;
                                            i++) {
                                          if (i > 0 ||
                                              addressList.destinationLatlngAr
                                                      .length >
                                                  1) {
                                            context
                                                .read<SelectRideAddressCubit>()
                                                .addTextField();
                                          }
                                          SearchAddressDataModel dropAddress =
                                              SearchAddressDataModel(
                                            lat: double.parse(addressList
                                                .destinationLatlngAr[i].lat),
                                            lng: double.parse(addressList
                                                .destinationLatlngAr[i].lng),
                                            address: addressList
                                                .destinationLatlngAr[i].address,
                                          );
                                          context
                                              .read<SelectRideAddressCubit>()
                                              .setDropLocation(
                                                data: dropAddress,
                                                type:
                                                    addressList.destinationLatlngAr
                                                                    .length ==
                                                                1 &&
                                                            i == 0
                                                        ? ''
                                                        : 'stop$i',
                                              );
                                        }
                                        widget.controller.animateTo(
                                          widget.controller.position
                                              .minScrollExtent,
                                          duration:
                                              const Duration(milliseconds: 500),
                                          curve: Curves.easeInOut,
                                        );
                                        context
                                            .read<SelectRideAddressCubit>()
                                            .makeBooking(true);
                                        context
                                            .read<RideMapCubit>()
                                            .fetchRideMapTrips(
                                              selectRideAddressState: context
                                                  .read<
                                                      SelectRideAddressCubit>()
                                                  .state,
                                            );
                                      },
                                      child: const Icon(
                                        Icons.replay_outlined,
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                ),
                                if (index + 1 != state.savedRides!.data.length)
                                  7.ph,
                                if (index + 1 != state.savedRides!.data.length)
                                  const CommonDottedWidget(),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  );
                }
                return Container();
              },
            ),
          ],
        );
      },
    );
  }
}

class AddressTypeWidget extends StatelessWidget {
  final String image;
  final String title;
  final String type;

  const AddressTypeWidget({
    super.key,
    required this.image,
    required this.title,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xffCACACA)),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: ListTile(
                minVerticalPadding: 0,
                dense: true,
                minLeadingWidth: 10,
                visualDensity: const VisualDensity(horizontal: 0, vertical: -2),
                contentPadding: const EdgeInsets.all(0),
                horizontalTitleGap: 5.0,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RideAddAddressScreen(type: type),
                    ),
                  );
                },
                leading: Container(
                  width: 25,
                  height: 25,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.0),
                    color: const Color(0xffF5F6FA),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Image.asset(
                      image,
                      height: 25,
                      width: 25,
                    ),
                  ),
                ),
                title: CommonProximaNovaTextWidget(
                  text: title,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
