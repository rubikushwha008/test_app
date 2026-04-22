import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:willcartfood/pick_drop_home/pick_and_drop_enter_details/screens/pick_drop_add_address_map_screen.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

import '../../../location/widgets/address_type_buttons.dart';
import '../../../utility/constant/application_colours.dart';
import '../../../utility/constant/assets_images.dart';
import '../../../widgets/common_text_widget.dart';
import '../../../widgets/dotted_line_widget.dart';
import '../../../widgets/list_shimmer_widget.dart';
import '../logic/address/cubit/pick_drop_address_cubit.dart';
import '../logic/pick_drop_details/cubit/pick_and_drop_details_cubit.dart';

class SetPickUpLocationScreen extends StatefulWidget {
  final bool? isPickUpAddress;
  final bool? isDropOne;
  final bool? isDropTwo;
  final bool? isDropThree;
  final String choseAddressType;
  final String title;

  const SetPickUpLocationScreen({
    super.key,
    this.isPickUpAddress,
    this.isDropOne,
    this.isDropTwo,
    this.isDropThree,
    required this.choseAddressType,
    required this.title,
  });

  factory SetPickUpLocationScreen.fromNavigationData({
    required String choseAddressType,
    bool isPickUpAddress = false,
    bool isDropOne = false,
    bool isDropTwo = false,
    bool isDropThree = false,
    required String title,
  }) {
    return SetPickUpLocationScreen(
      choseAddressType: choseAddressType,
      isPickUpAddress: isPickUpAddress,
      isDropOne: isDropOne,
      isDropTwo: isDropTwo,
      isDropThree: isDropThree,
      title: title,
    );
  }

  @override
  State<SetPickUpLocationScreen> createState() =>
      _SetPickUpLocationScreenState();
}

class _SetPickUpLocationScreenState extends State<SetPickUpLocationScreen> {
  @override
  void initState() {
    context
        .read<PickDropAddressCubit>()
        .fetchPickAddressListList(showLoading: true);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ApplicationColours.whiteColor,
      appBar: AppBar(
        backgroundColor: ApplicationColours.backgroundColor,
        elevation: 0,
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
        title: CommonProximaNovaTextWidget(
          text: widget.title,
          color: ApplicationColours.blackColor,
          fontSize: 15,
          fontWeight: FontWeight.w800,
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(100),
          child: Padding(
            padding: const EdgeInsets.only(left: 8, right: 8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () {
                    if (widget.choseAddressType == 'pick_up_location') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const PickAndDropMapAddressScreen(
                                  isPickUpAddress: true,
                                  choseAddressType: 'pick_up_location',
                                )),
                      );
                    } else if (widget.choseAddressType == 'drop1') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const PickAndDropMapAddressScreen(
                                    isDropOneAddress: true,
                                    isPickUpAddress: false,
                                    choseAddressType: 'drop1')),
                      );
                    } else if (widget.choseAddressType == 'drop_two') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const PickAndDropMapAddressScreen(
                                    isDropOneAddress: true,
                                    isPickUpAddress: false,
                                    choseAddressType: 'drop_two')),
                      );
                    } else if (widget.choseAddressType == 'drop_three') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const PickAndDropMapAddressScreen(
                                    isDropOneAddress: true,
                                    isPickUpAddress: false,
                                    choseAddressType: 'drop_three')),
                      );
                    } else if (widget.choseAddressType ==
                        'default_droop_four') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const PickAndDropMapAddressScreen(
                                    isDropOneAddress: true,
                                    isPickUpAddress: false,
                                    choseAddressType: 'default_droop_four')),
                      );
                    }
                  },
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: ApplicationColours.borderGray,
                          width: 1.0), // Add black border here
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5.0),
                      child: Padding(
                        padding: const EdgeInsets.only(right: 5, left: 5),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CommonProximaNovaTextWidget(
                              text: 'Set Location from map',
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey.shade700,
                            ),
                            Image.asset(
                              'assets/pick_and_drop/current_pin.png',
                              height: 20,
                              width: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                const CommonProximaNovaTextWidget(
                  text: 'Add Places',
                  color: ApplicationColours.blackColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
                const SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 4,
                      child: AddressTypeButtons(
                        image: 'assets/images/home.png',
                        type: 'Home',
                        isSelected: false,
                        onTapType: () {
                          if (widget.choseAddressType == 'pick_up_location') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const PickAndDropMapAddressScreen(
                                        isAddAddress: true,
                                        isPickUpAddress: false,
                                        addressType: 'Home',
                                        choseAddressType: 'pick_up_location',
                                      )),
                            );
                          } else if (widget.choseAddressType == 'drop1') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const PickAndDropMapAddressScreen(
                                        isAddAddress: true,
                                        isPickUpAddress: false,
                                        isDropOneAddress: true,
                                        addressType: 'Home',
                                        choseAddressType: 'drop1',
                                      )),
                            );
                          } else if (widget.choseAddressType == 'drop_two') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const PickAndDropMapAddressScreen(
                                        isAddAddress: true,
                                        isPickUpAddress: false,
                                        isDropOneAddress: true,
                                        addressType: 'Home',
                                        choseAddressType: 'drop_two',
                                      )),
                            );
                          } else if (widget.choseAddressType == 'drop_three') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const PickAndDropMapAddressScreen(
                                        isAddAddress: true,
                                        isPickUpAddress: false,
                                        isDropOneAddress: true,
                                        addressType: 'Home',
                                        choseAddressType: 'drop_three',
                                      )),
                            );
                          } else if (widget.choseAddressType ==
                              'default_droop_four') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const PickAndDropMapAddressScreen(
                                        isAddAddress: true,
                                        isPickUpAddress: false,
                                        isDropOneAddress: true,
                                        addressType: 'Home',
                                        choseAddressType: 'default_droop_four',
                                      )),
                            );
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 4,
                      child: AddressTypeButtons(
                        image: 'assets/images/workplace.png',
                        type: 'Work',
                        isSelected: false,
                        onTapType: () {
                          if (widget.choseAddressType == 'pick_up_location') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const PickAndDropMapAddressScreen(
                                        isAddAddress: true,
                                        isPickUpAddress: false,
                                        addressType: 'Work',
                                        choseAddressType: 'pick_up_location',
                                      )),
                            );
                          } else if (widget.choseAddressType == 'drop1') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const PickAndDropMapAddressScreen(
                                        isAddAddress: true,
                                        isPickUpAddress: false,
                                        isDropOneAddress: true,
                                        addressType: 'Work',
                                        choseAddressType: 'drop1',
                                      )),
                            );
                          } else if (widget.choseAddressType == 'drop_two') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const PickAndDropMapAddressScreen(
                                        isAddAddress: true,
                                        isPickUpAddress: false,
                                        isDropOneAddress: true,
                                        addressType: 'Work',
                                        choseAddressType: 'drop_two',
                                      )),
                            );
                          } else if (widget.choseAddressType == 'drop_three') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const PickAndDropMapAddressScreen(
                                        isAddAddress: true,
                                        isPickUpAddress: false,
                                        isDropOneAddress: true,
                                        addressType: 'Work',
                                        choseAddressType: 'drop_three',
                                      )),
                            );
                          } else if (widget.choseAddressType ==
                              'default_droop_four') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const PickAndDropMapAddressScreen(
                                        isAddAddress: true,
                                        isPickUpAddress: false,
                                        isDropOneAddress: true,
                                        addressType: 'Work',
                                        choseAddressType: 'default_droop_four',
                                      )),
                            );
                          }
                          //  Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //       builder: (context) =>
                          //           const PickAndDropMapAddressScreen(
                          //               isAddAddress: true,
                          //             isPickUpAddress: true,
                          //             addressType: 'Work',
                          //             choseAddressType: 'pick_up_location',
                          //           )),
                          // );
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 4,
                      child: AddressTypeButtons(
                        image: 'assets/images/otheraddress.png',
                        type: 'Other',
                        isSelected: false,
                        onTapType: () {
                          if (widget.choseAddressType == 'pick_up_location') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const PickAndDropMapAddressScreen(
                                        isAddAddress: true,
                                        isPickUpAddress: false,
                                        addressType: 'Other',
                                        choseAddressType: 'pick_up_location',
                                      )),
                            );
                          } else if (widget.choseAddressType == 'drop1') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const PickAndDropMapAddressScreen(
                                        isAddAddress: true,
                                        isPickUpAddress: false,
                                        isDropOneAddress: true,
                                        addressType: 'Other',
                                        choseAddressType: 'drop1',
                                      )),
                            );
                          } else if (widget.choseAddressType == 'drop_two') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const PickAndDropMapAddressScreen(
                                        isAddAddress: true,
                                        isPickUpAddress: false,
                                        isDropOneAddress: true,
                                        addressType: 'Other',
                                        choseAddressType: 'drop_two',
                                      )),
                            );
                          } else if (widget.choseAddressType == 'drop_three') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const PickAndDropMapAddressScreen(
                                        isAddAddress: true,
                                        isPickUpAddress: false,
                                        isDropOneAddress: true,
                                        addressType: 'Other',
                                        choseAddressType: 'drop_three',
                                      )),
                            );
                          } else if (widget.choseAddressType ==
                              'default_droop_four') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const PickAndDropMapAddressScreen(
                                        isAddAddress: true,
                                        isPickUpAddress: false,
                                        isDropOneAddress: true,
                                        addressType: 'Other',
                                        choseAddressType: 'default_droop_four',
                                      )),
                            );
                          }
                          //  Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //       builder: (context) =>
                          //           const PickAndDropMapAddressScreen(
                          //             isAddAddress: true,
                          //             isPickUpAddress: true,
                          //             addressType: 'Other',
                          //             choseAddressType: 'pick_up_location',
                          //           )),
                          // );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              // GoRouter.of(context).pushNamed(PickAndDropMapAddressScreen.routeName);
            },
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 8),
              child: CommonProximaNovaTextWidget(
                text: 'Saved Places',
                color: ApplicationColours.blackColor,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          BlocBuilder<PickDropAddressCubit, PickDropAddressState>(
            builder: (context, addDeleteAddressState) {
              if (addDeleteAddressState.dataLoading) {
                return const ListLoadShimmerWidget();
              } else if (addDeleteAddressState.errorpickAddressData != null) {
                return CommonProximaNovaTextWidget(
                    text:
                        addDeleteAddressState.errorpickAddressData.toString());
              } else {
                final address = addDeleteAddressState
                    .pickAndDropAddressListModel.pickUpAddressModel;
                return address.isEmpty
                    ? Center(
                        child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          100.ph,
                          SvgPicture.asset(SVGAssetsImages.noOrders),
                          5.ph,
                          const CommonProximaNovaTextWidget(
                              text: 'No Address Found Please Add ONE!'),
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
                                BlocBuilder<PickAndDropDetailsCubit,
                                    PickAndDropDetailsState>(
                                  builder: (context, pickAndDropDetailsState) {
                                    return InkWell(
                                      onTap: () async {
                                        if (widget.isPickUpAddress == true) {
                                          BlocProvider.of<
                                                      PickAndDropDetailsCubit>(
                                                  context)
                                              .setPickUpLocation(
                                            address: address[index].address,
                                            latitude: double.parse(
                                                address[index].latitude),
                                            longitude: double.parse(
                                                address[index].longitude),
                                            customerName:
                                                address[index].customerName,
                                            customerNumber:
                                                address[index].contactNumber,
                                          );
                                        } else {
                                          if (widget.choseAddressType ==
                                              'drop_two') {
                                            BlocProvider.of<
                                                        PickAndDropDetailsCubit>(
                                                    context)
                                                .setDropTwoLocation(
                                              addressDrop2:
                                                  address[index].address,
                                              latitudeDrop2: double.parse(
                                                  address[index].latitude),
                                              longitudeDrop2: double.parse(
                                                  address[index].longitude),
                                              customerNameDrop2:
                                                  address[index].customerName,
                                              customerNumberDrop2:
                                                  address[index].contactNumber,
                                            );
                                          } else if (widget.choseAddressType ==
                                              'drop_three') {
                                            BlocProvider.of<
                                                        PickAndDropDetailsCubit>(
                                                    context)
                                                .setDropThreeLocation(
                                              addressDrop3:
                                                  address[index].address,
                                              latitudeDrop3: double.parse(
                                                  address[index].latitude),
                                              longitudeDrop3: double.parse(
                                                  address[index].longitude),
                                              customerNameDrop3:
                                                  address[index].customerName,
                                              customerNumberDrop3:
                                                  address[index].contactNumber,
                                            );
                                          } else if (widget.choseAddressType ==
                                              'default_droop_four') {
                                            BlocProvider.of<
                                                        PickAndDropDetailsCubit>(
                                                    context)
                                                .setDropFourLocation(
                                              addressDrop4:
                                                  address[index].address,
                                              latitudeDrop4: double.parse(
                                                  address[index].latitude),
                                              longitudeDrop4: double.parse(
                                                  address[index].longitude),
                                              customerNameDrop4:
                                                  address[index].customerName,
                                              customerNumberDrop4:
                                                  address[index].contactNumber,
                                            );
                                          } else {
                                            BlocProvider.of<
                                                        PickAndDropDetailsCubit>(
                                                    context)
                                                .setDropLocation(
                                              addressDrop1:
                                                  address[index].address,
                                              latitudeDrop1: double.parse(
                                                  address[index].latitude),
                                              longitudeDrop1: double.parse(
                                                  address[index].longitude),
                                              customerNameDrop1:
                                                  address[index].customerName,
                                              customerNumberDrop1:
                                                  address[index].contactNumber,
                                            );
                                          }
                                        }

                                        Navigator.pop(context);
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
                                                    : PNGAssetsImages
                                                        .otherAddress,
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
                                                text:
                                                    address[index].addressType,
                                                color: ApplicationColours
                                                    .blackColor,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                              SizedBox(
                                                width: 252,
                                                child:
                                                    CommonProximaNovaTextWidget(
                                                  text: address[index].address,
                                                  color: ApplicationColours
                                                      .blackColor,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 13,
                                                ),
                                              ),
                                              6.ph,
                                              Row(
                                                children: [
                                                  Image.asset(
                                                    'assets/pick_and_drop/profile_icon.png',
                                                    height: 15,
                                                    width: 15,
                                                  ),
                                                  CommonProximaNovaTextWidget(
                                                    text:
                                                        ' ${address[index].customerName} | ${address[index].contactNumber} ',
                                                    color: ApplicationColours
                                                        .blackColor,
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                          IconButton(
                                              onPressed: addDeleteAddressState
                                                      .deleteLoading
                                                  ? () {}
                                                  : () {
                                                      context
                                                          .read<
                                                              PickDropAddressCubit>()
                                                          .deleteAddress(
                                                              address[index]
                                                                  .id);
                                                    },
                                              icon: const Icon(
                                                Icons.delete_outline_rounded,
                                                size: 17,
                                                color: ApplicationColours
                                                    .redTextColor,
                                              )),
                                        ],
                                      ),
                                    );
                                  },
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
