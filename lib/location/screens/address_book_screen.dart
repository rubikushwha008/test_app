import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/location/logic/add_delete_address/cubit/add_delete_address_cubit.dart';
import 'package:willcartfood/location/models/location_address_with_latlong.dart';
import 'package:willcartfood/location/screens/add_address_from_map.dart';
import 'package:willcartfood/main_home_bottom_bar/screens/main_home_bottom_bar.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/utility/extension_functions/string_converter.dart';
import 'package:willcartfood/utility/tools/shared_preference_manager.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/dotted_line_widget.dart';
import 'package:willcartfood/widgets/list_shimmer_widget.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

class AddressBookDataScreen extends StatefulWidget {
  final String? type;
  const AddressBookDataScreen({super.key, this.type});

  static const routeName = 'address_book_scree';

  @override
  State<AddressBookDataScreen> createState() => _AddressBookDataScreenState();
}

class _AddressBookDataScreenState extends State<AddressBookDataScreen> {
  @override
  void initState() {
    context
        .read<AddDeleteAddressCubit>()
        .fetchAddressListList(showLoading: true);
    super.initState();
  }

  Future<void> _storeAddressLatLon({
    required double latitude,
    required double longitude,
    required String address,
    required String addressType,
  }) async {
    final location = LocationAddressWithLatLngNew(
      address: address,
      latitude: latitude,
      longitude: longitude,
    );

    // Directly use the map representation of the location object
    await AuthenticationTokenSharedPref().storeLatLonCreds(
        latitudeKey: SharedPreferenceKeys.latitude,
        longitudeKey: SharedPreferenceKeys.longitude,
        addressKey: SharedPreferenceKeys.address,
        addressTypeKey: SharedPreferenceKeys.addressType,
        latitude: location.latitude,
        longitude: location.longitude,
        address: location.address,
        addressType: addressType);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ApplicationColours.whiteColor,
      appBar: AppBar(
          backgroundColor: ApplicationColours.whiteColor,
          elevation: 0,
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
                  color: ApplicationColours.blackColor,
                ),
              ),
            ),
          ),
          titleSpacing: 0,
          title: const CommonProximaNovaTextWidget(
            text: 'My Address Book',
            fontSize: 18,
            fontWeight: FontWeight.w800,
          )),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => const SearchAddAddressScreen()));
              //GoRouter.of(context).pushNamed(SearchAddAddressScreen.routeName);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 13),
              child: Row(
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: ShapeDecoration(
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(
                            width: 0.25, color: Color(0xFFB0B0B0)),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    child: Icon(
                      Icons.add,
                      color: ApplicationColours.themeorangeColor,
                    ),
                  ),
                  14.pw,
                  const Expanded(
                    child: CommonProximaNovaTextWidget(
                      text: 'Add New Address',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios,
                    color: ApplicationColours.blackColor,
                    size: 18,
                  ),
                  20.ph,
                ],
              ),
            ),
          ),
          BlocBuilder<AddDeleteAddressCubit, AddDeleteAddressState>(
            builder: (context, addDeleteAddressState) {
              if (addDeleteAddressState.dataLoading) {
                return const ListLoadShimmerWidget();
              } else if (addDeleteAddressState.errorAddressData != null) {
                return CommonProximaNovaTextWidget(
                    text: addDeleteAddressState.errorAddressData.toString());
              } else {
                final address = addDeleteAddressState.addreseslist;
                return address.isEmpty
                    ? Center(
                        child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          100.ph,
                          Center(
                            child: Image.asset(
                              'assets/images/no_address.png',
                              width: 190,
                              height: 240,
                            ),
                          ),
                          20.ph,
                          const CommonProximaNovaTextWidget(
                            text: 'No Address Found Please Add ONE!',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ))
                    : Expanded(
                        child: ListView.builder(
                          itemCount: address.length,
                          itemBuilder: (context, index) {
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                10.77.ph,
                                InkWell(
                                  onTap: () async {
                                    await _storeAddressLatLon(
                                            latitude: double.parse(
                                                address[index].latitude),
                                            longitude: double.parse(
                                                address[index].longitude),
                                            address: address[index].address,
                                            addressType:
                                                address[index].addressType)
                                        .then((value) {
                                      if (widget.type == 'trimmit_main') {
                                        Navigator.of(context).push(
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    const MainHomeBottomBarScreen()));
                                      } else if (widget.type == 'food_main') {
                                        Navigator.of(context).push(
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    const MainHomeBottomBarScreen()));
                                        // GoRouter.of(context).pushNamed(
                                        //   FoodBottomBar.routeName,
                                        // );
                                      } else if (widget.type == 'food_orders') {
                                        Navigator.of(context).push(
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    const MainHomeBottomBarScreen()));
                                        // GoRouter.of(context).pushNamed(
                                        //   FoodBottomBar.routeName,
                                        // );
                                      }
                                    });
                                  },
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      15.pw,
                                      Image.asset(
                                        address[index].addressType == "Home"
                                            ? PNGAssetsImages.homepng
                                            : address[index].addressType ==
                                                    "Work"
                                                ? PNGAssetsImages.workPlace
                                                : PNGAssetsImages.otherAddress,
                                        height: 30,
                                        width: 25,
                                      ),
                                      14.pw,
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CommonProximaNovaTextWidget(
                                            text: address[index].addressType,
                                            color:
                                                ApplicationColours.headingColor,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          ),
                                          SizedBox(
                                            width: 252,
                                            child: CommonProximaNovaTextWidget(
                                              text: address[index].address,
                                              color:
                                                  ApplicationColours.blackColor,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 13,
                                            ),
                                          ),
                                          6.ph,
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              InkWell(
                                                onTap: () {
                                                  // Extract the address details from the list
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            SearchAddAddressScreen(
                                                              address:
                                                                  address[index]
                                                                      .address,
                                                              latitude: address[
                                                                      index]
                                                                  .latitude
                                                                  .toDouble(),
                                                              longitude: address[
                                                                      index]
                                                                  .longitude
                                                                  .toDouble(),
                                                              addressType:
                                                                  address[index]
                                                                      .addressType,
                                                              landmark:
                                                                  address[index]
                                                                      .landmark,
                                                              doorNo:
                                                                  address[index]
                                                                      .doorNo,
                                                              howToReach: address[
                                                                      index]
                                                                  .addressDescription,
                                                              personName: address[
                                                                      index]
                                                                  .customerName,
                                                              personNumber:
                                                                  address[index]
                                                                      .contactNumber,
                                                              other: address[
                                                                      index]
                                                                  .addressTypeText,
                                                              isEdit: true,
                                                              id: address[index]
                                                                  .id,
                                                            )),
                                                  );
                                                },
                                                child: Container(
                                                  height: 35,
                                                  width: MediaQuery.of(context)
                                                          .size
                                                          .width *
                                                      0.35,
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                      color:
                                                          Colors.grey.shade100),
                                                  child: const Center(
                                                      child:
                                                          CommonProximaNovaTextWidget(
                                                    text: 'Edit',
                                                    color: ApplicationColours
                                                        .blackColor,
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 14,
                                                  )),
                                                ),
                                              ),
                                              5.pw,
                                              InkWell(
                                                onTap: () {
                                                  showDialog(
                                                    context: context,
                                                    builder: (dialogContext) =>
                                                        BlocConsumer<
                                                            AddDeleteAddressCubit,
                                                            AddDeleteAddressState>(
                                                      listener: (context,
                                                          addDeleteAddressState) {
                                                        if (addDeleteAddressState
                                                            .deleteAddressSuccess) {
                                                          Navigator.pop(
                                                              dialogContext);
                                                        }
                                                      },
                                                      builder: (context,
                                                          favoriteLocationState) {
                                                        return AlertDialog
                                                            .adaptive(
                                                          title:
                                                              const CommonProximaNovaTextWidget(
                                                            text:
                                                                "Delete Address",
                                                            color:
                                                                ApplicationColours
                                                                    .blackColor,
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                          content:
                                                              const CommonProximaNovaTextWidget(
                                                            text:
                                                                "Are you sure you want to delete this address?",
                                                            color:
                                                                ApplicationColours
                                                                    .blackColor,
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                          actions: [
                                                            TextButton(
                                                                onPressed:
                                                                    addDeleteAddressState
                                                                            .deleteAddressLoading
                                                                        ? null
                                                                        : () {
                                                                            Navigator.pop(dialogContext);
                                                                          },
                                                                child:
                                                                    const Text(
                                                                  "CANCEL",
                                                                  style:
                                                                      TextStyle(
                                                                    color: Colors
                                                                        .red,
                                                                    fontSize:
                                                                        12,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  ),
                                                                )),
                                                            TextButton(
                                                              onPressed:
                                                                  addDeleteAddressState
                                                                          .deleteAddressLoading
                                                                      ? null
                                                                      : () {
                                                                          context
                                                                              .read<AddDeleteAddressCubit>()
                                                                              .deleteAddress(
                                                                                address[index].id,
                                                                              );
                                                                        },
                                                              child:
                                                                  AnimatedSwitcher(
                                                                duration:
                                                                    const Duration(
                                                                        milliseconds:
                                                                            500),
                                                                child: addDeleteAddressState
                                                                        .deleteAddressLoading
                                                                    ? const ThemeSpinner(
                                                                        size:
                                                                            25,
                                                                        height:
                                                                            25,
                                                                        width:
                                                                            25,
                                                                      )
                                                                    : const Text(
                                                                        "DELETE",
                                                                        style:
                                                                            TextStyle(
                                                                          fontSize:
                                                                              12,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                      ),
                                                              ),
                                                            ),
                                                          ],
                                                        );
                                                      },
                                                    ),
                                                  );
                                                },
                                                child: Container(
                                                  height: 35,
                                                  width: MediaQuery.of(context)
                                                          .size
                                                          .width *
                                                      0.35,
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                      color:
                                                          Colors.red.shade50),
                                                  child: const Center(
                                                      child:
                                                          CommonProximaNovaTextWidget(
                                                    text: "Delete",
                                                    color: ApplicationColours
                                                        .blackColor,
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 14,
                                                  )),
                                                ),
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                11.23.ph,
                                SizedBox(
                                  width: double.infinity,
                                  height: 0.25,
                                  child: CustomPaint(
                                    painter: DottedLinePainter(
                                        color: const Color(0xFF9E9E9E)),
                                  ),
                                ),
                                13.77.ph,
                              ],
                            );
                          },
                        ),
                      );
              }
            },
          ),
        ],
      ),
    );
  }
}
