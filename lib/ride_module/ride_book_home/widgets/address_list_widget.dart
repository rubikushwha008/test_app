import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import '../../../../utility/constant/application_colours.dart';
import '../../../../utility/constant/assets_images.dart';
import '../../../../widgets/common_text_widget.dart';
import '../../../../widgets/shimmer_data.dart';
import '../../../main_home/food_module/get_cart/get_cart_test/widgets/cart_data_widget.dart';
import '../../book_ride/cubit/ride_address_list_cubit.dart';
import '../../book_ride/cubit/select_ride_address_cubit.dart';
import '../../book_ride/model/location_by_prediction_model.dart';
import '../../ride_map/cubit/ride_map_cubit.dart';
import '../../ride_map/screens/ride_map_screen.dart';
import '../../ride_map/widgets/no_trips_widget.dart';

class AddressListWidget extends StatefulWidget {
  const AddressListWidget({super.key});

  @override
  State<AddressListWidget> createState() => _AddressListWidgetState();
}

class _AddressListWidgetState extends State<AddressListWidget> {
  bool addressSelect = false;
  bool isNavigating = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SelectRideAddressCubit, SelectRideAddressState>(
      listener: (context, selectAddressState) {
        if (addressSelect == true && selectAddressState.fromHome == 'yes') {
          context
              .read<RideMapCubit>()
              .fetchRideMapTrips(selectRideAddressState: selectAddressState);

          context.read<SelectRideAddressCubit>().setHome();
        }
      },
      builder: (context, selectAddressState) {
        return BlocListener<RideMapCubit, RideMapState>(
          listener: (context, rideMapState) {
            // TODO: implement listener
            print("from home ${!isNavigating}");
            if (addressSelect == true &&
                !isNavigating &&
                rideMapState.hitRideProceedSucess == true) {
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
                  // Reset flag when modal is dismissed.
                  if (mounted) {
                    setState(() {
                      isNavigating = false;
                      addressSelect = false;
                    });
                  }
                });
              } else {
                print(rideMapState.rideMapTrips!.errCode);
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => RideMapScreen())).then((_) {
                  // Reset flag when navigation is complete
                  if (mounted) {
                    setState(() {
                      isNavigating = false;
                      addressSelect = false;
                    });
                  }
                });
              }
            }
          },
          child: BlocBuilder<RideAddressListCubit, RideAddressListState>(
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
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Center(
                          child: RichText(
                            text: TextSpan(
                                text: 'QUICK SAVE FOR ',
                                style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 15,
                                    fontFamily:
                                        ApplicationFont.proximaNovaFontFamily,
                                    fontWeight: FontWeight.w600),
                                children: [
                                  WidgetSpan(
                                      child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 5, vertical: 2),
                                    decoration: BoxDecoration(
                                        color: Colors.black,
                                        borderRadius: BorderRadius.circular(5)),
                                    child: const CommonProximaNovaTextWidget(
                                      text: "DESTINATIONS",
                                      color: Color(0xffF9CB06),
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ))
                                ]),
                          ),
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
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Center(
                      child: RichText(
                        text: TextSpan(
                            text: 'QUICK SAVE FOR ',
                            style: const TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontFamily:
                                    ApplicationFont.proximaNovaFontFamily,
                                fontWeight: FontWeight.w600),
                            children: [
                              WidgetSpan(
                                  child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 5, vertical: 2),
                                decoration: BoxDecoration(
                                    color: Colors.black,
                                    borderRadius: BorderRadius.circular(5)),
                                child: const CommonProximaNovaTextWidget(
                                  text: "DESTINATIONS",
                                  color: Color(0xffF9CB06),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ))
                            ]),
                      ),
                    ),
                  ),
                  ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: state.rideAddreseslist.length < 3
                        ? state.rideAddreseslist.length
                        : 3,
                    itemBuilder: (context, index) {
                      final addressList = state.rideAddreseslist[index];
                      return Column(
                        children: [
                          ListTile(
                            minLeadingWidth: 20,
                            onTap: addressSelect == false
                                ? () async {
                                    SearchAddressDataModel addressData =
                                        SearchAddressDataModel(
                                            lat: double.parse(
                                                addressList.latitude),
                                            lng: double.parse(
                                                addressList.longitude),
                                            address: addressList.address);
                                    print(addressData.address);
                                    setState(() {
                                      addressSelect = true;
                                    });
                                    context
                                        .read<SelectRideAddressCubit>()
                                        .setDropLocation(
                                            data: addressData,
                                            type: '',
                                            fromHome: 'yes');
                                  }
                                : null,
                            leading: Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                    4.0), // Same as Card's shape
                                color: const Color(0xfff5edd7),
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
                              text: addressList.address,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                            subtitle: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const Icon(Icons.person_outline,
                                    size: 12, color: Color(0xffedd87d)),
                                5.pw,
                                Padding(
                                  padding: const EdgeInsets.only(top: 3.0),
                                  child: Row(
                                    children: [
                                      CommonProximaNovaTextWidget(
                                        text: addressList.customerName,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: const Color(0xff505050),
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
                                        fontWeight: FontWeight.w500,
                                        color: const Color(0xff505050),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            trailing:
                                // addressSelect == true &&
                                //         selectedIndex == index.toString()
                                //     ? SizedBox(
                                //         width: 10,
                                //         height: 10,
                                //         child: ThemeSpinner(
                                //             size: 10, color: Colors.black))
                                //     :
                                const Icon(
                              Icons.arrow_forward_ios,
                              size: 17,
                              color: ApplicationColours.blackColor,
                            ),
                          ),
                          if (index + 1 != state.rideAddreseslist.length) 7.ph,
                          if (index + 1 != state.rideAddreseslist.length)
                            const CommonDottedWidget(),
                        ],
                      );
                    },
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
