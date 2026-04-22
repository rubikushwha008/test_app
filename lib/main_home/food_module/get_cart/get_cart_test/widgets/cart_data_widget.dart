import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/location/logic/add_delete_address/cubit/add_delete_address_cubit.dart';
import 'package:willcartfood/location/screens/add_address_from_map.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/cms_data_cubit.dart';
import 'package:willcartfood/main_home/accounts/screens/cancel_policy_screen.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';
import 'package:willcartfood/main_home/food_module/get_cart/cart_hold_values.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/logic/get_cart_test/get_cart_test_cubit.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/model/get_cart_test_model.dart';
import 'package:willcartfood/main_home/food_module/get_cart/model/cart_data_model.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/utility/tools/shared_preference_manager.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/dotted_line_widget.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';

import '../../../food_categories/restaurant_view/screen/restaurant_view.dart';

final authPref = AuthenticationTokenSharedPref();

class CartAppWidget extends StatelessWidget {
  final GetCartTestModel cartData;
  final String fromScreen;
  const CartAppWidget(
      {super.key, required this.cartData, required this.fromScreen});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      shape: const OutlineInputBorder(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(25),
              bottomRight: Radius.circular(25)),
          borderSide: BorderSide.none),
      toolbarHeight: 100,
      backgroundColor: ApplicationColours.mainColor,
      title: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          15.ph,
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              15.pw,
              InkWell(
                onTap: () {
                  print(fromScreen);
                  if (fromScreen == 'home') {
                    Navigator.pop(context);
                  } else if (fromScreen == 'restarunt_view') {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => RestaurantViewScreen(
                                  arguments:
                                      cartData.data!.restaurantInfo.seoUrl,
                                  fromRoute: 'cart_view',
                                )));
                  } else {
                    // Navigator.pop(context);
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => RestaurantViewScreen(
                                arguments: cartData.data!.restaurantInfo.seoUrl,
                                fromRoute: 'cart_view')));
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: const Color(0xffECECEC),
                      borderRadius: BorderRadius.circular(6)),
                  height: 30,
                  width: 30,
                  child: const Icon(
                    Icons.chevron_left,
                    color: ApplicationColours.darkColor,
                  ),
                ),
              ),
              8.pw,
              const Text(
                "My Cart",
                style: TextStyle(
                  color: ApplicationColours.whiteColor,
                  fontSize: 16,
                  fontFamily: ApplicationFont.manropeFontFamily,
                  fontWeight: FontWeight.w700,
                ),
              )
            ],
          ),
          10.ph,
          const Divider(
            color: ApplicationColours.blackColor,
            height: 0,
            thickness: 0.5,
            endIndent: 16,
            indent: 16,
          ),
          9.ph,
          Row(
            children: [
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Image.asset(
                      'assets/images/cart_location.png',
                      width: 16.09,
                      height: 16,
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: MediaQuery.of(context).size.width *
                          0.35, // Adjust width according to your layout
                      child: Padding(
                        padding: const EdgeInsets.only(right: 5.0),
                        child: Text(
                          '${cartData.data?.restaurantInfo.name}',
                          maxLines: 1,
                          style: const TextStyle(
                            overflow: TextOverflow.ellipsis,
                            color: ApplicationColours.whiteColor,
                            fontSize: 14,
                            fontFamily: ApplicationFont.manropeFontFamily,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              Container(
                color: ApplicationColours.whiteColor,
                width: 0.5,
                height: 23,
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(width: 8),
                    SizedBox(
                      width: MediaQuery.of(context).size.width *
                          0.35, // Adjust width according to your layout
                      child: Text(
                        '${cartData.data?.restaurantInfo.displayAddress}',
                        maxLines: 1,
                        style: const TextStyle(
                          overflow: TextOverflow.ellipsis,
                          color: ApplicationColours.whiteColor,
                          fontSize: 14,
                          fontFamily: ApplicationFont.manropeFontFamily,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
          10.ph,
        ],
      ),
    );
  }
}

class GetAddressWidget extends StatefulWidget {
  final dynamic loadingCardData;
  final String tip;
  final TextEditingController changeAddress;
  const GetAddressWidget(
      {super.key,
      required this.loadingCardData,
      required this.tip,
      required this.changeAddress});

  @override
  State<GetAddressWidget> createState() => _GetAddressWidgetState();
}

class _GetAddressWidgetState extends State<GetAddressWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddDeleteAddressCubit, AddDeleteAddressState>(
      builder: (context, state) {
        print(state);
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
              children: [
                15.ph,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    children: [
                      Text(
                        'Choose Delivery Address',
                        style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: ApplicationColours.headingColor),
                      ),
                      const Spacer(),
                      Align(
                        alignment: Alignment.centerRight,
                        child: InkWell(
                          onTap: () => Navigator.pop(context),
                          child: Card(
                            shape: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  30,
                                ),
                                borderSide: BorderSide.none),
                            child: const Padding(
                              padding: EdgeInsets.all(3),
                              child: Icon(
                                Icons.close,
                                color: ApplicationColours.darkColor,
                                size: 18,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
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
        if (state.addreseslist.isNotEmpty) {
          if (state.addreseslist.length < 3) {
            return Container(
              decoration: const ShapeDecoration(
                color: ApplicationColours.whiteColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5),
                          child: Text(
                            'Choose Delivery Address',
                            style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: ApplicationColours.headingColor),
                          ),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(right: 0),
                          child: InkWell(
                            child: Card(
                              shape: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    30,
                                  ),
                                  borderSide: BorderSide.none),
                              child: const Padding(
                                padding: EdgeInsets.all(3),
                                child: Icon(
                                  Icons.close,
                                  color: ApplicationColours.darkColor,
                                  size: 18,
                                ),
                              ),
                            ),
                            onTap: () {
                              Navigator.pop(context);
                            },
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 0, bottom: 15),
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: const ScrollPhysics(),
                        itemCount: state.addreseslist.length,
                        itemBuilder: (context, index) {
                          final addressList = state.addreseslist[index];
                          return Column(
                            children: [
                              ListTile(
                                onTap: () {
                                  setState(() {
                                    CartTempHoldValues
                                            .appliedCustomerAddressId =
                                        addressList.id;
                                  });

                                  CartTempHoldValues.appliedCustomerAddressId =
                                      addressList.id;
                                  context
                                      .read<GetCartTestCubit>()
                                      .fetchCartTestData(
                                          smile: CartTempHoldValues
                                              .appliedSmileAmount,
                                          cookingRequests: CartTempHoldValues
                                              .cookingRequests,
                                          customerAddressId: addressList.id,
                                          addressChanged: true,
                                          getcartloadingData:
                                              widget.loadingCardData,
                                          tipAmount: widget.tip,
                                          dataLoading: true,
                                          donation: CartTempHoldValues
                                              .appliedDonationAmount);

                                  widget.changeAddress.text =
                                      addressList.address;
                                  authPref.storeTempCartAddress(
                                      cartAddressKey:
                                          SharedPreferenceKeys.cartAddress,
                                      cartAddress: widget.changeAddress.text);
                                  Navigator.pop(context);
                                },
                                leading: Image.asset(
                                  addressList.addressType == 'Home'
                                      ? PNGAssetsImages.homepng
                                      : addressList.addressType == "Work"
                                          ? PNGAssetsImages.workPlace
                                          : PNGAssetsImages.otherAddress,
                                  height: 30,
                                  width: 30,
                                ),
                                title: Text(
                                  addressList.addressType,
                                  style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      color: ApplicationColours.headingColor),
                                ),
                                subtitle: Text(
                                  addressList.address,
                                  style: const TextStyle(
                                    fontSize: 14,
                                  ),
                                ),
                                trailing: const Icon(Icons.chevron_right),
                              ),
                              7.ph,
                              const CommonDottedWidget(),
                            ],
                          );
                        },
                      ),
                    ),
                    ListTile(
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) =>
                                const SearchAddAddressScreen(fromCart: 'yes')));
                      },
                      leading: Image.asset(
                        'assets/home_page/Group 1412 (1).png',
                        height: 30,
                        width: 30,
                      ),
                      title: Text(
                        'Add New Address',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: ApplicationColours.headingColor),
                      ),
                      trailing: const Icon(Icons.chevron_right),
                    ),
                  ],
                ),
              ),
            );
          } else {
            return Scaffold(
              appBar: AppBar(
                backgroundColor: Colors.white,
                shadowColor: Colors.transparent,
                automaticallyImplyLeading: false,
                leadingWidth: 0,
                title: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  child: Text(
                    'Choose Delivery Address',
                    style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: ApplicationColours.headingColor),
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 15),
                    child: InkWell(
                      child: const Padding(
                        padding: EdgeInsets.all(3),
                        child: Icon(
                          Icons.close,
                          color: ApplicationColours.darkColor,
                          size: 18,
                        ),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
              body: Padding(
                padding: const EdgeInsets.only(top: 0, bottom: 15),
                child: state.addreseslist.isNotEmpty
                    ? ListView.builder(
                        shrinkWrap: true,
                        physics: const ScrollPhysics(),
                        itemCount: state.addreseslist.length,
                        itemBuilder: (context, index) {
                          final addressList = state.addreseslist[index];
                          return Column(
                            children: [
                              ListTile(
                                onTap: () {
                                  setState(() {
                                    CartTempHoldValues
                                            .appliedCustomerAddressId =
                                        addressList.id;
                                  });

                                  CartTempHoldValues.appliedCustomerAddressId =
                                      addressList.id;
                                  context
                                      .read<GetCartTestCubit>()
                                      .fetchCartTestData(
                                          smile: CartTempHoldValues
                                              .appliedSmileAmount,
                                          cookingRequests: CartTempHoldValues
                                              .cookingRequests,
                                          customerAddressId: addressList.id,
                                          addressChanged: true,
                                          getcartloadingData:
                                              widget.loadingCardData,
                                          tipAmount: widget.tip,
                                          dataLoading: true,
                                          donation: CartTempHoldValues
                                              .appliedDonationAmount);

                                  widget.changeAddress.text =
                                      addressList.address;
                                  authPref.storeTempCartAddress(
                                      cartAddressKey:
                                          SharedPreferenceKeys.cartAddress,
                                      cartAddress: widget.changeAddress.text);
                                  Navigator.pop(context);
                                },
                                leading: Image.asset(
                                  addressList.addressType == 'Work'
                                      ? PNGAssetsImages.deliveryWork
                                      : addressList.addressType == 'Home'
                                          ? PNGAssetsImages.deliveryHome
                                          : 'assets/home_page/Group 889.png',
                                  height: 30,
                                  width: 30,
                                ),
                                title: Text(
                                  addressList.addressType,
                                  style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      color: ApplicationColours.headingColor),
                                ),
                                subtitle: Text(
                                  addressList.address,
                                  style: const TextStyle(
                                    fontSize: 14,
                                  ),
                                ),
                                trailing: const Icon(Icons.chevron_right),
                              ),
                              7.ph,
                              const CommonDottedWidget(),
                            ],
                          );
                        },
                      )
                    : const SizedBox.shrink(),
              ),
              bottomNavigationBar: ListTile(
                onTap: () {
                  Navigator.pop(context);
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) =>
                          const SearchAddAddressScreen(fromCart: 'yes')));
                },
                leading: Image.asset(
                  'assets/home_page/Group 1412 (1).png',
                  height: 30,
                  width: 30,
                ),
                title: Text(
                  'Add New Address',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: ApplicationColours.headingColor),
                ),
                trailing: const Icon(Icons.chevron_right),
              ),
            );
          }
        }

        return Container(
          decoration: const ShapeDecoration(
            color: ApplicationColours.whiteColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      child: Text(
                        'Choose Delivery Address',
                        style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: ApplicationColours.headingColor),
                      ),
                    ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.only(right: 0),
                      child: InkWell(
                        child: Card(
                          shape: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                30,
                              ),
                              borderSide: BorderSide.none),
                          child: const Padding(
                            padding: EdgeInsets.all(3),
                            child: Icon(
                              Icons.close,
                              color: ApplicationColours.darkColor,
                              size: 18,
                            ),
                          ),
                        ),
                        onTap: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 0, bottom: 15),
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const ScrollPhysics(),
                    itemCount: state.addreseslist.length,
                    itemBuilder: (context, index) {
                      final addressList = state.addreseslist[index];
                      return Column(
                        children: [
                          ListTile(
                            onTap: () {
                              setState(() {
                                CartTempHoldValues.appliedCustomerAddressId =
                                    addressList.id;
                              });

                              CartTempHoldValues.appliedCustomerAddressId =
                                  addressList.id;
                              context
                                  .read<GetCartTestCubit>()
                                  .fetchCartTestData(
                                      smile:
                                          CartTempHoldValues.appliedSmileAmount,
                                      cookingRequests:
                                          CartTempHoldValues.cookingRequests,
                                      customerAddressId: addressList.id,
                                      addressChanged: true,
                                      getcartloadingData:
                                          widget.loadingCardData,
                                      tipAmount: widget.tip,
                                      dataLoading: true,
                                      donation: CartTempHoldValues
                                          .appliedDonationAmount);

                              widget.changeAddress.text = addressList.address;
                              authPref.storeTempCartAddress(
                                  cartAddressKey:
                                      SharedPreferenceKeys.cartAddress,
                                  cartAddress: widget.changeAddress.text);
                              Navigator.pop(context);
                            },
                            leading: Image.asset(
                              addressList.addressType == 'Home'
                                  ? PNGAssetsImages.homepng
                                  : addressList.addressType == "Work"
                                      ? PNGAssetsImages.workPlace
                                      : PNGAssetsImages.otherAddress,
                              height: 30,
                              width: 30,
                            ),
                            title: Text(
                              addressList.addressType,
                              style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: ApplicationColours.headingColor),
                            ),
                            subtitle: Text(
                              addressList.address,
                              style: const TextStyle(
                                fontSize: 14,
                              ),
                            ),
                            trailing: const Icon(Icons.chevron_right),
                          ),
                          7.ph,
                          const CommonDottedWidget(),
                        ],
                      );
                    },
                  ),
                ),
                ListTile(
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) =>
                            const SearchAddAddressScreen(fromCart: 'yes')));
                  },
                  leading: Image.asset(
                    'assets/home_page/Group 1412 (1).png',
                    height: 30,
                    width: 30,
                  ),
                  title: Text(
                    'Add New Address',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: ApplicationColours.headingColor),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class CartItemCard extends StatelessWidget {
  final ValueNotifier<int> itemValueListenable;
  final CartItem valueData;
  final String cuisionType;
  final void Function()? removeTap;
  final void Function()? addTap;
  final int index;
  const CartItemCard(
      {super.key,
      required this.itemValueListenable,
      required this.valueData,
      required this.cuisionType,
      required this.removeTap,
      required this.addTap,
      required this.index});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: const [
              BoxShadow(
                color: ApplicationColours.shadowColor,
                blurRadius: 4,
                offset: Offset(0, 0),
                spreadRadius: 0,
              )
            ],
            borderRadius: BorderRadius.circular(10)),
        child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 110,
                width: 120,
                child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(10),
                      bottomLeft: Radius.circular(10),
                    ),
                    child: NetworkImageWidget(image: valueData.image)),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                        text: TextSpan(children: [
                      WidgetSpan(
                        child: valueData.foodType == "Veg"
                            ? Image.asset(
                                'assets/home_page/icon11.png',
                                height: 14,
                                width: 14,
                              )
                            : Image.asset(
                                'assets/images/nonveg.png',
                                height: 14,
                                width: 14,
                              ),
                      ),
                      WidgetSpan(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: SizedBox(
                            width: 155,
                            child: Text(
                              valueData.itemName,
                              maxLines: 2,
                              style: const TextStyle(
                                  fontSize: 14,
                                  overflow: TextOverflow.ellipsis),
                            ),
                          ),
                        ),
                      )
                    ])),
                    5.ph,
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width * 0.5,
                      child: CommonProximaNovaTextWidget(
                        text: cuisionType,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff707070),
                        maxLines: 2,
                        textOverflow: TextOverflow.ellipsis,
                      ),
                    ),
                    valueData.addOns.isEmpty
                        ? const SizedBox.shrink()
                        : Wrap(
                            direction: Axis.horizontal,
                            children: [
                              for (int i = 0; i < valueData.addOns.length; i++)
                                Text(
                                  (i + 1) == valueData.addOns.length
                                      ? "${valueData.addOns[i]["item_name"]}"
                                      : "${valueData.addOns[i]["item_name"]}, ",
                                  style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey.shade600),
                                ),
                            ],
                          ),
                    15.ph,
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.5,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ValueListenableBuilder(
                            valueListenable: itemValueListenable,
                            builder: (context, value, child) {
                              print(value);
                              return Container(
                                  height: 30,
                                  decoration: BoxDecoration(
                                    color: ApplicationColours.mainColor,
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      color: ApplicationColours.mainColor,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 5),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        InkWell(
                                          onTap: removeTap,
                                          child: const Icon(Icons.remove,
                                              size: 18, color: Colors.white),
                                        ),
                                        BlocBuilder<GetCartTestCubit,
                                            GetCartTestState>(
                                          builder: (context, state) {
                                            if (state
                                                is UpdateCartItemLoading) {
                                              if (state.mainIndex == index &&
                                                  state.dataLoading == false) {
                                                return const Padding(
                                                  padding: EdgeInsets.only(
                                                      left: 3.0, right: 3.0),
                                                  child: SizedBox(
                                                    width: 14,
                                                    height: 14,
                                                    child:
                                                        CircularProgressIndicator(
                                                            strokeWidth: 2.0,
                                                            color:
                                                                Colors.white),
                                                  ),
                                                );
                                              } else {
                                                return Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(horizontal: 8),
                                                  child: Text(
                                                    value.toString(),
                                                    style: const TextStyle(
                                                        fontSize: 14,
                                                        color:
                                                            ApplicationColours
                                                                .whiteColor),
                                                  ),
                                                );
                                              }
                                            } else {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 8),
                                                child: Text(
                                                  value.toString(),
                                                  style: const TextStyle(
                                                      fontSize: 14,
                                                      color: ApplicationColours
                                                          .whiteColor),
                                                ),
                                              );
                                            }
                                          },
                                        ),
                                        InkWell(
                                            onTap: addTap,
                                            child: const Icon(Icons.add,
                                                size: 18, color: Colors.white)),
                                      ],
                                    ),
                                  ));
                            },
                          ),
                          RichText(
                              textAlign: TextAlign.end,
                              text: TextSpan(children: [
                                TextSpan(
                                  text: "₹ ${valueData.totalAmount}",
                                  style: TextStyle(
                                    color: ApplicationColours.headingColor,
                                    fontSize: 14,
                                    fontFamily:
                                        ApplicationFont.manropeFontFamily,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                WidgetSpan(
                                    child: Padding(
                                  padding: const EdgeInsets.only(left: 10),
                                  child: valueData.totalAmount !=
                                          valueData.displayActualPrice
                                      ? Text(
                                          "₹${valueData.displayActualPrice}",
                                          style: const TextStyle(
                                              color:
                                                  Color.fromARGB(255, 0, 0, 0),
                                              fontSize: 10,
                                              fontFamily: ApplicationFont
                                                  .manropeFontFamily,
                                              fontWeight: FontWeight.w400,
                                              decoration:
                                                  TextDecoration.lineThrough),
                                        )
                                      : const SizedBox.shrink(),
                                ))
                              ]))
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ]),
      ),
    );
  }
}

class CommonDottedWidget extends StatelessWidget {
  const CommonDottedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: DottedLinePainter(),
      child: const SizedBox(
        width: double.infinity,
        height: 1,
      ),
    );
  }
}

class CancellationCardWidget extends StatelessWidget {
  final String cancelNote;
  const CancellationCardWidget({super.key, required this.cancelNote});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: const [
              BoxShadow(
                color: ApplicationColours.shadowColor,
                blurRadius: 4,
                offset: Offset(0, 0),
                spreadRadius: 0,
              )
            ],
            borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          child: BlocBuilder<CmsDataCubit, CmsDataState>(
            builder: (context, cmsDataState) {
              if (cmsDataState.cancelDataLoading) {
                return Column(
                  children: [
                    buildSimmer1(width: double.infinity, height: 50),
                    6.ph,
                    buildSimmer1(width: double.infinity, height: 30),
                  ],
                );
              } else if (cmsDataState.cancelerror != null) {
                return CommonProximaNovaTextWidget(
                    text: cmsDataState.cancelerror!);
              } else {
                final cmsdata = cmsDataState.cancelPolicyResponseModel!.page;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    RichText(
                        text: TextSpan(
                            text: 'Note: ',
                            style: TextStyle(
                                color: ApplicationColours.mainColor,
                                fontSize: 12),
                            children: [
                          // WidgetSpan(
                          //   child: HtmlWidget(
                          //     cancelNote,
                          //     textStyle: const TextStyle(
                          //       fontSize: 12,
                          //       fontWeight: FontWeight.w400,
                          //       fontFamily: 'ProximaNova',
                          //       color: Colors.black,
                          //     ),
                          //   ),
                          // )
                          TextSpan(
                              text:
                                  ' If a cancellation is made within ${cmsdata.duration} minute without the vendor accepting, a 100% refund will be issued. No refund will be given for cancellations made after  ${cmsdata.duration} minute',
                              style: const TextStyle(
                                  fontSize: 12,
                                  color: ApplicationColours.darkColor,
                                  height: 1.5))
                        ])),
                    10.ph,
                    InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const CancelPolicyScreen(type: 'cancel')));
                      },
                      child: Text(
                        'READ CANCELLATION POLICY',
                        style: TextStyle(
                          color: ApplicationColours.mainColor,
                          fontSize: 12,
                          fontFamily: ApplicationFont.manropeFontFamily,
                          fontWeight: FontWeight.w700,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    10.ph,
                  ],
                );
              }
            },
          ),
        ),
      ),
    );
  }
}

class TitleTextWidget extends StatelessWidget {
  final String title;
  final double fontsize;
  final Color? color;
  const TitleTextWidget(
      {super.key, required this.title, required this.fontsize, this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      child: Text(
        title,
        style: TextStyle(
            color: color ?? const Color(0xff494949),
            fontSize: fontsize,
            fontWeight: FontWeight.bold,
            fontFamily: ApplicationFont.poppinsFontFamily),
      ),
    );
  }
}

class BillingDetailsWidget extends StatelessWidget {
  final GetCartTestModel cartData;
  const BillingDetailsWidget({super.key, required this.cartData});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Card(
        color: ApplicationColours.whiteColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              PriceItemWidget(
                title: 'Sub Total',
                value: '₹ ${cartData.data?.subTotal}',
                color: Colors.black,
              ),
              const Padding(
                  padding: EdgeInsets.symmetric(vertical: 7),
                  child: CommonDottedWidget()),
              PriceItemWidget(
                title: 'Delivery partner fee',
                value: cartData.data?.appliedDeliveryCharge == 0
                    ? "Free"
                    : '₹ ${cartData.data?.appliedDeliveryCharge}',
                color: cartData.data?.appliedDeliveryCharge == 0
                    ? ApplicationColours.mainColor
                    : Colors.black,
              ),
              int.parse(cartData.data!.smileAmount.toString()) > 0
                  ? const Padding(
                      padding: EdgeInsets.symmetric(vertical: 7),
                      child: CommonDottedWidget())
                  : const SizedBox.shrink(),
              if (int.parse(cartData.data!.smileAmount.toString()) > 0) ...[
                PriceItemWidget(
                  title: 'Smile Amount',
                  value: '₹ ${cartData.data?.smileAmount}',
                  color: Colors.black,
                ),
              ],
              cartData.data!.tipAmount > 0
                  ? const Padding(
                      padding: EdgeInsets.symmetric(vertical: 7),
                      child: CommonDottedWidget())
                  : const SizedBox.shrink(),
              if (cartData.data!.tipAmount > 0) ...[
                PriceItemWidget(
                  title: 'Delivery Tip',
                  value: '₹ ${cartData.data?.tipAmount}',
                  color: Colors.black,
                ),
              ],
              cartData.data!.appliedPlusbenefitAmount > 0
                  ? const Padding(
                      padding: EdgeInsets.symmetric(vertical: 7),
                      child: CommonDottedWidget())
                  : const SizedBox.shrink(),
              if (cartData.data!.appliedPlusbenefitAmount > 0) ...[
                PriceItemWidget(
                  title: 'Plus Benfits Amount',
                  value: '- ₹ ${cartData.data?.appliedPlusbenefitAmount}',
                  color: ApplicationColours.mainColor,
                ),
              ],
              cartData.data?.hasCouponDiscount == true
                  ? const Padding(
                      padding: EdgeInsets.symmetric(vertical: 7),
                      child: CommonDottedWidget())
                  : const SizedBox.shrink(),
              cartData.data?.hasCouponDiscount == true
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Coupon Discount',
                          style: TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w500),
                        ),
                        Text(
                          '- ₹ ${cartData.data?.appliedDiscountAmount}',
                          style: const TextStyle(
                            color: Color(0xFF7EC245),
                            fontSize: 14,
                            fontFamily: 'Manrope',
                            fontWeight: FontWeight.w500,
                            height: 1.30,
                          ),
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
              const Padding(
                  padding: EdgeInsets.symmetric(vertical: 7),
                  child: CommonDottedWidget()),
              cartData.data?.appliedGstTaxAmount.round() == 0 ||
                      cartData.data?.appliedGstTaxAmount == null
                  ? const SizedBox.shrink()
                  : PriceItemWidget(
                      title: 'CGST',
                      value:
                          '₹ ${cartData.data!.appliedGstTaxAmount.toString()}',
                      color: Colors.black),
              cartData.data?.appliedSgstTaxAmount.round() == 0 ||
                      cartData.data?.appliedSgstTaxAmount == null
                  ? const SizedBox.shrink()
                  : PriceItemWidget(
                      title: 'SGST',
                      value:
                          "₹ ${cartData.data!.appliedSgstTaxAmount.toString()}",
                      color: Colors.black),
              cartData.data?.appliedOtherTaxAmount.round() == 0 ||
                      cartData.data?.appliedOtherTaxAmount == null
                  ? const SizedBox.shrink()
                  : PriceItemWidget(
                      title: 'Other Tax',
                      value:
                          "₹ ${cartData.data!.appliedOtherTaxAmount.toString()}",
                      color: Colors.black),
              (cartData.data?.appliedOtherTaxAmount.round() == 0 &&
                      cartData.data?.appliedSgstTaxAmount.round() == 0 &&
                      cartData.data?.appliedGstTaxAmount.round() == 0)
                  ? const SizedBox.shrink()
                  : const Padding(
                      padding: EdgeInsets.symmetric(vertical: 7),
                      child: CommonDottedWidget()),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total',
                    style: TextStyle(
                      color: ApplicationColours.darkColor,
                      fontSize: 16,
                      fontFamily: 'Manrope',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    ' ₹ ${cartData.data?.grandTotal}',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: ApplicationColours.mainColor),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PriceItemWidget extends StatelessWidget {
  final String title;
  final String value;
  final Color color; // Change from Colors to Color
  const PriceItemWidget({
    super.key,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: color, // Use the color passed dynamically
          ),
        ),
      ],
    );
  }
}
