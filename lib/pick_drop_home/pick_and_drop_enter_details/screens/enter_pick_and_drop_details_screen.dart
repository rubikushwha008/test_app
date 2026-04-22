import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/pick_drop_home/pick_and_drop_enter_details/screens/set_pick_up_location_screen.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

import '../../../main_home/food_module/get_cart/get_cart_test/widgets/cart_data_widget.dart';
import '../../../main_home/food_module/food_common_widgets/banners_slider_widget.dart';
import '../../../main_home/food_module/food_home/logic/home_banners/cubit/food_home_banners_cubit.dart';
import '../../../main_home/my_orders/screens/pick_drop/models/saved_rides_data.dart';
import '../../../ride_module/book_ride/cubit/ride_address_list_cubit.dart';
import '../../../utility/constant/application_colours.dart';
import '../../../utility/constant/assets_images.dart';
import '../../../utility/tools/shared_preference_manager.dart';
import '../../../widgets/common_text_widget.dart';
import '../../../widgets/theme_elevated_button.dart';
import '../../../widgets/theme_toaste.dart';
import '../logic/pick_drop_details/cubit/pick_and_drop_details_cubit.dart';
import '../wedgets/goods_type_widget.dart';
import '../wedgets/keep_in_mind_widget.dart';
import '../wedgets/no_services_sheet.dart';
import '../wedgets/picked_location_card_widget.dart';
import 'goods_type_screen.dart';
import 'select_vehicle_map_screen.dart';

class EnterPickAndDropScreen extends StatefulWidget {
  const EnterPickAndDropScreen({super.key});

  static const routeName = 'enterPickAndDropScreen';

  @override
  State<EnterPickAndDropScreen> createState() => _EnterPickAndDropScreenState();
}

class _EnterPickAndDropScreenState extends State<EnterPickAndDropScreen> {
  double? lat;
  double? lng;
  int _firstCurrentIndex = 0;

  @override
  void initState() {
    // to initialize the state with default values
    authPref.storeData(key: SharedPreferenceKeys.pickAndDropType, data: "bike");
    context.read<PickAndDropDetailsCubit>().getLocation();
    context.read<PickAndDropDetailsCubit>().featchProfileDataNew();
    context.read<PickAndDropDetailsCubit>().initializePickUpDetails();
    context.read<PickAndDropDetailsCubit>().initializeDropDetails();
    context.read<PickAndDropDetailsCubit>().initializeDropTwoDetails();
    context.read<PickAndDropDetailsCubit>().initializeDropThreeDetails();
    context.read<PickAndDropDetailsCubit>().initializeDropFourDetails();
    context.read<PickAndDropDetailsCubit>().initializeGoodsDetails();
    context.read<PickAndDropDetailsCubit>().featchKeepThingsDataList();
    context.read<FoodHomeBannersCubit>().fetchFirstHomeBanners();
    context
        .read<RideAddressListCubit>()
        .fetchSavedRides(type: "pickup_and_drop");

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: ApplicationColours.whiteColor,
      appBar: AppBar(
        backgroundColor: ApplicationColours.backgroundColor,
        elevation: 0,
        // actions: [
        //   TextButton(onPressed: (){
        //     Navigator.push(context, MaterialPageRoute(builder: (context)=> const TestingWithPickDropModulecreen(rideId: '10',)));
        //   }, child: const Text('Hellooooooo'))
        // ],
        automaticallyImplyLeading: false,
        titleSpacing: 0,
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
        title: const CommonProximaNovaTextWidget(
          text: 'Enter your Pick & Drop details',
          color: ApplicationColours.blackColor,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton:
          BlocConsumer<PickAndDropDetailsCubit, PickAndDropDetailsState>(
        listener: (context, state) {
          if (state.hitPickProceedSucess == true) {
            if (state.pickUpNearByRidersResponseModel!.errCode == 'invalid') {
              // Show modal bottom sheet
              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.transparent,
                builder: (BuildContext context) {
                  return NoServicesSheet(
                    messageData:
                        '${state.pickUpNearByRidersResponseModel!.message}',
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  );
                },
              );
            } else {
              print("state.pickUpLatitude${state.pickUpLatitude}");
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => SelectVechileAndMapScreen(
                            lat: state.pickUpLatitude,
                            lng: state.pickUpLongitude,
                          )));
            }
          }
        },
        builder: (context, state) {
          return BlocBuilder<PickAndDropDetailsCubit, PickAndDropDetailsState>(
            builder: (context, pickAndDropDetailsState) {
              final isDefaultState = pickAndDropDetailsState.pickUpAddress !=
                      "default" &&
                  pickAndDropDetailsState.dropAddress1 != "default_drop_one";

              if (isDefaultState) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ThemeElevatedButton(
                      buttonName: 'Proceed',
                      showLoadingSpinner:
                          pickAndDropDetailsState.hitPickProceedLoad,
                      onPressed: pickAndDropDetailsState.hitPickProceedLoad
                          ? () {}
                          : () {
                              if (pickAndDropDetailsState.goodsType ==
                                  "non_of_goods") {
                                ThemeToast.errorToast(
                                    "Please select Goods Type");
                              } else {
                                print("thingsToKeepInMindResponseModel");
                                print("thingsToKeepInMindResponseModel");
                                context
                                    .read<PickAndDropDetailsCubit>()
                                    .fetchNearData();
                              }
                            }),
                );
              } else {
                /* return Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8),
                  child: Image.asset('assets/pick_and_drop/details_gb.png'),
                );*/
                return const SizedBox.shrink();
              }
            },
          );
        },
      ),
      body: BlocBuilder<PickAndDropDetailsCubit, PickAndDropDetailsState>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.only(left: 8, right: 8),
            child: ClipRect(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    // Food home top banner reused here
                    BlocBuilder<FoodHomeBannersCubit, FoodHomeBannersState>(
                      builder: (context, foodHomeBannersState) {
                        if (foodHomeBannersState.dataLoadingFirst) {
                          return const SizedBox(
                            height: 140,
                            child: Center(child: CircularProgressIndicator()),
                          );
                        }

                        if (foodHomeBannersState.error != null ||
                            foodHomeBannersState.foodHomeBannersTopListModel ==
                                null) {
                          return const SizedBox.shrink();
                        }

                        final banners =
                            foodHomeBannersState.foodHomeBannersTopListModel!;

                        if (banners.topBannersList.isEmpty) {
                          return const SizedBox.shrink();
                        }

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: SizedBox(
                            height: 176, // 🔴 IMPORTANT: fixed height
                            width: double.infinity,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: BannerSliderWidget(
                                length: banners.topBannersList.length,
                                currentIndex: _firstCurrentIndex,
                                image: banners
                                    .topBannersList[_firstCurrentIndex].image,
                                onPageChanged: (index, reason) {
                                  if (mounted) {
                                    setState(() {
                                      _firstCurrentIndex = index;
                                    });
                                  }
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        if (state.pickUpAddress != "default" &&
                            state.dropAddress1 != null &&
                            state.dropAddress1!.isNotEmpty &&
                            state.dropAddress1 != "default_drop_one")
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                children: [
                                  locationDot(color: Colors.green),
                                  dottedLine(height: 90),
                                  locationDot(color: Colors.black),
                                ],
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  children: [
                                    pickupDropCard(
                                      title: "Pickup From",
                                      name: state.pickUpCustomerName ?? '',
                                      address: state.pickUpAddress ?? '',
                                      phone: state.pickUpCustomerNumber ?? '',
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                SetPickUpLocationScreen
                                                    .fromNavigationData(
                                              choseAddressType:
                                                  'pick_up_location',
                                              isPickUpAddress: true,
                                              title: 'Set PickUp Location',
                                            ),
                                          ),
                                        );
                                      },
                                      onChange: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                SetPickUpLocationScreen
                                                    .fromNavigationData(
                                              choseAddressType:
                                                  'pick_up_location',
                                              isPickUpAddress: true,
                                              title: 'Set PickUp Location',
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                    pickupDropCard(
                                      title: "Drop To",
                                      name: state.dropCustomerName1 ??
                                          'Drop 1 Recipient',
                                      address: state.dropAddress1!,
                                      phone: state.dropCustomerNumber1!,
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                SetPickUpLocationScreen
                                                    .fromNavigationData(
                                              choseAddressType: 'drop1',
                                              isDropOne: true,
                                              title: 'Set Drop Location',
                                            ),
                                          ),
                                        );
                                      },
                                      onChange: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                SetPickUpLocationScreen
                                                    .fromNavigationData(
                                              choseAddressType: 'drop1',
                                              isDropOne: true,
                                              title: 'Set Drop Location',
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          )
                        else ...[
                          state.pickUpAddress == "default"
                              ? InkWell(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            SetPickUpLocationScreen
                                                .fromNavigationData(
                                          choseAddressType: 'pick_up_location',
                                          isPickUpAddress: true,
                                          title: 'Set PickUp Location',
                                        ),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    height: 45,
                                    width: MediaQuery.of(context).size.width,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                          color: ApplicationColours.borderGray),
                                    ),
                                    child: const Align(
                                      alignment: Alignment.centerLeft,
                                      child: Padding(
                                        padding: EdgeInsets.only(left: 12),
                                        child: CommonProximaNovaTextWidget(
                                          text: "Set Pickup Location",
                                          color: ApplicationColours.borderGray,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              : pickupDropCard(
                                  title: "Pickup From",
                                  name: state.pickUpCustomerName ?? '',
                                  address: state.pickUpAddress ?? '',
                                  phone: state.pickUpCustomerNumber ?? '',
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => SetPickUpLocationScreen
                                            .fromNavigationData(
                                          choseAddressType: 'pick_up_location',
                                          isPickUpAddress: true,
                                          title: 'Set PickUp Location',
                                        ),
                                      ),
                                    );
                                  },
                                  onChange: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => SetPickUpLocationScreen
                                            .fromNavigationData(
                                          choseAddressType: 'pick_up_location',
                                          isPickUpAddress: true,
                                          title: 'Set PickUp Location',
                                        ),
                                      ),
                                    );
                                  },
                                ),
                        ],

                        /*
                      state.pickUpAddress == "default"
                          ? InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        SetPickUpLocationScreen
                                            .fromNavigationData(
                                      choseAddressType: 'pick_up_location',
                                      isPickUpAddress: true,
                                      title:
                                          'Set PickUp Location', // Set based on your navigation data
                                    ),
                                  ),
                                );
                                // Navigator.push(
                                //     context,
                                //     MaterialPageRoute(
                                //         builder: (context) =>
                                //             const SetPickUpLocationScreen(
                                //               isPickUpAddress: true,
                                //               choseAddressType:
                                //                   'pick_up_location',
                                //             )));
                              },
                              child: Container(
                                height: 45,
                                width: MediaQuery.of(context).size.width,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                        color: ApplicationColours.borderGray,
                                        width: 1)),
                                child: Center(
                                    child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: CommonProximaNovaTextWidget(
                                          text: " Set Pickup Location",
                                          color: ApplicationColours.lightGrey,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          textAlign: TextAlign.left,
                                        ))),
                              ),
                            )
                          : PickedLocationScreenWidget(
                              pickUpCustomerName:
                                  state.pickUpCustomerName ?? '',
                              pickUpAddress: state.pickUpAddress ?? '',
                              pickUpCustomerNumber:
                                  state.pickUpCustomerNumber ?? '',
                              tapOnChange: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        SetPickUpLocationScreen
                                            .fromNavigationData(
                                      choseAddressType: 'pick_up_location',
                                      isPickUpAddress: true,
                                      title:
                                          'Set PickUp Location', // Set based on your navigation data
                                    ),
                                  ),
                                );
                              },
                            ),
                            */

                        if (state.pickUpAddress == "default" ||
                            state.dropAddress1 == null ||
                            state.dropAddress1!.isEmpty ||
                            state.dropAddress1 == "default_drop_one")
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SetPickUpLocationScreen
                                      .fromNavigationData(
                                    choseAddressType: 'drop1',
                                    isDropOne: true,
                                    title:
                                        'Set Drop Location', // Set based on your navigation data
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              height: 45,
                              margin: const EdgeInsets.only(
                                  top: 10, left: 8, right: 1),
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(
                                      color: ApplicationColours.borderGray,
                                      width: 1)),
                              child: Center(
                                  child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: CommonProximaNovaTextWidget(
                                        text: " Set Drop Location",
                                        color: ApplicationColours.lightGrey,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        textAlign: TextAlign.left,
                                      ))),
                            ),
                          ),

                        state.dropAddress2 == 'default_droop_two'
                            ? const SizedBox.shrink()
                            : pickupDropCard(
                                title: "Drop To",
                                name: state.dropCustomerName2 ??
                                    'Drop 2 Recipient',
                                address: state.dropAddress2!,
                                phone: state.dropCustomerNumber2!,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => SetPickUpLocationScreen
                                          .fromNavigationData(
                                        choseAddressType: 'drop_two',
                                        isDropTwo: true,
                                        title: 'Set Drop Location',
                                      ),
                                    ),
                                  );
                                },
                                onChange: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => SetPickUpLocationScreen
                                          .fromNavigationData(
                                        choseAddressType: 'drop_two',
                                        isDropTwo: true,
                                        title: 'Set Drop Location',
                                      ),
                                    ),
                                  );
                                },
                              ),

                        state.dropAddress3 == 'default_droop_three'
                            ? const SizedBox.shrink()
                            : pickupDropCard(
                                title: "Drop To",
                                name: state.dropCustomerName3 ??
                                    'Drop 3 Recipient',
                                address: state.dropAddress3!,
                                phone: state.dropCustomerNumber3!,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => SetPickUpLocationScreen
                                          .fromNavigationData(
                                        choseAddressType: 'drop_three',
                                        isDropThree: true,
                                        title: 'Set Drop Location',
                                      ),
                                    ),
                                  );
                                },
                                onChange: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => SetPickUpLocationScreen
                                          .fromNavigationData(
                                        choseAddressType: 'drop_three',
                                        isDropThree: true,
                                        title: 'Set Drop Location',
                                      ),
                                    ),
                                  );
                                },
                              ),
                        state.dropAddress4 == 'default_droop_four'
                            ? const SizedBox.shrink()
                            : pickupDropCard(
                                title: "Drop To",
                                name: state.dropCustomerName4 ??
                                    'Drop 4 Recipient',
                                address: state.dropAddress4!,
                                phone: state.dropCustomerNumber4!,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => SetPickUpLocationScreen
                                          .fromNavigationData(
                                        choseAddressType: 'default_droop_four',
                                        isDropThree: true,
                                        title: 'Set Drop Location',
                                      ),
                                    ),
                                  );
                                },
                                onChange: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => SetPickUpLocationScreen
                                          .fromNavigationData(
                                        choseAddressType: 'default_droop_four',
                                        isDropThree: true,
                                        title: 'Set Drop Location',
                                      ),
                                    ),
                                  );
                                },
                              ),
                        const SizedBox(
                          height: 10,
                        ), //
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    state.goodsType == "non_of_goods"
                        ? InkWell(
                            onTap: () {
                              context
                                  .read<PickAndDropDetailsCubit>()
                                  .initializeGoodsDetails();
                              context
                                  .read<PickAndDropDetailsCubit>()
                                  .selectItem(-1);
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          const GoodsTypesScreen()));
                            },
                            child: GoodsTypeWidget(
                              goodsType: "Goods Type",
                              goodsColor: ApplicationColours.lightGrey,
                            ),
                          )
                        : InkWell(
                            onTap: () {
                              /*     context
                                .read<PickAndDropDetailsCubit>()
                                .initializeGoodsDetails();*/

                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          const GoodsTypesScreen()));
                            },
                            child: GoodsTypeWidget(
                              goodsType: state.goodsType.toString(),
                              goodsColor: ApplicationColours.blackColor,
                            ),
                          ),
                    BlocBuilder<RideAddressListCubit, RideAddressListState>(
                      builder: (context, savedRideState) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 10, bottom: 15),
                          child: savedRideState.savedRides != null &&
                                  savedRideState.savedRides!.data.isNotEmpty
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 0, vertical: 5),
                                      child: CommonProximaNovaTextWidget(
                                        text: "Past Rides",
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    ListView.builder(
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: savedRideState
                                          .savedRides!.data.length,
                                      itemBuilder: (context, index) {
                                        Data addressList = savedRideState
                                            .savedRides!.data[index];
                                        return Column(
                                          children: [
                                            ListTile(
                                              minLeadingWidth: 20,
                                              onTap: () {
                                                BlocProvider.of<
                                                            PickAndDropDetailsCubit>(
                                                        context)
                                                    .setGoodsType(
                                                  goods: addressList.goodsType,
                                                );
                                                BlocProvider.of<
                                                            PickAndDropDetailsCubit>(
                                                        context)
                                                    .setPickUpLocation(
                                                        address: addressList
                                                            .fromLocation,
                                                        latitude: double.parse(
                                                            addressList
                                                                .sourceLatitude),
                                                        longitude: double.parse(
                                                            addressList
                                                                .sourceLongitude),
                                                        customerName:
                                                            addressList
                                                                .someoneName,
                                                        customerNumber:
                                                            addressList
                                                                .someoneMobile);
                                                for (int i = 0;
                                                    i <
                                                        addressList
                                                            .destinationLatlngAr
                                                            .length;
                                                    i++) {
                                                  if (i == 0) {
                                                    BlocProvider.of<PickAndDropDetailsCubit>(context).setDropLocation(
                                                        addressDrop1: addressList
                                                            .destinationLatlngAr[
                                                                i]
                                                            .address,
                                                        latitudeDrop1: double
                                                            .parse(addressList
                                                                .destinationLatlngAr[
                                                                    i]
                                                                .lat),
                                                        longitudeDrop1: double
                                                            .parse(addressList
                                                                .destinationLatlngAr[
                                                                    i]
                                                                .lng),
                                                        customerNameDrop1: addressList
                                                            .destinationLatlngAr[
                                                                i]
                                                            .personName,
                                                        customerNumberDrop1:
                                                            addressList
                                                                .destinationLatlngAr[i]
                                                                .personNumber);
                                                  }
                                                  if (i == 1) {
                                                    BlocProvider.of<PickAndDropDetailsCubit>(context).setDropTwoLocation(
                                                        addressDrop2: addressList
                                                            .destinationLatlngAr[
                                                                i]
                                                            .address,
                                                        latitudeDrop2: double
                                                            .parse(addressList
                                                                .destinationLatlngAr[
                                                                    i]
                                                                .lat),
                                                        longitudeDrop2: double
                                                            .parse(addressList
                                                                .destinationLatlngAr[
                                                                    i]
                                                                .lng),
                                                        customerNameDrop2: addressList
                                                            .destinationLatlngAr[
                                                                i]
                                                            .personName,
                                                        customerNumberDrop2:
                                                            addressList
                                                                .destinationLatlngAr[i]
                                                                .personNumber);
                                                  }
                                                  if (i == 2) {
                                                    BlocProvider.of<PickAndDropDetailsCubit>(context).setDropThreeLocation(
                                                        addressDrop3: addressList
                                                            .destinationLatlngAr[
                                                                i]
                                                            .address,
                                                        latitudeDrop3: double
                                                            .parse(addressList
                                                                .destinationLatlngAr[
                                                                    i]
                                                                .lat),
                                                        longitudeDrop3: double
                                                            .parse(addressList
                                                                .destinationLatlngAr[
                                                                    i]
                                                                .lng),
                                                        customerNameDrop3:
                                                            addressList
                                                                .destinationLatlngAr[
                                                                    i]
                                                                .personName,
                                                        customerNumberDrop3:
                                                            addressList
                                                                .destinationLatlngAr[i]
                                                                .personNumber);
                                                  }
                                                  if (i == 3) {
                                                    BlocProvider.of<PickAndDropDetailsCubit>(context).setDropFourLocation(
                                                        addressDrop4: addressList
                                                            .destinationLatlngAr[
                                                                i]
                                                            .address,
                                                        latitudeDrop4: double
                                                            .parse(addressList
                                                                .destinationLatlngAr[
                                                                    i]
                                                                .lat),
                                                        longitudeDrop4: double
                                                            .parse(addressList
                                                                .destinationLatlngAr[
                                                                    i]
                                                                .lng),
                                                        customerNameDrop4:
                                                            addressList
                                                                .destinationLatlngAr[
                                                                    i]
                                                                .personName,
                                                        customerNumberDrop4:
                                                            addressList
                                                                .destinationLatlngAr[i]
                                                                .personNumber);
                                                  }
                                                }

                                                context
                                                    .read<
                                                        PickAndDropDetailsCubit>()
                                                    .fetchNearData();
                                              },
                                              subtitle: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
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
                                                        child:
                                                            CommonProximaNovaTextWidget(
                                                          text: addressList
                                                              .fromLocation,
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
                                                        PNGAssetsImages
                                                            .otherAddress,
                                                        height: 15,
                                                        width: 15,
                                                      ),
                                                      5.pw,
                                                      Expanded(
                                                        child:
                                                            CommonProximaNovaTextWidget(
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
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 3,
                                                        vertical: 2),
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                    border: Border.all(
                                                        color: Colors
                                                            .grey.shade200)),
                                                child: GestureDetector(
                                                  onTap: () {
                                                    BlocProvider.of<
                                                                PickAndDropDetailsCubit>(
                                                            context)
                                                        .setGoodsType(
                                                      goods:
                                                          addressList.goodsType,
                                                    );
                                                    BlocProvider.of<
                                                                PickAndDropDetailsCubit>(
                                                            context)
                                                        .setPickUpLocation(
                                                            address: addressList
                                                                .fromLocation,
                                                            latitude: double
                                                                .parse(addressList
                                                                    .sourceLatitude),
                                                            longitude: double.parse(
                                                                addressList
                                                                    .sourceLongitude),
                                                            customerName:
                                                                addressList
                                                                    .someoneName,
                                                            customerNumber:
                                                                addressList
                                                                    .someoneMobile);
                                                    for (int i = 0;
                                                        i <
                                                            addressList
                                                                .destinationLatlngAr
                                                                .length;
                                                        i++) {
                                                      if (i == 0) {
                                                        BlocProvider.of<PickAndDropDetailsCubit>(context).setDropLocation(
                                                            addressDrop1:
                                                                addressList
                                                                    .destinationLatlngAr[
                                                                        i]
                                                                    .address,
                                                            latitudeDrop1: double
                                                                .parse(addressList
                                                                    .destinationLatlngAr[
                                                                        i]
                                                                    .lat),
                                                            longitudeDrop1:
                                                                double.parse(
                                                                    addressList
                                                                        .destinationLatlngAr[
                                                                            i]
                                                                        .lng),
                                                            customerNameDrop1:
                                                                addressList
                                                                    .destinationLatlngAr[
                                                                        i]
                                                                    .personName,
                                                            customerNumberDrop1:
                                                                addressList
                                                                    .destinationLatlngAr[i]
                                                                    .personNumber);
                                                      }
                                                      if (i == 1) {
                                                        BlocProvider.of<PickAndDropDetailsCubit>(context).setDropTwoLocation(
                                                            addressDrop2:
                                                                addressList
                                                                    .destinationLatlngAr[
                                                                        i]
                                                                    .address,
                                                            latitudeDrop2: double
                                                                .parse(addressList
                                                                    .destinationLatlngAr[
                                                                        i]
                                                                    .lat),
                                                            longitudeDrop2:
                                                                double.parse(
                                                                    addressList
                                                                        .destinationLatlngAr[
                                                                            i]
                                                                        .lng),
                                                            customerNameDrop2:
                                                                addressList
                                                                    .destinationLatlngAr[
                                                                        i]
                                                                    .personName,
                                                            customerNumberDrop2:
                                                                addressList
                                                                    .destinationLatlngAr[i]
                                                                    .personNumber);
                                                      }
                                                      if (i == 2) {
                                                        BlocProvider.of<PickAndDropDetailsCubit>(context).setDropThreeLocation(
                                                            addressDrop3:
                                                                addressList
                                                                    .destinationLatlngAr[
                                                                        i]
                                                                    .address,
                                                            latitudeDrop3: double
                                                                .parse(addressList
                                                                    .destinationLatlngAr[
                                                                        i]
                                                                    .lat),
                                                            longitudeDrop3:
                                                                double.parse(
                                                                    addressList
                                                                        .destinationLatlngAr[
                                                                            i]
                                                                        .lng),
                                                            customerNameDrop3:
                                                                addressList
                                                                    .destinationLatlngAr[
                                                                        i]
                                                                    .personName,
                                                            customerNumberDrop3:
                                                                addressList
                                                                    .destinationLatlngAr[i]
                                                                    .personNumber);
                                                      }
                                                      if (i == 3) {
                                                        BlocProvider.of<PickAndDropDetailsCubit>(context).setDropFourLocation(
                                                            addressDrop4:
                                                                addressList
                                                                    .destinationLatlngAr[
                                                                        i]
                                                                    .address,
                                                            latitudeDrop4: double
                                                                .parse(addressList
                                                                    .destinationLatlngAr[
                                                                        i]
                                                                    .lat),
                                                            longitudeDrop4:
                                                                double.parse(
                                                                    addressList
                                                                        .destinationLatlngAr[
                                                                            i]
                                                                        .lng),
                                                            customerNameDrop4:
                                                                addressList
                                                                    .destinationLatlngAr[
                                                                        i]
                                                                    .personName,
                                                            customerNumberDrop4:
                                                                addressList
                                                                    .destinationLatlngAr[i]
                                                                    .personNumber);
                                                      }
                                                    }

                                                    context
                                                        .read<
                                                            PickAndDropDetailsCubit>()
                                                        .fetchNearData();
                                                  },
                                                  child: const Icon(
                                                    Icons.replay_outlined,
                                                    size: 18,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            if (index + 1 !=
                                                savedRideState
                                                    .savedRides!.data.length)
                                              7.ph,
                                            if (index + 1 !=
                                                savedRideState
                                                    .savedRides!.data.length)
                                              const CommonDottedWidget(),
                                          ],
                                        );
                                      },
                                    )
                                  ],
                                )
                              : Container(),
                        );
                      },
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    const KeepInMindWidget(),
                    const SizedBox(
                      height: 150,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget pickupDropCard({
    required String title,
    required String name,
    required String address,
    required String phone,
    required VoidCallback onTap,
    required VoidCallback onChange,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: cardDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    title.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 11,
                      letterSpacing: 1,
                      color: Colors.grey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: onChange,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        "Change",
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                address,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(Icons.call, size: 16, color: Colors.grey),
                  const SizedBox(width: 6),
                  Text(
                    phone,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  BoxDecoration cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }

  Widget locationDot({required Color color}) {
    return Container(
      margin: const EdgeInsets.only(top: 2),
      height: 100,
      width: 10,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }

  Widget dottedLine({double height = 90}) {
    return SizedBox(
      height: height,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          6,
          (_) => Container(
            width: 2,
            height: 8,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
      ),
    );
  }
}
