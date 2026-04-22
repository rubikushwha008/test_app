// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/authentication/screens/sign_up_screen.dart';
import 'package:willcartfood/internet/logic/cubit/internet_check_cubit.dart';
import 'package:willcartfood/internet/screens/no_internet.dart';
import 'package:willcartfood/location/logic/add_delete_address/cubit/add_delete_address_cubit.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/cms_data_cubit.dart';
import 'package:willcartfood/main_home/food_module/apply_coupon/screen/ApplyCoupon.dart';
import 'package:willcartfood/main_home/food_module/common_food/Constant/PaymentMethodNavigatorString/PaymentMethodStringText.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';
import 'package:willcartfood/main_home/food_module/food_categories/restaurant_view/screen/restaurant_view.dart';
import 'package:willcartfood/main_home/food_module/get_cart/cart_hold_values.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/logic/cooking_request_test/cooking_request_test_cubit.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/logic/get_cart_test/get_cart_test_cubit.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/logic/tip_amount_test/tip_amount_test_cubit.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/repository/get_cart_test_repository.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/widgets/cart_data_widget.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/widgets/invalid_cart_widget.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/widgets/saved_widget.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/widgets/shimmer_cart_widget.dart';
import 'package:willcartfood/main_home/food_module/get_cart/logic/qutyUpdateApi/quntyUpdate_cubit.dart';
import 'package:willcartfood/main_home/food_module/get_cart/logic/test_time_slot/cubit/testtimeslot_cubit.dart';
import 'package:willcartfood/main_home/food_module/get_cart/model/delivery_instruction_model.dart';
import 'package:willcartfood/main_home/food_module/payment_method/screen/payment_method_screen.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/assets_images.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/dotted_line_widget.dart';
import 'package:willcartfood/widgets/shimmer.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';

import '../../../../../widgets/subscription_widget.dart';
import '../../../food_categories/logic/cart_count/bloc/cart_count_bloc.dart';
import '../../../food_home/logic/cubit/subscription_cubit.dart';
import '../widgets/membership_card_widget.dart';

class GetCartTestScreeen extends StatefulWidget {
  final String addressId;
  final String fromScreen;
  const GetCartTestScreeen(
      {super.key, this.addressId = "", required this.fromScreen});

  @override
  State<GetCartTestScreeen> createState() => _GetCartTestScreeenState();
}

class _GetCartTestScreeenState extends State<GetCartTestScreeen> {
  final authPref = AuthenticationTokenSharedPref();
  int isSelfpick = 0;
  dynamic loadingCardData;
  TextEditingController changeAddress = TextEditingController();
  TextEditingController tipAmount = TextEditingController();
  TextEditingController donationAmountController = TextEditingController();
  TextEditingController cookingRequestsController = TextEditingController();
  ScrollController controller = ScrollController();
  bool addInstructions = false;
  FocusNode myfocus = FocusNode();
  List deliveryImage = [
    'assets/home_page/Group 898.png',
    'assets/home_page/avoidCall.png',
    'assets/home_page/Ring No Bell.png',
    'assets/home_page/dog 1.png'
  ];
  bool memberberBottomsheet = false;
  late TipAmountTestCubit tipAmountTestCubit;
  List<String> tipsList = [];
  List<dynamic> tipsLoadigData = [];
  int tappedIndex = -1;
  bool addTipAmount = false;
  bool addDonationAmount = false;
  List staticLists = [
    'Leave at door',
    'Avoid Call',
    'Ring No Bell',
    'Beware of Dog'
  ];
  bool reloadsmileamount = false;
  late AddCookingRequestsTestCubit addCookingCubit;
  bool isLoading = false;
  bool fromStart = false;
  bool removeSubscriptionLoad = false;
  @override
  void initState() {
    setState(() {
      removeSubscriptionLoad = false;
      fromStart = true;
      tipsLoadigData = [];
      isSelfpick = 0;
      CartTempHoldValues.appliedDeliveryType = "";
      if (widget.addressId != "") {
        CartTempHoldValues.appliedCustomerAddressId = widget.addressId ?? "";
      }

      if (CartTempHoldValues.cookingRequests != "") {
        addInstructions = true;
      }
      cookingRequestsController.text = CartTempHoldValues.cookingRequests;
      if (CartTempHoldValues.appliedDonationType == 'other') {
        donationAmountController.text =
            CartTempHoldValues.appliedDonationAmount;
        addDonationAmount = true;
      }
      if (CartTempHoldValues.deliveryInstructions.isEmpty) {
        CartTempHoldValues.deliveryInstructions = [];
        for (var element in staticLists) {
          DeliveryInstructionModel instruction =
              DeliveryInstructionModel(instructionType: element, status: false);
          CartTempHoldValues.deliveryInstructions.add(instruction);
        }
      }
    });
    tipAmountTestCubit = TipAmountTestCubit(GetCartTestRepository());
    addCookingCubit = AddCookingRequestsTestCubit();
    context.read<CmsDataCubit>().fetchCancelPolicyInfo();
    context.read<GetCartTestCubit>().fetchCartTestData(
        customerAddressId: CartTempHoldValues.appliedCustomerAddressId,
        addressChanged: false,
        getcartloadingData: loadingCardData,
        donation: CartTempHoldValues.appliedDonationAmount);
    tipAmountTestCubit.fetchTipTestList();

    controller = ScrollController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ValueNotifier<bool> deliverytypeLoading = ValueNotifier<bool>(false);
    ValueNotifier<bool> valueListenable = ValueNotifier<bool>(true);
    return BlocBuilder<InternetCheckCubit, InternetCheckState>(
      builder: (context, internetCheckState) {
        if (internetCheckState.disconnected) {
          return const NoInterNetScreen();
        } else {
          return MultiBlocProvider(
            providers: [
              BlocProvider.value(value: tipAmountTestCubit),
              BlocProvider.value(value: addCookingCubit),
            ],
            child: BlocBuilder<SubscriptionCubit, SubscriptionState>(
              builder: (context, subscriptionState) {
                return BlocConsumer<GetCartTestCubit, GetCartTestState>(
                  listener: (context, state) {
                    if (state is GetCartTestLoadedState) {
                      if (state.getCartTestData.errCode ==
                          "invalid_expired_items") {
                        if (isSelfpick == 1 ||
                            isSelfpick == 2 ||
                            isSelfpick == 3) {
                          Navigator.pop(context);
                        }
                      } else {
                        if (isSelfpick == 1 || isSelfpick == 2) {
                          if (fromStart == true) {
                            setState(() {
                              isSelfpick = 0;
                            });
                          } else {
                            deliverytypeLoading.value = false;
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PaymentMethodScreen(
                                  deliveryType:
                                      isSelfpick == 2 ? "selfpick" : "",
                                  orderTypeType: PaymentMethodStringText.empty,
                                  timeSlat: PaymentMethodStringText.empty,
                                  dateSlat: PaymentMethodStringText.empty,
                                  totalPrice: state
                                      .getCartTestData.data!.grandTotal
                                      .toString(),
                                ),
                              ),
                            );
                          }

                          // isSelfpick = 0;
                        } else if (isSelfpick == 3) {
                          deliverytypeLoading.value = false;
                          Navigator.pop(context);

                          selectDeliveryOption(
                              context,
                              "${state.getCartTestData.data?.grandTotal}",
                              "${state.getCartTestData.data?.restaurantsId}");
                        }
                        print(
                            "uss ${state.getCartTestData.data?.isMembership}");

                        if (state.getCartTestData.data?.isMembership == 'no') {
                          if (memberberBottomsheet == false) {
                            if (CartTempHoldValues.membershipPlanId == '0') {
                              setState(() {
                                memberberBottomsheet = true;
                              });
                              if (subscriptionState.subscriptionListModel !=
                                  null) {
                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(25)),
                                  ),
                                  builder: (context) =>
                                      const MembershipBottomSheet(
                                    fromSelected: 'cart',
                                  ),
                                );
                              }
                            }
                          }
                        }
                      }
                    }
                    context.read<CartCountBloc>().add(getCartCount());
                  },
                  builder: (context, state) {
                    if (state is GetCartTestInvalidLogin) {
                      if (CartTempHoldValues.appliedCustomerAddressId != '0' &&
                          subscriptionState.removeSubLoad == false &&
                          removeSubscriptionLoad == false) {
                        context.read<SubscriptionCubit>().removeSubscription(
                            CartTempHoldValues.appliedCustomerAddressId);
                        setState(() {
                          removeSubscriptionLoad = true;
                        });
                      }
                      if (isSelfpick == 1 ||
                          isSelfpick == 2 ||
                          isSelfpick == 3) {
                        Navigator.pop(context);
                      }
                      CartTempHoldValues.deliveryInstructions = [];
                      CartTempHoldValues.cookingRequests = "";
                      CartTempHoldValues.appliedSmileAmount = "";
                      CartTempHoldValues.appliedCustomerAddressId = '';
                      loadingCardData = null;

                      return InvalidCartWidget(message: state.message);
                    }
                    if (state is GetCartTestLoadedState) {
                      loadingCardData = state.getCartTestData;
                      if (reloadsmileamount == false) {
                        CartTempHoldValues.appliedSmileAmount = double.parse(
                                    state.getCartTestData.data!.smileAmount
                                        .toString()) ==
                                0
                            ? state.getCartTestData.data!.smileSettings.amount
                            : state.getCartTestData.data!.smileAmount
                                .toString();
                        reloadsmileamount = true;
                        changeAddress.text = "";
                      }

                      CartTempHoldValues.appliedSmileAmount =
                          state.getCartTestData.data!.smileAmount.toString();
                      return RefreshIndicator(
                        onRefresh: () async {
                          setState(() {
                            isSelfpick = 0;
                          });
                          context.read<GetCartTestCubit>().fetchCartTestData(
                              smile: CartTempHoldValues.appliedSmileAmount,
                              cookingRequests:
                                  CartTempHoldValues.cookingRequests,
                              customerAddressId:
                                  CartTempHoldValues.appliedCustomerAddressId,
                              addressChanged: false,
                              donation:
                                  CartTempHoldValues.appliedDonationAmount);
                        },
                        child: Scaffold(
                          appBar: PreferredSize(
                            preferredSize: const Size(double.infinity, 97),
                            child: CartAppWidget(
                              cartData: state.getCartTestData,
                              fromScreen: widget.fromScreen,
                            ),
                          ),
                          backgroundColor: ApplicationColours.whiteColor,
                          bottomNavigationBar: Container(
                            height: CartTempHoldValues
                                        .appliedCustomerAddressId !=
                                    ""
                                ? double.parse(state.getCartTestData.data!
                                            .appliedDiscountAmount
                                            .toString()
                                            .replaceAll(',', '')) >
                                        0
                                    ? MediaQuery.of(context).size.height * 0.20
                                    : MediaQuery.of(context).size.height * 0.16
                                : double.parse(state.getCartTestData.data!
                                            .appliedDiscountAmount
                                            .toString()
                                            .replaceAll(',', '')) >
                                        0
                                    ? MediaQuery.of(context).size.height * 0.14
                                    : MediaQuery.of(context).size.height * 0.09,
                            color: const Color(0xffffffff),
                            child: Column(
                              children: [
                                if (double.parse(state.getCartTestData.data!
                                        .appliedDiscountAmount
                                        .toString()
                                        .replaceAll(',', '')) >
                                    0)
                                  SavedDiscountWidget(
                                      appliedDiscountAmount: state
                                          .getCartTestData
                                          .data
                                          ?.appliedDiscountAmount
                                          .toString()
                                          .replaceAll(',', '')),
                                if (state.addressChanged == false)
                                  CartTempHoldValues.appliedCustomerAddressId !=
                                          ""
                                      ? state.addressChanged == false
                                          ? SizedBox(
                                              height: 50,
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 8.0, right: 8.0),
                                                child: ListTile(
                                                  contentPadding:
                                                      const EdgeInsets.all(0),
                                                  dense: true,
                                                  visualDensity:
                                                      const VisualDensity(
                                                          horizontal: 0,
                                                          vertical: 0),
                                                  minLeadingWidth: 10,
                                                  leading: Image.asset(
                                                    state
                                                                .getCartTestData
                                                                .data!
                                                                .deliveryAddress
                                                                .addressType ==
                                                            "Home"
                                                        ? PNGAssetsImages
                                                            .homepng
                                                        : state
                                                                    .getCartTestData
                                                                    .data!
                                                                    .deliveryAddress
                                                                    .addressType ==
                                                                "Work"
                                                            ? PNGAssetsImages
                                                                .workPlace
                                                            : PNGAssetsImages
                                                                .otherAddress,
                                                    height: 30,
                                                    width: 25,
                                                  ),
                                                  tileColor:
                                                      const Color(0xffffffff),
                                                  title: SizedBox(
                                                    width: 500,
                                                    child: RichText(
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      text: TextSpan(
                                                        style: const TextStyle(
                                                          color:
                                                              ApplicationColours
                                                                  .darkColor,
                                                          fontSize: 12,
                                                          fontFamily:
                                                              ApplicationFont
                                                                  .manropeFontFamily,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ),
                                                        children: [
                                                          TextSpan(
                                                            text:
                                                                "${state.getCartTestData.data!.deliveryAddress.addressType} ",
                                                            style:
                                                                const TextStyle(
                                                              fontWeight: FontWeight
                                                                  .bold, // Making address type bold
                                                            ),
                                                          ),
                                                          TextSpan(
                                                            text: state
                                                                .getCartTestData
                                                                .data!
                                                                .deliveryAddress
                                                                .address,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  subtitle: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const Icon(Icons.person,
                                                          size: 12),
                                                      5.pw,
                                                      Text(
                                                        state
                                                            .getCartTestData
                                                            .data!
                                                            .deliveryAddress
                                                            .customerName,
                                                        style: const TextStyle(
                                                          color:
                                                              Color(0xFF3A3A3A),
                                                          fontSize: 10,
                                                          fontFamily:
                                                              ApplicationFont
                                                                  .manropeFontFamily,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ),
                                                      ),
                                                      5.pw,
                                                      Container(
                                                        color:
                                                            ApplicationColours
                                                                .blackColor,
                                                        width: 0.5,
                                                        height: 10,
                                                      ),
                                                      5.pw,
                                                      Text(
                                                        state
                                                            .getCartTestData
                                                            .data!
                                                            .deliveryAddress
                                                            .contactNumber,
                                                        style: const TextStyle(
                                                          color:
                                                              Color(0xFF3A3A3A),
                                                          fontSize: 10,
                                                          fontFamily:
                                                              ApplicationFont
                                                                  .manropeFontFamily,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  trailing: TextButton(
                                                    onPressed: () {
                                                      setState(() {
                                                        isSelfpick = 0;
                                                      });

                                                      showModalBottomSheet(
                                                          backgroundColor:
                                                              ApplicationColours
                                                                  .whiteColor,
                                                          enableDrag: false,
                                                          isScrollControlled:
                                                              false,
                                                          shape:
                                                              const OutlineInputBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .only(
                                                                    topLeft: Radius
                                                                        .circular(
                                                                            20),
                                                                    topRight: Radius
                                                                        .circular(
                                                                            20),
                                                                  ),
                                                                  borderSide:
                                                                      BorderSide
                                                                          .none),
                                                          context: context,
                                                          builder: (context) {
                                                            final cubit =
                                                                context.read<
                                                                    AddDeleteAddressCubit>();
                                                            cubit.fetchAddressListList(
                                                                showLoading:
                                                                    true,
                                                                restaurantId: state
                                                                    .getCartTestData
                                                                    .data!
                                                                    .restaurantsId);
                                                            return BlocProvider
                                                                .value(
                                                              value: cubit,
                                                              child: GetAddressWidget(
                                                                  loadingCardData:
                                                                      loadingCardData,
                                                                  tip: tipAmount
                                                                      .text,
                                                                  changeAddress:
                                                                      changeAddress),
                                                            );
                                                          });
                                                    },
                                                    child: const Text(
                                                      'Change',
                                                      style: TextStyle(
                                                        color:
                                                            Color(0xff4763FF),
                                                        fontSize: 12,
                                                        fontFamily: ApplicationFont
                                                            .manropeFontFamily,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            )
                                          : SizedBox(
                                              height: 50,
                                              child: Shimmer.fromColors(
                                                baseColor:
                                                    const Color(0xffF8F8FF),
                                                highlightColor:
                                                    const Color(0xcae7e7ee),
                                                child: const Padding(
                                                  padding: EdgeInsets.only(
                                                      left: 8.0, right: 8.0),
                                                ),
                                              ))
                                      : const SizedBox.shrink(),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 6, horizontal: 15),
                                  child: Row(
                                    children: [
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Total Payable Amount',
                                            style: TextStyle(fontSize: 12),
                                          ),
                                          Text(
                                            '₹ ${state.getCartTestData.data?.grandTotal}',
                                            style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                                color: ApplicationColours
                                                    .headingColor),
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      ValueListenableBuilder(
                                        valueListenable: valueListenable,
                                        builder:
                                            (context, showAddressList, child) {
                                          if (showAddressList &&
                                              CartTempHoldValues
                                                      .appliedCustomerAddressId ==
                                                  "") {
                                            return MaterialButton(
                                              onPressed: () async {
                                                String? accessToken =
                                                    await authPref
                                                        .getAccessToken();
                                                setState(() {
                                                  isSelfpick = 0;
                                                });
                                                if (accessToken == 'null' ||
                                                    accessToken.isEmpty ||
                                                    accessToken == '') {
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(const SnackBar(
                                                          content: Text(
                                                              'Please Login')));
                                                  Navigator.of(context).push(
                                                      MaterialPageRoute(
                                                          builder: (context) =>
                                                              const SignUpScreen()));
                                                  // GoRouter.of(context).pushNamed(
                                                  //     SignUpScreen.routeName);
                                                } else {
                                                  setState(() {
                                                    fromStart = false;
                                                  });
                                                  showModalBottomSheet(
                                                      backgroundColor:
                                                          ApplicationColours
                                                              .whiteColor,
                                                      enableDrag: false,
                                                      isScrollControlled: false,
                                                      shape:
                                                          const OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .only(
                                                                topLeft: Radius
                                                                    .circular(
                                                                        20),
                                                                topRight: Radius
                                                                    .circular(
                                                                        20),
                                                              ),
                                                              borderSide:
                                                                  BorderSide
                                                                      .none),
                                                      context: context,
                                                      builder: (context) {
                                                        final cubit = context.read<
                                                            AddDeleteAddressCubit>();
                                                        cubit.fetchAddressListList(
                                                            showLoading: true,
                                                            restaurantId: state
                                                                .getCartTestData
                                                                .data!
                                                                .restaurantsId);
                                                        return BlocProvider
                                                            .value(
                                                          value: cubit,
                                                          child: GetAddressWidget(
                                                              loadingCardData:
                                                                  loadingCardData,
                                                              tip: tipAmount
                                                                  .text,
                                                              changeAddress:
                                                                  changeAddress),
                                                        );
                                                      });
                                                }
                                              },
                                              minWidth: 171,
                                              height: 37,
                                              color:
                                                  ApplicationColours.mainColor,
                                              shape: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                  borderSide: BorderSide.none),
                                              child: const Text(
                                                'Add Address',
                                                style: TextStyle(
                                                    color: ApplicationColours
                                                        .whiteColor),
                                              ),
                                            );
                                          } else {
                                            return MaterialButton(
                                              onPressed: () async {
                                                TextEditingController
                                                    selectDeliveryOptions =
                                                    TextEditingController();
                                                selectDeliveryOptions.text =
                                                    '0';
                                                setState(() {
                                                  fromStart = false;
                                                });
                                                if (state
                                                        .getCartTestData
                                                        .data!
                                                        .restaurantInfo
                                                        .deliveryType ==
                                                    'Both') {
                                                  showModalBottomSheet(
                                                    enableDrag: false,
                                                    shape:
                                                        const OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              topLeft: Radius
                                                                  .circular(20),
                                                              topRight: Radius
                                                                  .circular(20),
                                                            ),
                                                            borderSide:
                                                                BorderSide
                                                                    .none),
                                                    context: context,
                                                    builder: (context) {
                                                      return ValueListenableBuilder(
                                                          valueListenable:
                                                              deliverytypeLoading,
                                                          builder: (context,
                                                              value, child) {
                                                            return DeliveryOptionWidget(
                                                                isProvidingOrderLater: state
                                                                    .getCartTestData
                                                                    .data!
                                                                    .restaurantInfo
                                                                    .isProvidingOrderLater,
                                                                deliveryType: state
                                                                    .getCartTestData
                                                                    .data!
                                                                    .restaurantInfo
                                                                    .deliveryType,
                                                                deliverytypeLoading:
                                                                    deliverytypeLoading,
                                                                selectDeliveryOptions:
                                                                    selectDeliveryOptions,
                                                                partnerFee: state
                                                                    .getCartTestData
                                                                    .data!
                                                                    .appliedDeliveryCharge
                                                                    .toString(),
                                                                valueData:
                                                                    value,
                                                                onTap:
                                                                    () async {
                                                                  print(
                                                                      "CHECK ${selectDeliveryOptions.text}");
                                                                  // if (!value) {
                                                                  deliverytypeLoading
                                                                          .value =
                                                                      true;

                                                                  if (selectDeliveryOptions
                                                                          .text ==
                                                                      '0') {
                                                                    if (mounted) {
                                                                      setState(
                                                                          () {
                                                                        isSelfpick =
                                                                            1;
                                                                        CartTempHoldValues.appliedDeliveryType =
                                                                            "";
                                                                      });
                                                                    }
                                                                    context.read<GetCartTestCubit>().fetchCartTestData(
                                                                        getcartloadingData:
                                                                            loadingCardData,
                                                                        smile: CartTempHoldValues
                                                                            .appliedSmileAmount,
                                                                        cookingRequests:
                                                                            CartTempHoldValues
                                                                                .cookingRequests,
                                                                        customerAddressId:
                                                                            CartTempHoldValues
                                                                                .appliedCustomerAddressId,
                                                                        tipAmount:
                                                                            CartTempHoldValues
                                                                                .appliedTipAmount,
                                                                        nDeliveryType:
                                                                            "",
                                                                        addressChanged:
                                                                            false,
                                                                        donation:
                                                                            CartTempHoldValues.appliedDonationAmount);
                                                                  } else if (selectDeliveryOptions
                                                                          .text ==
                                                                      '1') {
                                                                    if (mounted) {
                                                                      setState(
                                                                          () {
                                                                        isSelfpick =
                                                                            2;
                                                                        CartTempHoldValues.appliedDeliveryType =
                                                                            "selfpick";
                                                                        CartTempHoldValues.appliedTipAmount =
                                                                            '';
                                                                        tappedIndex =
                                                                            -1;
                                                                        tipAmount.text =
                                                                            '';
                                                                        addTipAmount =
                                                                            false;
                                                                      });
                                                                    }

                                                                    await context.read<GetCartTestCubit>().fetchCartTestData(
                                                                        getcartloadingData:
                                                                            loadingCardData,
                                                                        smile: CartTempHoldValues
                                                                            .appliedSmileAmount,
                                                                        cookingRequests:
                                                                            CartTempHoldValues
                                                                                .cookingRequests,
                                                                        customerAddressId:
                                                                            CartTempHoldValues
                                                                                .appliedCustomerAddressId,
                                                                        tipAmount:
                                                                            CartTempHoldValues
                                                                                .appliedTipAmount,
                                                                        nDeliveryType:
                                                                            "selfpick",
                                                                        addressChanged:
                                                                            false,
                                                                        donation:
                                                                            CartTempHoldValues.appliedDonationAmount);
                                                                  }
                                                                  if (selectDeliveryOptions
                                                                          .text ==
                                                                      '2') {
                                                                    setState(
                                                                        () {
                                                                      isSelfpick =
                                                                          3;
                                                                      CartTempHoldValues
                                                                          .appliedDeliveryType = "";
                                                                      // Here you can write your code for open new view
                                                                    });

                                                                    await context.read<GetCartTestCubit>().fetchCartTestData(
                                                                        getcartloadingData:
                                                                            loadingCardData,
                                                                        smile: CartTempHoldValues
                                                                            .appliedSmileAmount,
                                                                        cookingRequests:
                                                                            CartTempHoldValues
                                                                                .cookingRequests,
                                                                        customerAddressId:
                                                                            CartTempHoldValues
                                                                                .appliedCustomerAddressId,
                                                                        tipAmount:
                                                                            CartTempHoldValues
                                                                                .appliedTipAmount,
                                                                        nDeliveryType:
                                                                            "",
                                                                        addressChanged:
                                                                            false,
                                                                        donation:
                                                                            CartTempHoldValues.appliedDonationAmount);
                                                                  }
                                                                  // } else {
                                                                  //   print(
                                                                  //       "**** Loading make payment ***");
                                                                  // }
                                                                });
                                                          });
                                                    },
                                                  );
                                                } else {
                                                  print(
                                                      "CHECK ${selectDeliveryOptions.text}");
                                                  // if (!value) {
                                                  deliverytypeLoading.value =
                                                      true;

                                                  if (selectDeliveryOptions
                                                          .text ==
                                                      '0') {
                                                    if (mounted) {
                                                      setState(() {
                                                        isSelfpick = 1;
                                                        CartTempHoldValues
                                                            .appliedDeliveryType = "";
                                                      });
                                                    }
                                                    context.read<GetCartTestCubit>().fetchCartTestData(
                                                        getcartloadingData:
                                                            loadingCardData,
                                                        smile: CartTempHoldValues
                                                            .appliedSmileAmount,
                                                        cookingRequests:
                                                            CartTempHoldValues
                                                                .cookingRequests,
                                                        customerAddressId:
                                                            CartTempHoldValues
                                                                .appliedCustomerAddressId,
                                                        tipAmount:
                                                            CartTempHoldValues
                                                                .appliedTipAmount,
                                                        nDeliveryType: "",
                                                        addressChanged: false,
                                                        donation: CartTempHoldValues
                                                            .appliedDonationAmount);
                                                  } else if (selectDeliveryOptions
                                                          .text ==
                                                      '1') {
                                                    if (mounted) {
                                                      setState(() {
                                                        isSelfpick = 2;
                                                        CartTempHoldValues
                                                                .appliedDeliveryType =
                                                            "selfpick";
                                                        CartTempHoldValues
                                                            .appliedTipAmount = '';
                                                        tappedIndex = -1;
                                                        tipAmount.text = '';
                                                        addTipAmount = false;
                                                      });
                                                    }

                                                    await context.read<GetCartTestCubit>().fetchCartTestData(
                                                        getcartloadingData:
                                                            loadingCardData,
                                                        smile: CartTempHoldValues
                                                            .appliedSmileAmount,
                                                        cookingRequests:
                                                            CartTempHoldValues
                                                                .cookingRequests,
                                                        customerAddressId:
                                                            CartTempHoldValues
                                                                .appliedCustomerAddressId,
                                                        tipAmount:
                                                            CartTempHoldValues
                                                                .appliedTipAmount,
                                                        nDeliveryType:
                                                            "selfpick",
                                                        addressChanged: false,
                                                        donation: CartTempHoldValues
                                                            .appliedDonationAmount);
                                                  }
                                                  if (selectDeliveryOptions
                                                          .text ==
                                                      '2') {
                                                    setState(() {
                                                      isSelfpick = 3;
                                                      CartTempHoldValues
                                                          .appliedDeliveryType = "";
                                                      // Here you can write your code for open new view
                                                    });

                                                    await context.read<GetCartTestCubit>().fetchCartTestData(
                                                        getcartloadingData:
                                                            loadingCardData,
                                                        smile: CartTempHoldValues
                                                            .appliedSmileAmount,
                                                        cookingRequests:
                                                            CartTempHoldValues
                                                                .cookingRequests,
                                                        customerAddressId:
                                                            CartTempHoldValues
                                                                .appliedCustomerAddressId,
                                                        tipAmount:
                                                            CartTempHoldValues
                                                                .appliedTipAmount,
                                                        nDeliveryType: "",
                                                        addressChanged: false,
                                                        donation: CartTempHoldValues
                                                            .appliedDonationAmount);
                                                  }
                                                }
                                              },
                                              minWidth: 171,
                                              height: 37,
                                              color:
                                                  ApplicationColours.mainColor,
                                              shape: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                  borderSide: BorderSide.none),
                                              child: const Text(
                                                'Proceed to Pay..',
                                                style: TextStyle(
                                                    color: ApplicationColours
                                                        .whiteColor),
                                              ),
                                            );
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          body: SingleChildScrollView(
                            physics: const ScrollPhysics(),
                            controller: controller,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                if (state.getCartTestData.data
                                        ?.membershipPlanId !=
                                    '0')
                                  BlocListener<SubscriptionCubit,
                                      SubscriptionState>(
                                    listener: (context, subscriptionState) {
                                      // TODO: implement listener
                                      if (subscriptionState.removeSubSuccess ==
                                          true) {
                                        setState(() {
                                          CartTempHoldValues.membershipPlanId =
                                              '0';
                                          memberberBottomsheet = true;
                                        });
                                        context
                                            .read<GetCartTestCubit>()
                                            .fetchCartTestData(
                                                customerAddressId:
                                                    CartTempHoldValues
                                                        .appliedCustomerAddressId,
                                                addressChanged: false,
                                                getcartloadingData:
                                                    loadingCardData,
                                                donation: CartTempHoldValues
                                                    .appliedDonationAmount);
                                      }
                                    },
                                    child: MembershipCardWidgetCart(
                                      membershipId: state.getCartTestData.data
                                              ?.membershipPlanId ??
                                          "",
                                      onRemove: subscriptionState
                                                      .removeSubLoad ==
                                                  false &&
                                              removeSubscriptionLoad == false
                                          ? () {
                                              context
                                                  .read<SubscriptionCubit>()
                                                  .removeSubscription(state
                                                          .getCartTestData
                                                          .data
                                                          ?.membershipPlanId ??
                                                      "");
                                              setState(() {
                                                removeSubscriptionLoad = true;
                                              });
                                            }
                                          : null,
                                    ),
                                  ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 15),
                                  child: Column(
                                    children: [
                                      ListView.builder(
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemCount: state.getCartTestData.data
                                            ?.cartItems.length,
                                        shrinkWrap: true,
                                        itemBuilder: (context, index) {
                                          final cartItem = state.getCartTestData
                                              .data?.cartItems[index];
                                          ValueNotifier<int>
                                              itemValueListenable =
                                              ValueNotifier<int>(int.parse(
                                                  cartItem?.qty ?? '0'));

                                          return CartItemCard(
                                            itemValueListenable:
                                                itemValueListenable,
                                            valueData: state.getCartTestData
                                                .data!.cartItems[index],
                                            index: index,
                                            cuisionType: state
                                                .getCartTestData
                                                .data!
                                                .restaurantInfo
                                                .cuisineTypes,
                                            removeTap: () {
                                              if (itemValueListenable.value >
                                                  0) {
                                                int qty = int.parse(
                                                    cartItem?.qty ?? "0");
                                                final variable = BlocProvider
                                                    .of<quntyUpdateCubit>(
                                                        context);
                                                variable.quntyUpdate(
                                                    qty: "${qty - 1}",
                                                    id: cartItem?.id ?? "0");
                                                setState(() {
                                                  isSelfpick = 0;
                                                  isLoading = true;
                                                });
                                                context
                                                    .read<GetCartTestCubit>()
                                                    .fetchCartTestData(
                                                        addressChanged: false,
                                                        customerAddressId:
                                                            CartTempHoldValues
                                                                .appliedCustomerAddressId,
                                                        getcartloadingData:
                                                            loadingCardData,
                                                        mainIndex: index,
                                                        donation: CartTempHoldValues
                                                            .appliedDonationAmount);

                                                itemValueListenable.value--;
                                                setState(() {
                                                  isLoading = false;
                                                });
                                              }
                                            },
                                            addTap: () {
                                              int qty = int.parse(
                                                  cartItem?.qty ?? "0");
                                              final variable = BlocProvider.of<
                                                  quntyUpdateCubit>(context);
                                              variable.quntyUpdate(
                                                  qty: "${qty + 1}",
                                                  id: cartItem?.id ?? "");
                                              itemValueListenable.value++;
                                              setState(() {
                                                isSelfpick = 0;
                                                isLoading = true;
                                              });
                                              context
                                                  .read<GetCartTestCubit>()
                                                  .fetchCartTestData(
                                                      addressChanged: false,
                                                      customerAddressId:
                                                          CartTempHoldValues
                                                              .appliedCustomerAddressId,
                                                      getcartloadingData:
                                                          loadingCardData,
                                                      mainIndex: index,
                                                      donation: CartTempHoldValues
                                                          .appliedDonationAmount);
                                              setState(() {
                                                isLoading = false;
                                              });
                                            },
                                          );
                                        },
                                      ),
                                      InkWell(
                                        onTap: () => {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      RestaurantViewScreen(
                                                          arguments: state
                                                              .getCartTestData
                                                              .data!
                                                              .restaurantInfo
                                                              .seoUrl)))
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15, vertical: 8),
                                          child: Container(
                                            decoration: BoxDecoration(
                                                color: Colors.white,
                                                boxShadow: const [
                                                  BoxShadow(
                                                    color: Color.fromRGBO(
                                                        116, 116, 116, 0.235),
                                                    blurRadius: 4,
                                                    offset: Offset(0, 0),
                                                    spreadRadius: 0,
                                                  )
                                                ],
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                            child: const Padding(
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 14, horizontal: 15),
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Icons.add,
                                                    color: ApplicationColours
                                                        .darkColor,
                                                    size: 16,
                                                  ),
                                                  SizedBox(
                                                    width: 10,
                                                  ),
                                                  Text(
                                                    'Add More Items',
                                                    style: TextStyle(
                                                        color:
                                                            ApplicationColours
                                                                .darkColor,
                                                        fontSize: 13),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      BlocBuilder<AddCookingRequestsTestCubit,
                                          bool>(
                                        builder: (context, state) {
                                          return Column(
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15,
                                                        vertical: 8),
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      boxShadow: const [
                                                        BoxShadow(
                                                          color:
                                                              ApplicationColours
                                                                  .shadowColor,
                                                          blurRadius: 4,
                                                          offset: Offset(0, 0),
                                                          spreadRadius: 0,
                                                        )
                                                      ],
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10)),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 14,
                                                            left: 15,
                                                            right: 15,
                                                            bottom: 14),
                                                    child: Row(
                                                      children: [
                                                        Text(
                                                          CartTempHoldValues
                                                                      .cookingRequests ==
                                                                  ''
                                                              ? 'Add Cooking Requests'
                                                              : CartTempHoldValues
                                                                  .cookingRequests,
                                                          style: const TextStyle(
                                                              color:
                                                                  ApplicationColours
                                                                      .darkColor,
                                                              fontSize: 13),
                                                        ),
                                                        const Spacer(),
                                                        InkWell(
                                                          child: Container(
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          50),
                                                              border:
                                                                  Border.all(
                                                                width: 1,
                                                                color: const Color(
                                                                    0xff909090),
                                                              ),
                                                            ),
                                                            child: Icon(
                                                              state
                                                                  ? Icons.remove
                                                                  : Icons.add,
                                                              color: const Color(
                                                                  0xff909090),
                                                              size: 16,
                                                            ),
                                                          ),
                                                          onTap: () {
                                                            // BlocProvider.of<
                                                            //             AddCookingRequestsTestCubit>(
                                                            //         context)
                                                            //     .toggle();
                                                            showModalBottomSheet(
                                                              context: context,
                                                              isScrollControlled:
                                                                  true,
                                                              isDismissible:
                                                                  false,
                                                              enableDrag: false,
                                                              shape:
                                                                  const RoundedRectangleBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .only(
                                                                  topLeft: Radius
                                                                      .circular(
                                                                          15.0), // Adjust the radius as needed
                                                                  topRight: Radius
                                                                      .circular(
                                                                          15.0), // Adjust the radius as needed
                                                                ),
                                                              ),
                                                              builder:
                                                                  (BuildContext
                                                                      context) {
                                                                return Padding(
                                                                  padding: EdgeInsets.only(
                                                                      bottom: MediaQuery.of(
                                                                              context)
                                                                          .viewInsets
                                                                          .bottom,
                                                                      left: 10,
                                                                      right: 10,
                                                                      top: 15),
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .min,
                                                                    children: [
                                                                      Row(
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.spaceBetween,
                                                                          children: [
                                                                            CommonProximaNovaTextWidget(
                                                                                text: "Add Cooking Instructions",
                                                                                fontSize: 16,
                                                                                fontWeight: FontWeight.bold,
                                                                                color: ApplicationColours.headingColor),
                                                                            Container(
                                                                              height: 25,
                                                                              width: 25,
                                                                              decoration: const BoxDecoration(
                                                                                color: Colors.white,
                                                                                shape: BoxShape.circle,
                                                                                boxShadow: [
                                                                                  BoxShadow(
                                                                                    color: ApplicationColours.shadowColor,
                                                                                    spreadRadius: 2,
                                                                                    blurRadius: 5,
                                                                                    offset: Offset(0, 3), // changes position of shadow
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                              child: IconButton(
                                                                                alignment: Alignment.center,
                                                                                onPressed: () {
                                                                                  Navigator.pop(context);
                                                                                },
                                                                                icon: const Icon(Icons.close, size: 10),
                                                                              ),
                                                                            ),
                                                                          ]),
                                                                      15.ph,
                                                                      SizedBox(
                                                                        child:
                                                                            TextFormField(
                                                                          // readOnly:
                                                                          //     addInstructions,
                                                                          maxLines:
                                                                              6,

                                                                          controller:
                                                                              cookingRequestsController,
                                                                          // focusNode:
                                                                          //     myfocus,
                                                                          decoration: const InputDecoration(
                                                                              hintText: 'Add Cooking Requests',
                                                                              hintStyle: TextStyle(fontSize: 13, color: Color(0xff3A3A3A)),
                                                                              contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                                                              border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(5))),
                                                                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(5)))),
                                                                        ),
                                                                      ),
                                                                      10.ph,
                                                                      MaterialButton(
                                                                          onPressed:
                                                                              () {
                                                                            setState(() {
                                                                              isSelfpick = 0;
                                                                            });
                                                                            context.read<GetCartTestCubit>().fetchCartTestData(
                                                                                addressChanged: false,
                                                                                smile: CartTempHoldValues.appliedSmileAmount,
                                                                                customerAddressId: CartTempHoldValues.appliedCustomerAddressId,
                                                                                cookingRequests: cookingRequestsController.text,
                                                                                tipAmount: tipAmount.text,
                                                                                getcartloadingData: loadingCardData,
                                                                                donation: CartTempHoldValues.appliedDonationAmount);

                                                                            setState(() {
                                                                              CartTempHoldValues.cookingRequests = cookingRequestsController.text;
                                                                            });
                                                                            Navigator.pop(context);
                                                                          },
                                                                          minWidth: double
                                                                              .infinity,
                                                                          height:
                                                                              37,
                                                                          color: ApplicationColours
                                                                              .mainColor,
                                                                          shape: OutlineInputBorder(
                                                                              borderRadius: BorderRadius.circular(5),
                                                                              borderSide: BorderSide.none),
                                                                          child: const Text(
                                                                            'ADD',
                                                                            style:
                                                                                TextStyle(
                                                                              color: ApplicationColours.whiteColor,
                                                                              fontSize: 16,
                                                                              fontFamily: ApplicationFont.manropeFontFamily,
                                                                              fontWeight: FontWeight.w600,
                                                                            ),
                                                                          )),
                                                                      10.ph,
                                                                    ],
                                                                  ),
                                                                );
                                                              },
                                                            );
                                                          },
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          );
                                        },
                                      )
                                    ],
                                  ),
                                ),
                                const TitleTextWidget(
                                    title: 'Offers and Benefits', fontsize: 14),
                                InkWell(
                                    overlayColor: WidgetStateColor.resolveWith(
                                        (states) => Colors.transparent),
                                    onTap: () async {
                                      if (state.getCartTestData.data
                                              ?.hasCouponDiscount ==
                                          true) {
                                      } else {
                                        List result = await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    const ApplyCoupon()));
                                        if (result[0] == true) {
                                          CartTempHoldValues.appliedCoupon =
                                              result[1];
                                          setState(() {
                                            isSelfpick = 0;
                                          });
                                          // ignore: use_build_context_synchronously
                                          context
                                              .read<GetCartTestCubit>()
                                              .fetchCartTestData(
                                                  addressChanged: false,
                                                  smile: CartTempHoldValues
                                                      .appliedSmileAmount,
                                                  getcartloadingData:
                                                      loadingCardData,
                                                  cookingRequests:
                                                      CartTempHoldValues
                                                          .cookingRequests,
                                                  customerAddressId:
                                                      CartTempHoldValues
                                                          .appliedCustomerAddressId,
                                                  nCouponCode: result[1],
                                                  dataLoading: true,
                                                  donation: CartTempHoldValues
                                                      .appliedDonationAmount);
                                        } else {
                                          CartTempHoldValues.appliedCoupon = '';
                                          setState(() {
                                            isSelfpick = 0;
                                          });
                                          // ignore: use_build_context_synchronously
                                          context
                                              .read<GetCartTestCubit>()
                                              .fetchCartTestData(
                                                  addressChanged: false,
                                                  smile: CartTempHoldValues
                                                      .appliedSmileAmount,
                                                  getcartloadingData:
                                                      loadingCardData,
                                                  customerAddressId:
                                                      CartTempHoldValues
                                                          .appliedCustomerAddressId,
                                                  cookingRequests:
                                                      CartTempHoldValues
                                                          .cookingRequests,
                                                  nCouponCode: 'remove',
                                                  dataLoading: true,
                                                  donation: CartTempHoldValues
                                                      .appliedDonationAmount);
                                        }
                                      }
                                      setState(() {});
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15),
                                      child: Column(
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                                color: Colors.white,
                                                boxShadow: const [
                                                  BoxShadow(
                                                    color: ApplicationColours
                                                        .shadowColor,
                                                    blurRadius: 4,
                                                    offset: Offset(0, 0),
                                                    spreadRadius: 0,
                                                  )
                                                ],
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                            child: Column(
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        Colors.blue.shade50,
                                                        Colors.blue.shade100
                                                      ],
                                                    ),
                                                    borderRadius:
                                                        const BorderRadius
                                                            .vertical(
                                                            top:
                                                                Radius.circular(
                                                                    12)),
                                                  ),
                                                  padding:
                                                      const EdgeInsets.all(12),
                                                  child: Row(
                                                    children: [
                                                      const Expanded(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            CommonProximaNovaTextWidget(
                                                                text:
                                                                    "Save Extra by applying",
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                            SizedBox(height: 4),
                                                            CommonProximaNovaTextWidget(
                                                                text:
                                                                    "Coupons on every order",
                                                                fontSize: 12),
                                                          ],
                                                        ),
                                                      ),
                                                      Image.asset(
                                                        'assets/food_restaurant/offer.png',
                                                        width: 40,
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                ListTile(
                                                  dense: true,
                                                  visualDensity:
                                                      const VisualDensity(
                                                          vertical: -1.5),
                                                  leading: Image.asset(
                                                    'assets/home_page/cart_gift.png',
                                                    height: 30,
                                                  ),
                                                  title: state
                                                              .getCartTestData
                                                              .data
                                                              ?.hasCouponDiscount ==
                                                          true
                                                      ? Row(
                                                          children: [
                                                            Expanded(
                                                              child: Text(
                                                                '"${state.getCartTestData.data?.couponCode}" applied',
                                                                style: TextStyle(
                                                                    fontSize: 14,
                                                                    // height: 1.4,
                                                                    color: ApplicationColours.mainColor,
                                                                    fontWeight: FontWeight.w500),
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                              width: 5,
                                                            ),
                                                            InkWell(
                                                              onTap: () {
                                                                if (state
                                                                        .getCartTestData
                                                                        .data
                                                                        ?.hasCouponDiscount ==
                                                                    true) {
                                                                  isSelfpick =
                                                                      0;
                                                                  CartTempHoldValues
                                                                      .appliedCoupon = '';
                                                                  context.read<GetCartTestCubit>().fetchCartTestData(
                                                                      addressChanged:
                                                                          false,
                                                                      getcartloadingData:
                                                                          loadingCardData,
                                                                      smile: CartTempHoldValues
                                                                          .appliedSmileAmount,
                                                                      customerAddressId: CartTempHoldValues
                                                                          .appliedCustomerAddressId,
                                                                      cookingRequests:
                                                                          CartTempHoldValues
                                                                              .cookingRequests,
                                                                      nCouponCode:
                                                                          'remove',
                                                                      dataLoading:
                                                                          true,
                                                                      donation:
                                                                          CartTempHoldValues
                                                                              .appliedDonationAmount);
                                                                }
                                                                setState(() {});
                                                              },
                                                              child: const Text(
                                                                'Remove',
                                                                style: TextStyle(
                                                                    fontSize:
                                                                        12,
                                                                    height: 1.4,
                                                                    color: Colors
                                                                        .red,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600),
                                                              ),
                                                            ),
                                                          ],
                                                        )
                                                      : Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            CommonProximaNovaTextWidget(
                                                                text:
                                                                    "Use Coupons",
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: ApplicationColours
                                                                    .headingColor),
                                                            CommonProximaNovaTextWidget(
                                                                text: "Apply",
                                                                fontSize: 12,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                color: ApplicationColours
                                                                    .headingColor),
                                                          ],
                                                        ),
                                                  subtitle: state
                                                              .getCartTestData
                                                              .data
                                                              ?.hasCouponDiscount ==
                                                          true
                                                      ? Text(
                                                          '${state.getCartTestData.data?.couponDiscountMessage}',
                                                          style:
                                                              const TextStyle(
                                                                  fontSize: 10),
                                                        )
                                                      : const Text(
                                                          'Save amount on this order',
                                                          style: TextStyle(
                                                              fontSize: 12),
                                                        ),
                                                ),
                                                if (state.getCartTestData.data
                                                        ?.hasCouponDiscount ==
                                                    false)
                                                  const Divider(),
                                                if (state.getCartTestData.data
                                                        ?.hasCouponDiscount ==
                                                    false)
                                                  const CommonProximaNovaTextWidget(
                                                    text: "View More Coupons >",
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                10.ph,
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    )),
                                // state.getCartTestData.data!.tipStatus.toString() ==
                                //         "1"
                                //     ? const TitleTextWidget(
                                //         title: 'Tip your Delivery Partner',
                                //         fontsize: 14,
                                //         color: ApplicationColours.headingColor)
                                //     : const SizedBox.shrink(),
                                state.getCartTestData.data!.tipStatus
                                            .toString() ==
                                        "1"
                                    ? Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15, vertical: 15),
                                        child: Container(
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: ApplicationColours
                                                      .shadowColor,
                                                  blurRadius: 4,
                                                  offset: Offset(0, 0),
                                                  spreadRadius: 0,
                                                )
                                              ],
                                              borderRadius:
                                                  BorderRadius.circular(10)),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 4),
                                            child: Column(
                                              children: [
                                                BlocBuilder<TipAmountTestCubit,
                                                    TipAmountTestState>(
                                                  builder: (context, tipState) {
                                                    return tipState
                                                                .tipAmountModel ==
                                                            null
                                                        ? const SizedBox
                                                            .shrink()
                                                        : Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    vertical: 8,
                                                                    horizontal:
                                                                        10),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .center,
                                                              children: [
                                                                SizedBox(
                                                                    width: MediaQuery.sizeOf(context)
                                                                            .width *
                                                                        0.5,
                                                                    child: Column(
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment
                                                                                .start,
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          CommonProximaNovaTextWidget(
                                                                              text: tipState.tipAmountModel!.header,
                                                                              color: ApplicationColours.darkColor,
                                                                              fontSize: 15,
                                                                              fontWeight: FontWeight.bold,
                                                                              height: 1.1),
                                                                          CommonProximaNovaTextWidget(
                                                                              text: tipState.tipAmountModel!.description,
                                                                              color: ApplicationColours.darkColor,
                                                                              fontSize: 12,
                                                                              fontWeight: FontWeight.w400,
                                                                              height: 0.8),
                                                                        ])),
                                                                const SizedBox(
                                                                    width: 5),
                                                                SizedBox(
                                                                  width: MediaQuery.sizeOf(
                                                                              context)
                                                                          .width *
                                                                      0.31,
                                                                  height: 70,
                                                                  child: NetworkImageWidget(
                                                                      image: tipState
                                                                          .tipAmountModel!
                                                                          .image),
                                                                )
                                                              ],
                                                            ));
                                                  },
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      vertical: 10,
                                                      horizontal: 5),
                                                  child: tipsLoadigData.isEmpty
                                                      ? BlocConsumer<
                                                          TipAmountTestCubit,
                                                          TipAmountTestState>(
                                                          listener: (context,
                                                              tipState) {
                                                            if (tipState
                                                                    .tipAmountModel !=
                                                                null) {
                                                              tipsList.clear();
                                                              tipsLoadigData =
                                                                  tipState
                                                                      .tipAmountModel!
                                                                      .data;
                                                              for (var element
                                                                  in tipState
                                                                      .tipAmountModel!
                                                                      .data) {
                                                                tipsList.add(element
                                                                    .tipAmount);
                                                              }
                                                              if (CartTempHoldValues
                                                                      .appliedTipAmount !=
                                                                  "") {
                                                                if (tipsList.contains(
                                                                    CartTempHoldValues
                                                                        .appliedTipAmount)) {
                                                                  int ti = tipsList.indexWhere((element) =>
                                                                      element ==
                                                                      CartTempHoldValues
                                                                          .appliedTipAmount);
                                                                  tappedIndex =
                                                                      ti;
                                                                } else {
                                                                  tappedIndex =
                                                                      -2;
                                                                  tipAmount
                                                                          .text =
                                                                      CartTempHoldValues
                                                                          .appliedTipAmount;
                                                                  addTipAmount =
                                                                      true;
                                                                }
                                                              } else {
                                                                setState(() {
                                                                  tipAmount
                                                                      .text = '';
                                                                  tappedIndex =
                                                                      -1;
                                                                  addTipAmount =
                                                                      false;
                                                                  isSelfpick =
                                                                      0;
                                                                });
                                                              }
                                                            }
                                                          },
                                                          builder: (context,
                                                              tipState) {
                                                            return BlocBuilder<
                                                                TipAmountTestCubit,
                                                                TipAmountTestState>(
                                                              builder: (context,
                                                                  tipState) {
                                                                if (tipState
                                                                        .tipAmountModel !=
                                                                    null) {
                                                                  return Column(
                                                                    children: [
                                                                      SizedBox(
                                                                        height:
                                                                            20,
                                                                        width: double
                                                                            .infinity,
                                                                        child: ListView
                                                                            .builder(
                                                                          itemCount: tipState
                                                                              .tipAmountModel!
                                                                              .data
                                                                              .length,
                                                                          shrinkWrap:
                                                                              true,
                                                                          scrollDirection:
                                                                              Axis.horizontal,
                                                                          itemBuilder: (context, index) =>
                                                                              StatefulBuilder(builder: (context, s) {
                                                                            if (CartTempHoldValues.appliedDeliveryType !=
                                                                                "selfpick") {
                                                                              // print(
                                                                              //     'data ${tappedIndex}');
                                                                              bool tipFound = false;
                                                                              if (tappedIndex != -2) {
                                                                                if (double.parse(state.getCartTestData.data!.tipAmount.toString().replaceAll(',', '')) > 0) {
                                                                                  for (int i = 0; i < tipState.tipAmountModel!.data.length; i++) {
                                                                                    if (double.parse(tipState.tipAmountModel!.data[i].tipAmount.toString().replaceAll(',', '')) == double.parse(state.getCartTestData.data!.tipAmount.toString().replaceAll(',', ''))) {
                                                                                      tappedIndex = i;
                                                                                      tipFound = true;
                                                                                      break;
                                                                                    }
                                                                                  }
                                                                                }
                                                                              }
                                                                              if (!tipFound) {
                                                                                if (tappedIndex == -1 && double.parse(state.getCartTestData.data!.tipAmount.toString().replaceAll(',', '')) > 0) {
                                                                                  tipAmount.text = state.getCartTestData.data!.tipAmount.toString().split('.')[0];
                                                                                  WidgetsBinding.instance.addPostFrameCallback((_) {
                                                                                    setState(() {
                                                                                      tappedIndex = -2;
                                                                                    });
                                                                                  });
                                                                                }
                                                                              }
                                                                            }

                                                                            return (index + 1 <= tipState.tipAmountModel!.data.length - 1)
                                                                                ? Padding(
                                                                                    padding: const EdgeInsets.symmetric(horizontal: 6.5),
                                                                                    child: GestureDetector(
                                                                                      onTap: () {
                                                                                        setState(() {
                                                                                          if (tappedIndex == index) {
                                                                                            tappedIndex = -1;
                                                                                            CartTempHoldValues.appliedTipAmount = '';
                                                                                          } else {
                                                                                            addTipAmount = false;
                                                                                            tipAmount.text = "";
                                                                                            tappedIndex = index;
                                                                                            CartTempHoldValues.appliedTipAmount = tipState.tipAmountModel!.data[index].tipAmount;
                                                                                          }
                                                                                        });
                                                                                        setState(() {
                                                                                          isSelfpick = 0;
                                                                                        });
                                                                                        context.read<GetCartTestCubit>().fetchCartTestData(addressChanged: false, getcartloadingData: loadingCardData, customerAddressId: CartTempHoldValues.appliedCustomerAddressId, smile: CartTempHoldValues.appliedSmileAmount, cookingRequests: CartTempHoldValues.cookingRequests, tipAmount: tipState.tipAmountModel!.data[index].tipAmount, dataLoading: true, donation: CartTempHoldValues.appliedDonationAmount);
                                                                                      },
                                                                                      child: Container(
                                                                                        alignment: Alignment.center,
                                                                                        decoration: ShapeDecoration(
                                                                                          color: index == tappedIndex ? ApplicationColours.mainColor : const Color(0xFFFFFFFF),
                                                                                          shape: RoundedRectangleBorder(
                                                                                            side: BorderSide(
                                                                                              width: 0.50,
                                                                                              color: index == tappedIndex ? ApplicationColours.mainColor : const Color(0xFFD9D9D9),
                                                                                            ),
                                                                                            borderRadius: BorderRadius.circular(7),
                                                                                          ),
                                                                                        ),
                                                                                        child: Padding(
                                                                                          padding: const EdgeInsets.symmetric(horizontal: 18),
                                                                                          child: Text(
                                                                                            '${tipState.tipAmountModel!.data[index].emoji} ₹ ${tipState.tipAmountModel!.data[index].tipAmount}',
                                                                                            style: TextStyle(
                                                                                              color: index == tappedIndex ? Colors.white : Colors.black,
                                                                                              fontSize: 12,
                                                                                              fontFamily: 'Montserrat',
                                                                                              fontWeight: FontWeight.w400,
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  )
                                                                                : Padding(
                                                                                    padding: const EdgeInsets.symmetric(horizontal: 6.5),
                                                                                    child: GestureDetector(
                                                                                      onTap: () {
                                                                                        setState(() {
                                                                                          isSelfpick = 0;
                                                                                        });
                                                                                        if (tappedIndex == -2) {
                                                                                          setState(() {
                                                                                            tappedIndex = -1;
                                                                                            CartTempHoldValues.appliedTipAmount = '';
                                                                                            tipAmount.text = '';
                                                                                          });
                                                                                        } else {
                                                                                          setState(() {
                                                                                            tappedIndex = -2;
                                                                                            CartTempHoldValues.appliedTipAmount = '';
                                                                                            tipAmount.text = '';
                                                                                          });
                                                                                        }
                                                                                        context.read<GetCartTestCubit>().fetchCartTestData(addressChanged: false, getcartloadingData: loadingCardData, smile: CartTempHoldValues.appliedSmileAmount, customerAddressId: CartTempHoldValues.appliedCustomerAddressId, cookingRequests: CartTempHoldValues.cookingRequests, tipAmount: CartTempHoldValues.appliedTipAmount, dataLoading: true, donation: CartTempHoldValues.appliedDonationAmount);
                                                                                      },
                                                                                      child: Container(
                                                                                        // alignment: Alignment.center,
                                                                                        decoration: ShapeDecoration(
                                                                                          color: ((tappedIndex == -2)) ? ApplicationColours.mainColor : const Color(0xFFFFFFFF),
                                                                                          shape: RoundedRectangleBorder(
                                                                                            side: BorderSide(
                                                                                              width: 0.50,
                                                                                              color: ((tappedIndex == -2)) ? ApplicationColours.mainColor : const Color(0xFFD9D9D9),
                                                                                            ),
                                                                                            borderRadius: BorderRadius.circular(7),
                                                                                          ),
                                                                                        ),
                                                                                        child: Padding(
                                                                                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 2),
                                                                                          child: Text(
                                                                                            '👏 other',
                                                                                            style: TextStyle(
                                                                                              color: ((tappedIndex == -2)) ? Colors.white : Colors.black,
                                                                                              fontSize: 12,
                                                                                              fontFamily: 'Montserrat',
                                                                                              fontWeight: FontWeight.w400,
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  );
                                                                          }),
                                                                        ),
                                                                      ),
                                                                      (tappedIndex == -2 ||
                                                                              tipAmount.text !=
                                                                                  "")
                                                                          ? Padding(
                                                                              padding: const EdgeInsets.only(top: 10, left: 10, right: 10, bottom: 10),
                                                                              child: TextFormField(
                                                                                maxLines: 1,
                                                                                keyboardType: TextInputType.number,
                                                                                inputFormatters: [
                                                                                  LengthLimitingTextInputFormatter(3),
                                                                                  FilteringTextInputFormatter.allow(
                                                                                    RegExp(r'[0-9]'),
                                                                                  ),
                                                                                  FilteringTextInputFormatter.deny(
                                                                                    RegExp(r'^0+'), //users can't type 0 at 1st position
                                                                                  ),
                                                                                ],
                                                                                onChanged: (value) {},
                                                                                readOnly: addTipAmount,
                                                                                controller: tipAmount,
                                                                                decoration: InputDecoration(
                                                                                    suffixIcon: Padding(
                                                                                      padding: const EdgeInsets.all(8.0),
                                                                                      child: InkWell(
                                                                                        onTap: () {
                                                                                          if (tipAmount.text != '') {
                                                                                            FocusScope.of(context).unfocus();
                                                                                            setState(() {
                                                                                              isSelfpick = 0;
                                                                                            });

                                                                                            if (addTipAmount == false) {
                                                                                              setState(() {
                                                                                                addTipAmount = true;
                                                                                                CartTempHoldValues.appliedTipAmount = tipAmount.text;
                                                                                              });
                                                                                            } else {
                                                                                              setState(() {
                                                                                                addTipAmount = false;
                                                                                                tipAmount.text = "";
                                                                                                CartTempHoldValues.appliedTipAmount = tipAmount.text;
                                                                                              });
                                                                                            }
                                                                                            context.read<GetCartTestCubit>().fetchCartTestData(addressChanged: false, getcartloadingData: loadingCardData, smile: CartTempHoldValues.appliedSmileAmount, customerAddressId: CartTempHoldValues.appliedCustomerAddressId, cookingRequests: CartTempHoldValues.cookingRequests, tipAmount: tipAmount.text, dataLoading: true, donation: CartTempHoldValues.appliedDonationAmount);
                                                                                          } else {
                                                                                            Fluttertoast.showToast(msg: "Enter valid tip amount");
                                                                                          }
                                                                                        },
                                                                                        child: Card(
                                                                                          color: addTipAmount == false ? ApplicationColours.mainColor : Colors.red,
                                                                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                                                                          child: Padding(
                                                                                            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                                                                            child: Text(
                                                                                              addTipAmount == false ? 'Add' : "Remove",
                                                                                              style: TextStyle(
                                                                                                color: tappedIndex == -2 ? Colors.white : Colors.black,
                                                                                                fontSize: 12,
                                                                                                fontFamily: 'Montserrat',
                                                                                                fontWeight: FontWeight.w400,
                                                                                              ),
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                    hintText: 'Enter Tip Amount',
                                                                                    hintStyle: const TextStyle(fontSize: 13, color: Color(0xff3A3A3A)),
                                                                                    contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                                                                    border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(5))),
                                                                                    focusedBorder: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(5)))),
                                                                              ),
                                                                            )
                                                                          : const SizedBox
                                                                              .shrink()
                                                                    ],
                                                                  );
                                                                } else {
                                                                  return SizedBox(
                                                                    height: 20,
                                                                    child: ListView.builder(
                                                                        itemCount:
                                                                            10,
                                                                        shrinkWrap:
                                                                            true,
                                                                        scrollDirection:
                                                                            Axis
                                                                                .horizontal,
                                                                        itemBuilder: (context, index) => buildSimmer1(
                                                                            width:
                                                                                46,
                                                                            height:
                                                                                20)),
                                                                  );
                                                                }
                                                              },
                                                            );
                                                          },
                                                        )
                                                      : Column(
                                                          children: [
                                                            SizedBox(
                                                              height: 20,
                                                              width: double
                                                                  .infinity,
                                                              child: ListView
                                                                  .builder(
                                                                itemCount:
                                                                    tipsLoadigData
                                                                            .length +
                                                                        1,
                                                                shrinkWrap:
                                                                    true,
                                                                scrollDirection:
                                                                    Axis.horizontal,
                                                                itemBuilder: (context,
                                                                        index) =>
                                                                    StatefulBuilder(builder:
                                                                        (context,
                                                                            s) {
                                                                  return (index +
                                                                              1 <=
                                                                          tipsLoadigData.length -
                                                                              1)
                                                                      ? Padding(
                                                                          padding: const EdgeInsets
                                                                              .symmetric(
                                                                              horizontal: 6.5),
                                                                          child:
                                                                              GestureDetector(
                                                                            onTap:
                                                                                () {
                                                                              setState(() {
                                                                                if (tappedIndex == index) {
                                                                                  tappedIndex = -1;
                                                                                  CartTempHoldValues.appliedTipAmount = '';
                                                                                } else {
                                                                                  addTipAmount = false;
                                                                                  tipAmount.text = "";
                                                                                  tappedIndex = index;
                                                                                  CartTempHoldValues.appliedTipAmount = tipsLoadigData[index].tipAmount;
                                                                                }
                                                                              });

                                                                              setState(() {
                                                                                isSelfpick = 0;
                                                                              });
                                                                              context.read<GetCartTestCubit>().fetchCartTestData(addressChanged: false, getcartloadingData: loadingCardData, customerAddressId: CartTempHoldValues.appliedCustomerAddressId, smile: CartTempHoldValues.appliedSmileAmount, cookingRequests: CartTempHoldValues.cookingRequests, tipAmount: tipsLoadigData[index].tipAmount, donation: CartTempHoldValues.appliedDonationAmount);
                                                                            },
                                                                            child:
                                                                                Container(
                                                                              alignment: Alignment.center,
                                                                              decoration: ShapeDecoration(
                                                                                color: index == tappedIndex ? ApplicationColours.mainColor : const Color(0xFFFFFFFF),
                                                                                shape: RoundedRectangleBorder(
                                                                                  side: BorderSide(
                                                                                    width: 0.50,
                                                                                    color: index == tappedIndex ? ApplicationColours.mainColor : const Color(0xFFD9D9D9),
                                                                                  ),
                                                                                  borderRadius: BorderRadius.circular(7),
                                                                                ),
                                                                              ),
                                                                              child: Padding(
                                                                                padding: const EdgeInsets.symmetric(horizontal: 18),
                                                                                child: Text(
                                                                                  '${tipsLoadigData[index].emoji} ₹ ${tipsLoadigData[index].tipAmount}',
                                                                                  style: TextStyle(
                                                                                    color: index == tappedIndex ? Colors.white : Colors.black,
                                                                                    fontSize: 12,
                                                                                    fontFamily: 'Montserrat',
                                                                                    fontWeight: FontWeight.w400,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        )
                                                                      : Padding(
                                                                          padding: const EdgeInsets
                                                                              .symmetric(
                                                                              horizontal: 6.5),
                                                                          child:
                                                                              GestureDetector(
                                                                            onTap:
                                                                                () {
                                                                              if (tappedIndex == -2) {
                                                                                setState(() {
                                                                                  tappedIndex = -1;
                                                                                  CartTempHoldValues.appliedTipAmount = '';
                                                                                });
                                                                              } else {
                                                                                setState(() {
                                                                                  tappedIndex = -2;
                                                                                });
                                                                              }
                                                                            },
                                                                            child:
                                                                                Container(
                                                                              // alignment: Alignment.center,
                                                                              decoration: ShapeDecoration(
                                                                                color: ((tappedIndex == -2)) ? ApplicationColours.mainColor : const Color(0xFFFFFFFF),
                                                                                shape: RoundedRectangleBorder(
                                                                                  side: BorderSide(
                                                                                    width: 0.50,
                                                                                    color: ((tappedIndex == -2)) ? ApplicationColours.mainColor : const Color(0xFFD9D9D9),
                                                                                  ),
                                                                                  borderRadius: BorderRadius.circular(7),
                                                                                ),
                                                                              ),
                                                                              child: Padding(
                                                                                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 2),
                                                                                child: Text(
                                                                                  '👏 other',
                                                                                  style: TextStyle(
                                                                                    color: ((tappedIndex == -2)) ? Colors.white : Colors.black,
                                                                                    fontSize: 12,
                                                                                    fontFamily: 'Montserrat',
                                                                                    fontWeight: FontWeight.w400,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        );
                                                                }),
                                                              ),
                                                            ),
                                                            (tappedIndex ==
                                                                        -2 ||
                                                                    tipAmount
                                                                            .text !=
                                                                        "")
                                                                ? Padding(
                                                                    padding: const EdgeInsets
                                                                        .only(
                                                                        top: 10,
                                                                        left:
                                                                            10,
                                                                        right:
                                                                            10,
                                                                        bottom:
                                                                            10),
                                                                    child:
                                                                        TextFormField(
                                                                      maxLines:
                                                                          1,
                                                                      keyboardType:
                                                                          TextInputType
                                                                              .number,
                                                                      inputFormatters: [
                                                                        LengthLimitingTextInputFormatter(
                                                                            3)
                                                                      ],
                                                                      onChanged:
                                                                          (value) {
                                                                        // tipAmount.text =
                                                                        // CartTempHoldValues
                                                                        //     .cookingRequests = value;
                                                                      },
                                                                      readOnly:
                                                                          addTipAmount,
                                                                      controller:
                                                                          tipAmount,
                                                                      decoration: InputDecoration(
                                                                          suffixIcon: Padding(
                                                                            padding:
                                                                                const EdgeInsets.all(8.0),
                                                                            child:
                                                                                InkWell(
                                                                              onTap: () {
                                                                                FocusScope.of(context).unfocus();
                                                                                setState(() {
                                                                                  isSelfpick = 0;
                                                                                });

                                                                                if (addTipAmount == false) {
                                                                                  setState(() {
                                                                                    addTipAmount = true;
                                                                                    CartTempHoldValues.appliedTipAmount = tipAmount.text;
                                                                                  });
                                                                                } else {
                                                                                  setState(() {
                                                                                    addTipAmount = false;
                                                                                    tipAmount.text = "";
                                                                                    CartTempHoldValues.appliedTipAmount = tipAmount.text;
                                                                                  });
                                                                                }

                                                                                context.read<GetCartTestCubit>().fetchCartTestData(addressChanged: false, getcartloadingData: loadingCardData, smile: CartTempHoldValues.appliedSmileAmount, customerAddressId: CartTempHoldValues.appliedCustomerAddressId, cookingRequests: CartTempHoldValues.cookingRequests, tipAmount: tipAmount.text, donation: CartTempHoldValues.appliedDonationAmount);
                                                                              },
                                                                              child: Card(
                                                                                color: addTipAmount == false ? ApplicationColours.mainColor : Colors.red,
                                                                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                                                                child: Padding(
                                                                                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                                                                  child: Text(
                                                                                    addTipAmount == false ? 'Add' : "Remove",
                                                                                    style: TextStyle(
                                                                                      color: tappedIndex == -2 ? Colors.white : Colors.black,
                                                                                      fontSize: 12,
                                                                                      fontFamily: 'Montserrat',
                                                                                      fontWeight: FontWeight.w400,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          hintText: 'Enter Tip Amount',
                                                                          hintStyle: const TextStyle(fontSize: 13, color: Color(0xff3A3A3A)),
                                                                          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                                                          border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(5))),
                                                                          focusedBorder: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(5)))),
                                                                    ),
                                                                  )
                                                                : const SizedBox
                                                                    .shrink()
                                                          ],
                                                        ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      )
                                    : const SizedBox.shrink(),

                                BlocBuilder<TipAmountTestCubit,
                                    TipAmountTestState>(
                                  builder: (context, tipState) {
                                    return Column(
                                      children: [
                                        tipState.donationDataLoading == true
                                            ? SizedBox.shrink()
                                            : tipState.donationModel == null
                                                ? SizedBox.shrink()
                                                : Container(
                                                    padding: EdgeInsets.all(10),
                                                    margin:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 15),
                                                    decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        boxShadow: const [
                                                          BoxShadow(
                                                            color:
                                                                ApplicationColours
                                                                    .shadowColor,
                                                            blurRadius: 4,
                                                            offset:
                                                                Offset(0, 0),
                                                            spreadRadius: 0,
                                                          )
                                                        ],
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10)),
                                                    child: Column(
                                                      children: [
                                                        Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    vertical: 8,
                                                                    horizontal:
                                                                        4),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .center,
                                                              children: [
                                                                SizedBox(
                                                                    width: MediaQuery.sizeOf(context)
                                                                            .width *
                                                                        0.5,
                                                                    child: Column(
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment
                                                                                .start,
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          CommonProximaNovaTextWidget(
                                                                              text: tipState.donationModel!.header,
                                                                              color: ApplicationColours.darkColor,
                                                                              fontSize: 15,
                                                                              fontWeight: FontWeight.bold,
                                                                              height: 1.1),
                                                                          CommonProximaNovaTextWidget(
                                                                              text: tipState.donationModel!.description,
                                                                              color: ApplicationColours.darkColor,
                                                                              fontSize: 12,
                                                                              fontWeight: FontWeight.w400,
                                                                              height: 0.8),
                                                                        ])),
                                                                const SizedBox(
                                                                    width: 5),
                                                                SizedBox(
                                                                  width: MediaQuery.sizeOf(
                                                                              context)
                                                                          .width *
                                                                      0.31,
                                                                  height: 70,
                                                                  child: NetworkImageWidget(
                                                                      image: tipState
                                                                          .donationModel!
                                                                          .image),
                                                                )
                                                              ],
                                                            )),
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal:
                                                                      8.0),
                                                          child: SizedBox(
                                                              height: 40,
                                                              width: double
                                                                  .infinity,
                                                              child: ListView
                                                                  .builder(
                                                                      itemCount: tipState
                                                                          .donationModel!
                                                                          .data
                                                                          .length,
                                                                      shrinkWrap:
                                                                          true,
                                                                      scrollDirection:
                                                                          Axis
                                                                              .horizontal,
                                                                      itemBuilder: (context,
                                                                              index) =>
                                                                          StatefulBuilder(builder:
                                                                              (context, s) {
                                                                            return GestureDetector(
                                                                              onTap: () {
                                                                                if (tipState.donationModel!.data[index].amount == 'other') {
                                                                                  if (CartTempHoldValues.appliedDonationType == 'other') {
                                                                                    setState(() {
                                                                                      addDonationAmount = false;
                                                                                      CartTempHoldValues.appliedDonationType = '';
                                                                                    });
                                                                                  } else {
                                                                                    setState(() {
                                                                                      addDonationAmount = false;
                                                                                      CartTempHoldValues.appliedDonationType = 'other';
                                                                                    });
                                                                                  }
                                                                                } else {
                                                                                  addDonationAmount = !addDonationAmount;
                                                                                  print('add donation $addDonationAmount');
                                                                                  if (addDonationAmount == false) {
                                                                                    if (tipState.donationModel!.data[index].amount == CartTempHoldValues.appliedDonationAmount) {
                                                                                      setState(() {
                                                                                        CartTempHoldValues.appliedDonationType = '';
                                                                                        CartTempHoldValues.appliedDonationAmount = '';
                                                                                      });
                                                                                    } else {
                                                                                      setState(() {
                                                                                        donationAmountController.text = '';
                                                                                        CartTempHoldValues.appliedDonationType = '';
                                                                                        CartTempHoldValues.appliedDonationAmount = tipState.donationModel!.data[index].amount;
                                                                                      });
                                                                                    }
                                                                                  } else {
                                                                                    setState(() {
                                                                                      donationAmountController.text = '';
                                                                                      CartTempHoldValues.appliedDonationType = '';
                                                                                      CartTempHoldValues.appliedDonationAmount = tipState.donationModel!.data[index].amount;
                                                                                    });
                                                                                  }
                                                                                }
                                                                                print("Temp ${CartTempHoldValues.appliedDonationAmount}");
                                                                                context.read<TipAmountTestCubit>().donationSelected(CartTempHoldValues.appliedDonationAmount);
                                                                                context.read<GetCartTestCubit>().fetchCartTestData(addressChanged: false, getcartloadingData: loadingCardData, smile: CartTempHoldValues.appliedSmileAmount, customerAddressId: CartTempHoldValues.appliedCustomerAddressId, cookingRequests: CartTempHoldValues.cookingRequests, tipAmount: tipAmount.text, donation: CartTempHoldValues.appliedDonationAmount);
                                                                              },
                                                                              child: Container(
                                                                                margin: const EdgeInsets.only(right: 10),
                                                                                alignment: Alignment.center,
                                                                                decoration: ShapeDecoration(
                                                                                  color: CartTempHoldValues.appliedDonationType == ''
                                                                                      ? CartTempHoldValues.appliedDonationAmount == tipState.donationModel!.data[index].amount
                                                                                          ? ApplicationColours.mainColor
                                                                                          : const Color(0xFFFFFFFF)
                                                                                      : CartTempHoldValues.appliedDonationType == tipState.donationModel!.data[index].amount
                                                                                          ? ApplicationColours.mainColor
                                                                                          : const Color(0xFFFFFFFF),
                                                                                  shape: RoundedRectangleBorder(
                                                                                    side: BorderSide(
                                                                                      width: 0.50,
                                                                                      color: CartTempHoldValues.appliedDonationType == ''
                                                                                          ? CartTempHoldValues.appliedDonationAmount == tipState.donationModel!.data[index].amount
                                                                                              ? ApplicationColours.mainColor
                                                                                              : const Color(0xFFD9D9D9)
                                                                                          : CartTempHoldValues.appliedDonationType == tipState.donationModel!.data[index].amount
                                                                                              ? ApplicationColours.mainColor
                                                                                              : const Color(0xFFD9D9D9),
                                                                                    ),
                                                                                    borderRadius: BorderRadius.circular(7),
                                                                                  ),
                                                                                ),
                                                                                child: Padding(
                                                                                  padding: const EdgeInsets.symmetric(horizontal: 18),
                                                                                  child: Column(
                                                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                                                    children: [
                                                                                      Text(
                                                                                        '${tipState.donationModel!.data[index].title}',
                                                                                        style: TextStyle(
                                                                                          color: CartTempHoldValues.appliedDonationType == ''
                                                                                              ? CartTempHoldValues.appliedDonationAmount == tipState.donationModel!.data[index].amount
                                                                                                  ? Colors.white
                                                                                                  : Colors.black
                                                                                              : CartTempHoldValues.appliedDonationType == tipState.donationModel!.data[index].amount
                                                                                                  ? Colors.white
                                                                                                  : Colors.black,
                                                                                          fontSize: 12,
                                                                                          fontFamily: 'Montserrat',
                                                                                          fontWeight: FontWeight.w400,
                                                                                        ),
                                                                                      ),
                                                                                      SizedBox(height: 5),
                                                                                      Text(
                                                                                        tipState.donationModel!.data[index].amount != 'other' ? '₹ ${tipState.donationModel!.data[index].amount}' : tipState.donationModel!.data[index].amount,
                                                                                        style: TextStyle(
                                                                                          color: CartTempHoldValues.appliedDonationType == ''
                                                                                              ? CartTempHoldValues.appliedDonationAmount == tipState.donationModel!.data[index].amount
                                                                                                  ? Colors.white
                                                                                                  : Colors.black
                                                                                              : CartTempHoldValues.appliedDonationType == tipState.donationModel!.data[index].amount
                                                                                                  ? Colors.white
                                                                                                  : Colors.black,
                                                                                          fontSize: 12,
                                                                                          fontFamily: 'Montserrat',
                                                                                          fontWeight: FontWeight.w400,
                                                                                        ),
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            );
                                                                          }))),
                                                        ),
                                                        if (CartTempHoldValues
                                                                .appliedDonationType ==
                                                            'other')
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    top: 10,
                                                                    left: 10,
                                                                    right: 10,
                                                                    bottom: 10),
                                                            child:
                                                                TextFormField(
                                                              maxLines: 1,
                                                              keyboardType:
                                                                  TextInputType
                                                                      .number,
                                                              inputFormatters: [
                                                                LengthLimitingTextInputFormatter(
                                                                    3)
                                                              ],
                                                              onChanged:
                                                                  (value) {
                                                                // tipAmount.text =
                                                                // CartTempHoldValues
                                                                //     .cookingRequests = value;
                                                              },
                                                              readOnly:
                                                                  addDonationAmount,
                                                              controller:
                                                                  donationAmountController,
                                                              decoration:
                                                                  InputDecoration(
                                                                      suffixIcon:
                                                                          Padding(
                                                                        padding: const EdgeInsets
                                                                            .all(
                                                                            8.0),
                                                                        child:
                                                                            InkWell(
                                                                          onTap:
                                                                              () {
                                                                            FocusScope.of(context).unfocus();
                                                                            // context
                                                                            //     .read<TipAmountTestCubit>()
                                                                            //     .donationSelected(donationAmountController.text);
                                                                            if (addDonationAmount ==
                                                                                false) {
                                                                              setState(() {
                                                                                addDonationAmount = true;
                                                                              });
                                                                            } else {
                                                                              setState(() {
                                                                                addDonationAmount = false;
                                                                                donationAmountController.text = "";
                                                                              });
                                                                            }
                                                                            setState(() {
                                                                              CartTempHoldValues.appliedDonationAmount = donationAmountController.text;
                                                                            });
                                                                            context.read<GetCartTestCubit>().fetchCartTestData(
                                                                                addressChanged: false,
                                                                                getcartloadingData: loadingCardData,
                                                                                smile: CartTempHoldValues.appliedSmileAmount,
                                                                                customerAddressId: CartTempHoldValues.appliedCustomerAddressId,
                                                                                cookingRequests: CartTempHoldValues.cookingRequests,
                                                                                tipAmount: tipAmount.text,
                                                                                donation: CartTempHoldValues.appliedDonationAmount);
                                                                          },
                                                                          child:
                                                                              Card(
                                                                            color: addDonationAmount == false
                                                                                ? ApplicationColours.mainColor
                                                                                : Colors.red,
                                                                            shape:
                                                                                RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                                                            child:
                                                                                Padding(
                                                                              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                                                              child: Text(
                                                                                addDonationAmount == false ? 'Add' : "Remove",
                                                                                style: TextStyle(
                                                                                  color: Colors.white,
                                                                                  fontSize: 12,
                                                                                  fontFamily: 'Montserrat',
                                                                                  fontWeight: FontWeight.w400,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      hintText:
                                                                          'Enter Donation Amount',
                                                                      hintStyle: const TextStyle(
                                                                          fontSize:
                                                                              13,
                                                                          color: Color(
                                                                              0xff3A3A3A)),
                                                                      contentPadding: const EdgeInsets
                                                                          .symmetric(
                                                                          horizontal:
                                                                              10,
                                                                          vertical:
                                                                              10),
                                                                      border: const OutlineInputBorder(
                                                                          borderRadius: BorderRadius.all(Radius.circular(
                                                                              5))),
                                                                      focusedBorder:
                                                                          const OutlineInputBorder(
                                                                              borderRadius: BorderRadius.all(Radius.circular(5)))),
                                                            ),
                                                          )
                                                      ],
                                                    ),
                                                  )
                                      ],
                                    );
                                  },
                                ),

                                if (state.getCartTestData.data?.smileSettings
                                        .status ==
                                    "1") ...[
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 15),
                                    child: Card(
                                        color: ApplicationColours.whiteColor,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8)),
                                        elevation: 0,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Image.asset(
                                                'assets/home_page/Frame 686.png',
                                                height: 24,
                                              ),
                                              const SizedBox(
                                                width: 10,
                                              ),
                                              const Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'Donation Fee',
                                                      style: TextStyle(
                                                          fontSize: 12),
                                                    ),
                                                    Text(
                                                      '(Education and oldage and other) ',
                                                      style: TextStyle(
                                                          fontSize: 11),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Row(
                                                children: [
                                                  InkWell(
                                                    onTap: () {
                                                      setState(() {
                                                        isSelfpick = 0;
                                                      });
                                                      if (int.parse(
                                                              CartTempHoldValues
                                                                  .appliedSmileAmount
                                                                  .toString()) >
                                                          0) {
                                                        setState(() {
                                                          CartTempHoldValues
                                                                  .appliedSmileAmount =
                                                              (int.parse(CartTempHoldValues
                                                                          .appliedSmileAmount) -
                                                                      1)
                                                                  .toString();
                                                        });

                                                        context.read<GetCartTestCubit>().fetchCartTestData(
                                                            addressChanged:
                                                                false,
                                                            getcartloadingData:
                                                                loadingCardData,
                                                            customerAddressId:
                                                                CartTempHoldValues
                                                                    .appliedCustomerAddressId,
                                                            cookingRequests:
                                                                CartTempHoldValues
                                                                    .cookingRequests,
                                                            smile: CartTempHoldValues
                                                                .appliedSmileAmount,
                                                            donation:
                                                                CartTempHoldValues
                                                                    .appliedDonationAmount);
                                                      }
                                                    },
                                                    child: Container(
                                                      height: 25,
                                                      width: 25,
                                                      color: ApplicationColours
                                                          .mainColor,
                                                      child: const Center(
                                                        child: Icon(
                                                          Icons.remove,
                                                          color: Colors.white,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 5,
                                                        vertical: 10),
                                                    child: Text(
                                                      '${state.getCartTestData.data?.smileAmount}',
                                                      style: const TextStyle(
                                                          color:
                                                              Color(0xff494949),
                                                          fontSize: 16,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ),
                                                  InkWell(
                                                    onTap: () {
                                                      setState(() {
                                                        setState(() {
                                                          isSelfpick = 0;
                                                        });
                                                        CartTempHoldValues
                                                            .appliedSmileAmount = (double.parse(CartTempHoldValues
                                                                            .appliedSmileAmount
                                                                            .toString()
                                                                            .replaceAll(',',
                                                                                '') ==
                                                                        ""
                                                                    ? state
                                                                        .getCartTestData
                                                                        .data!
                                                                        .smileSettings
                                                                        .amount
                                                                        .toString()
                                                                    : CartTempHoldValues
                                                                        .appliedSmileAmount
                                                                        .toString()) +
                                                                1)
                                                            .toString();
                                                      });

                                                      context.read<GetCartTestCubit>().fetchCartTestData(
                                                          addressChanged: false,
                                                          getcartloadingData:
                                                              loadingCardData,
                                                          customerAddressId:
                                                              CartTempHoldValues
                                                                  .appliedCustomerAddressId,
                                                          cookingRequests:
                                                              CartTempHoldValues
                                                                  .cookingRequests,
                                                          smile: CartTempHoldValues
                                                              .appliedSmileAmount,
                                                          donation:
                                                              CartTempHoldValues
                                                                  .appliedDonationAmount);
                                                    },
                                                    child: Container(
                                                      height: 25,
                                                      width: 25,
                                                      color:
                                                          const Color.fromRGBO(
                                                              92, 2, 126, 1),
                                                      child: const Center(
                                                        child: Icon(
                                                          Icons.add,
                                                          color: Colors.white,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ],
                                          ),
                                        )),
                                  ),
                                ],
                                TitleTextWidget(
                                    title: 'Special Delivery Instructions',
                                    fontsize: 14,
                                    color: ApplicationColours.headingColor),
                                SizedBox(
                                  height: 40,
                                  child: ListView.builder(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12),
                                      itemCount: CartTempHoldValues
                                          .deliveryInstructions.length,
                                      shrinkWrap: true,
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (context, index) => Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 3),
                                            child: InkWell(
                                              onTap: () {
                                                setState(() {
                                                  CartTempHoldValues
                                                          .deliveryInstructions[
                                                              index]
                                                          .status =
                                                      !CartTempHoldValues
                                                          .deliveryInstructions[
                                                              index]
                                                          .status;
                                                });
                                              },
                                              child: Container(
                                                width: 116,
                                                height: 50,
                                                decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    boxShadow: const [
                                                      BoxShadow(
                                                        color:
                                                            ApplicationColours
                                                                .shadowColor,
                                                        blurRadius: 4,
                                                        offset: Offset(0, 0),
                                                        spreadRadius: 0,
                                                      )
                                                    ],
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10)),
                                                // decoration: ShapeDecoration(
                                                //   color: const Color.fromARGB(
                                                //       255, 255, 255, 255),
                                                //   shape: RoundedRectangleBorder(
                                                //       borderRadius:
                                                //           BorderRadius.circular(8)),
                                                // ),
                                                child: Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(horizontal: 5),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 5),
                                                        child: Image.asset(
                                                          deliveryImage[index],
                                                          height: 16,
                                                        ),
                                                      ),
                                                      Expanded(
                                                        // Wrap the text and checkbox with Expanded
                                                        child: Text(
                                                          CartTempHoldValues
                                                              .deliveryInstructions[
                                                                  index]
                                                              .instructionType
                                                              .toString(),
                                                          style:
                                                              const TextStyle(
                                                            color:
                                                                ApplicationColours
                                                                    .darkColor,
                                                            fontSize: 12,
                                                            fontFamily:
                                                                ApplicationFont
                                                                    .manropeFontFamily,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width: 14,
                                                        height: 14,
                                                        child: Transform.scale(
                                                          scale: 0.8,
                                                          child: Checkbox(
                                                            materialTapTargetSize:
                                                                MaterialTapTargetSize
                                                                    .shrinkWrap,
                                                            value: CartTempHoldValues
                                                                .deliveryInstructions[
                                                                    index]
                                                                .status,
                                                            onChanged: (value) {
                                                              setState(() {
                                                                CartTempHoldValues
                                                                    .deliveryInstructions[
                                                                        index]
                                                                    .status = value!;
                                                              });
                                                            },
                                                            visualDensity:
                                                                VisualDensity
                                                                    .compact,
                                                          ),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          )),
                                ),
                                5.ph,
                                TitleTextWidget(
                                    title: 'Bill Details',
                                    fontsize: 14,
                                    color: ApplicationColours.headingColor),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        boxShadow: const [
                                          BoxShadow(
                                            color:
                                                ApplicationColours.shadowColor,
                                            blurRadius: 4,
                                            offset: Offset(0, 0),
                                            spreadRadius: 0,
                                          )
                                        ],
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15, vertical: 8),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              const Text(
                                                'Sub Total',
                                                style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.w500),
                                              ),
                                              Text(
                                                '₹ ${state.getCartTestData.data?.subTotal}',
                                                style: const TextStyle(
                                                    fontSize: 14,
                                                    fontWeight:
                                                        FontWeight.w500),
                                              ),
                                            ],
                                          ),
                                          if (CartTempHoldValues
                                                  .appliedDeliveryType !=
                                              "selfpick")
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 5.0),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  const Text(
                                                    'Delivery partner fee',
                                                    style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  Text(
                                                    double.parse(state
                                                                .getCartTestData
                                                                .data!
                                                                .appliedDeliveryCharge
                                                                .toString()
                                                                .replaceAll(
                                                                    ',', '')) >
                                                            0
                                                        ? '₹ ${state.getCartTestData.data?.appliedDeliveryCharge}'
                                                        : "Free",
                                                    style: TextStyle(
                                                        color: double.parse(state
                                                                    .getCartTestData
                                                                    .data!
                                                                    .appliedDeliveryCharge
                                                                    .toString()
                                                                    .replaceAll(
                                                                        ',',
                                                                        '')) >
                                                                0
                                                            ? ApplicationColours
                                                                .mainColor
                                                            : Colors.green,
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          if (state.getCartTestData.data!
                                              .specialCharges.isNotEmpty)
                                            ListView.builder(
                                              shrinkWrap: true,
                                              physics:
                                                  NeverScrollableScrollPhysics(),
                                              itemCount: state.getCartTestData
                                                  .data!.specialCharges.length,
                                              itemBuilder: (context, index) {
                                                final tax = state
                                                    .getCartTestData
                                                    .data!
                                                    .specialCharges[index];
                                                return Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                    vertical: 4,
                                                  ), // control spacing
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(tax.chargeName ?? "",
                                                          style: const TextStyle(
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500)),
                                                      Text(
                                                          "₹${tax.appliedSpecialChargeAmount ?? "0"}",
                                                          style: const TextStyle(
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500)),
                                                    ],
                                                  ),
                                                );
                                              },
                                            ),
                                          if (double.parse(state.getCartTestData
                                                  .data!.membershipPlanAmount
                                                  .toString()
                                                  .replaceAll(',', '')) >
                                              0) ...[
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 5.0),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  const Text(
                                                    'Membership Plan Amount',
                                                    style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  Text(
                                                    '₹ ${state.getCartTestData.data?.membershipPlanAmount}',
                                                    style: const TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                          if (double.parse(state.getCartTestData
                                                  .data!.donationAmount
                                                  .toString()
                                                  .replaceAll(',', '')) >
                                              0) ...[
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 5.0),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  const Text(
                                                    'Donation Amount',
                                                    style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  Text(
                                                    '₹ ${state.getCartTestData.data?.donationAmount}',
                                                    style: const TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                          if (double.parse(state.getCartTestData
                                                  .data!.smileAmount
                                                  .toString()
                                                  .replaceAll(',', '')) >
                                              0) ...[
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 5.0),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  const Text(
                                                    'Smile Amount',
                                                    style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  Text(
                                                    '₹ ${state.getCartTestData.data?.smileAmount}',
                                                    style: const TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                          if (double.parse(state.getCartTestData
                                                  .data!.tipAmount
                                                  .toString()
                                                  .replaceAll(',', '')) >
                                              0) ...[
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 5.0),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  const Text(
                                                    'Delivery Tip',
                                                    style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  Text(
                                                    '₹ ${(double.tryParse(state.getCartTestData.data!.tipAmount.toString()) ?? 0).toStringAsFixed(2)}',
                                                    style: const TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                          if (double.parse(state
                                                  .getCartTestData
                                                  .data!
                                                  .appliedPlusbenefitAmount
                                                  .toString()
                                                  .replaceAll(',', '')) >
                                              0) ...[
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 5.0),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  const Text(
                                                    'Plus Benfits Amount',
                                                    style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  Text(
                                                    '- ₹ ${state.getCartTestData.data?.appliedPlusbenefitAmount}',
                                                    style: TextStyle(
                                                        fontSize: 14,
                                                        color:
                                                            ApplicationColours
                                                                .mainColor,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                          state.getCartTestData.data
                                                      ?.hasCouponDiscount ==
                                                  true
                                              ? Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          top: 5.0),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      const Text(
                                                        'Coupon Discount',
                                                        style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      ),
                                                      Text(
                                                        '- ₹ ${(double.tryParse(state.getCartTestData.data!.appliedDiscountAmount.toString()) ?? 0).toStringAsFixed(2)}',
                                                        style: const TextStyle(
                                                          color:
                                                              Color(0xFF7EC245),
                                                          fontSize: 14,
                                                          fontFamily: 'Manrope',
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          height: 1.30,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                )
                                              : const SizedBox.shrink(),
                                          double.parse(state
                                                          .getCartTestData
                                                          .data!
                                                          .appliedGstTaxAmount
                                                          .toString()
                                                          .replaceAll(
                                                              ',', '')) ==
                                                      0 ||
                                                  state.getCartTestData.data
                                                          ?.appliedGstTaxAmount ==
                                                      null
                                              ? const SizedBox.shrink()
                                              : Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          top: 5.0),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      const Text(
                                                        'CGST',
                                                        style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      ),
                                                      Text(
                                                        '₹ ${(double.tryParse(state.getCartTestData.data!.appliedGstTaxAmount.toString()) ?? 0).toStringAsFixed(2)}',
                                                        // '₹ ${state.getCartTestData.data?.appliedGstTaxAmount}',
                                                        style: const TextStyle(
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                          double.parse(state
                                                          .getCartTestData
                                                          .data!
                                                          .appliedSgstTaxAmount
                                                          .toString()
                                                          .replaceAll(
                                                              ',', '')) ==
                                                      0 ||
                                                  state.getCartTestData.data
                                                          ?.appliedSgstTaxAmount ==
                                                      null
                                              ? const SizedBox.shrink()
                                              : Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          top: 5.0),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      const Text(
                                                        'SGST',
                                                        style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      ),
                                                      Text(
                                                        '₹ ${(double.tryParse(state.getCartTestData.data!.appliedSgstTaxAmount.toString()) ?? 0).toStringAsFixed(2)}',
                                                        // '₹ ${state.getCartTestData.data?.appliedSgstTaxAmount}',
                                                        style: const TextStyle(
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                          double.parse(state
                                                          .getCartTestData
                                                          .data!
                                                          .appliedOtherTaxAmount
                                                          .toString()
                                                          .replaceAll(
                                                              ',', '')) ==
                                                      0 ||
                                                  state.getCartTestData.data
                                                          ?.appliedOtherTaxAmount ==
                                                      null
                                              ? const SizedBox.shrink()
                                              : Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          top: 5.0),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      const Text(
                                                        'Other Tax',
                                                        style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      ),
                                                      Text(
                                                        '₹ ${(double.tryParse(state.getCartTestData.data!.appliedOtherTaxAmount.toString()) ?? 0).toStringAsFixed(2)}',
                                                        // '₹ ${state.getCartTestData.data?.appliedOtherTaxAmount.toString()}',
                                                        style: const TextStyle(
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                          if (double.parse(state.getCartTestData
                                                  .data!.packingFee
                                                  .toString()
                                                  .replaceAll(',', '')) >
                                              0) ...[
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 5.0),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  const Text(
                                                    'Platform Fee',
                                                    style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  RichText(
                                                      textAlign: TextAlign.end,
                                                      text: TextSpan(children: [
                                                        TextSpan(
                                                          text:
                                                              "₹ ${state.getCartTestData.data?.packingFee}",
                                                          style:
                                                              const TextStyle(
                                                            color:
                                                                ApplicationColours
                                                                    .darkColor,
                                                            fontSize: 14,
                                                            fontFamily:
                                                                ApplicationFont
                                                                    .manropeFontFamily,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                        WidgetSpan(
                                                            child: Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .only(
                                                                        left:
                                                                            10),
                                                                child: Text(
                                                                  "₹${state.getCartTestData.data?.packingFeeCutoff}",
                                                                  style: const TextStyle(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              255,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      fontSize:
                                                                          10,
                                                                      fontFamily:
                                                                          ApplicationFont
                                                                              .manropeFontFamily,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w400,
                                                                      decoration:
                                                                          TextDecoration
                                                                              .lineThrough),
                                                                )))
                                                      ]))
                                                ],
                                              ),
                                            ),
                                          ],
                                          (double.parse(state
                                                          .getCartTestData
                                                          .data!
                                                          .appliedOtherTaxAmount
                                                          .toString()
                                                          .replaceAll(
                                                              ',', '')) ==
                                                      0 &&
                                                  double.parse(state
                                                          .getCartTestData
                                                          .data!
                                                          .appliedSgstTaxAmount
                                                          .toString()
                                                          .replaceAll(
                                                              ',', '')) ==
                                                      0 &&
                                                  double.parse(state
                                                          .getCartTestData
                                                          .data!
                                                          .appliedGstTaxAmount
                                                          .toString()
                                                          .replaceAll(
                                                              ',', '')) ==
                                                      0)
                                              ? const SizedBox.shrink()
                                              : Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(vertical: 7),
                                                  child: CustomPaint(
                                                    painter:
                                                        DottedLinePainter(),
                                                    child: const SizedBox(
                                                      width: double.infinity,
                                                      height: 1,
                                                    ),
                                                  ),
                                                ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Total',
                                                style: TextStyle(
                                                  color: ApplicationColours
                                                      .headingColor,
                                                  fontSize: 16,
                                                  fontFamily: 'Manrope',
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              Text(
                                                ' ₹ ${state.getCartTestData.data?.grandTotal}',
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w500,
                                                    color: ApplicationColours
                                                        .mainColor),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                TitleTextWidget(
                                    title:
                                        'Review your order and address details to avoid\ncancellations',
                                    fontsize: 12,
                                    color: ApplicationColours.headingColor),
                                CancellationCardWidget(
                                    cancelNote: state.getCartTestData.data!
                                        .cancelDisclaimer.description
                                        .toString()),
                                52.ph,
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                    if (state is UpdateCartItemLoading) {
                      loadingCardData = state.getCartTestData;
                      if (reloadsmileamount == false) {
                        CartTempHoldValues.appliedSmileAmount = double.parse(
                                    state.getCartTestData.data!.smileAmount
                                        .toString()
                                        .replaceAll(',', '')) ==
                                0
                            ? state.getCartTestData.data!.smileSettings.amount
                            : state.getCartTestData.data!.smileAmount
                                .toString();

                        reloadsmileamount = true;
                        changeAddress.text = "";
                      }

                      CartTempHoldValues.appliedSmileAmount =
                          state.getCartTestData.data!.smileAmount.toString();

                      return RefreshIndicator(
                        onRefresh: () async {
                          setState(() {
                            isSelfpick = 0;
                          });
                          context.read<GetCartTestCubit>().fetchCartTestData(
                              smile: CartTempHoldValues.appliedSmileAmount,
                              cookingRequests:
                                  CartTempHoldValues.cookingRequests,
                              customerAddressId:
                                  CartTempHoldValues.appliedCustomerAddressId,
                              addressChanged: false,
                              donation:
                                  CartTempHoldValues.appliedDonationAmount);
                        },
                        child: Scaffold(
                          appBar: PreferredSize(
                            preferredSize: const Size(double.infinity, 97),
                            child: CartAppWidget(
                              cartData: state.getCartTestData,
                              fromScreen: widget.fromScreen,
                            ),
                          ),
                          backgroundColor: ApplicationColours.whiteColor,
                          bottomNavigationBar: Container(
                            height: CartTempHoldValues
                                        .appliedCustomerAddressId !=
                                    ""
                                ? double.parse(state.getCartTestData.data!
                                            .appliedDiscountAmount
                                            .toString()
                                            .replaceAll(',', '')) >
                                        0
                                    ? MediaQuery.of(context).size.height * 0.20
                                    : MediaQuery.of(context).size.height * 0.16
                                : double.parse(state.getCartTestData.data!
                                            .appliedDiscountAmount
                                            .toString()
                                            .replaceAll(',', '')) >
                                        0
                                    ? MediaQuery.of(context).size.height * 0.14
                                    : MediaQuery.of(context).size.height * 0.09,
                            color: const Color(0xffffffff),
                            child: Column(
                              children: [
                                if (double.parse(state.getCartTestData.data!
                                        .appliedDiscountAmount
                                        .toString()
                                        .replaceAll(',', '')) >
                                    0)
                                  SavedDiscountWidget(
                                      appliedDiscountAmount: state
                                          .getCartTestData
                                          .data
                                          ?.appliedDiscountAmount
                                          .toString()),
                                CartTempHoldValues.appliedCustomerAddressId !=
                                        ""
                                    ? state.dataLoading == false
                                        ? SizedBox(
                                            height: 50,
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 8.0, right: 8.0),
                                              child: ListTile(
                                                contentPadding:
                                                    const EdgeInsets.all(0),
                                                dense: true,
                                                visualDensity:
                                                    const VisualDensity(
                                                        horizontal: 0,
                                                        vertical: 0),
                                                minLeadingWidth: 10,
                                                leading: Image.asset(
                                                  state
                                                              .getCartTestData
                                                              .data!
                                                              .deliveryAddress
                                                              .addressType ==
                                                          "Home"
                                                      ? PNGAssetsImages.homepng
                                                      : state
                                                                  .getCartTestData
                                                                  .data!
                                                                  .deliveryAddress
                                                                  .addressType ==
                                                              "Work"
                                                          ? PNGAssetsImages
                                                              .workPlace
                                                          : PNGAssetsImages
                                                              .otherAddress,
                                                  height: 30,
                                                  width: 25,
                                                ),
                                                tileColor:
                                                    const Color(0xffffffff),
                                                title: SizedBox(
                                                  width: 500,
                                                  child: RichText(
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    text: TextSpan(
                                                      style: const TextStyle(
                                                        color:
                                                            ApplicationColours
                                                                .darkColor,
                                                        fontSize: 12,
                                                        fontFamily: ApplicationFont
                                                            .manropeFontFamily,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                      children: [
                                                        TextSpan(
                                                          text:
                                                              "${state.getCartTestData.data!.deliveryAddress.addressType} ",
                                                          style:
                                                              const TextStyle(
                                                            fontWeight: FontWeight
                                                                .bold, // Making address type bold
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: state
                                                              .getCartTestData
                                                              .data!
                                                              .deliveryAddress
                                                              .address,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                subtitle: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    const Icon(Icons.person,
                                                        size: 12),
                                                    5.pw,
                                                    Text(
                                                      state
                                                          .getCartTestData
                                                          .data!
                                                          .deliveryAddress
                                                          .customerName,
                                                      style: const TextStyle(
                                                        color:
                                                            Color(0xFF3A3A3A),
                                                        fontSize: 10,
                                                        fontFamily: ApplicationFont
                                                            .manropeFontFamily,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    ),
                                                    5.pw,
                                                    Container(
                                                      color: ApplicationColours
                                                          .blackColor,
                                                      width: 0.5,
                                                      height: 10,
                                                    ),
                                                    5.pw,
                                                    Text(
                                                      state
                                                          .getCartTestData
                                                          .data!
                                                          .deliveryAddress
                                                          .contactNumber,
                                                      style: const TextStyle(
                                                        color:
                                                            Color(0xFF3A3A3A),
                                                        fontSize: 10,
                                                        fontFamily: ApplicationFont
                                                            .manropeFontFamily,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                trailing: TextButton(
                                                  onPressed: () {},
                                                  child: const Text(
                                                    'Change',
                                                    style: TextStyle(
                                                      color: Color(0xff4763FF),
                                                      fontSize: 12,
                                                      fontFamily: ApplicationFont
                                                          .manropeFontFamily,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          )
                                        : Shimmer.fromColors(
                                            baseColor: const Color(0xffF8F8FF),
                                            highlightColor:
                                                const Color(0xcae7e7ee),
                                            child: const SizedBox(
                                                height: 50,
                                                child: Padding(
                                                    padding: EdgeInsets.only(
                                                        left: 8.0, right: 8.0),
                                                    child:
                                                        CommonProximaNovaTextWidget(
                                                      text: '',
                                                    ))),
                                          )
                                    : const SizedBox.shrink(),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 10, horizontal: 15),
                                  child: Row(
                                    children: [
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Total Bill Amount',
                                            style: TextStyle(fontSize: 13),
                                          ),
                                          Text(
                                            '₹ ${state.getCartTestData.data?.grandTotal}',
                                            style: const TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      ValueListenableBuilder(
                                        valueListenable: valueListenable,
                                        builder:
                                            (context, showAddressList, child) {
                                          if (showAddressList &&
                                              CartTempHoldValues
                                                      .appliedCustomerAddressId ==
                                                  "") {
                                            return MaterialButton(
                                              onPressed: () {},
                                              minWidth: 171,
                                              height: 37,
                                              color:
                                                  ApplicationColours.mainColor,
                                              shape: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                  borderSide: BorderSide.none),
                                              child: const Text(
                                                'Add Address',
                                                style: TextStyle(
                                                    color: ApplicationColours
                                                        .whiteColor),
                                              ),
                                            );
                                          } else {
                                            return MaterialButton(
                                              onPressed: () {},
                                              minWidth: 171,
                                              height: 37,
                                              color:
                                                  ApplicationColours.mainColor,
                                              shape: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                  borderSide: BorderSide.none),
                                              child: const Text(
                                                'Proceed to Pay..',
                                                style: TextStyle(
                                                    color: ApplicationColours
                                                        .whiteColor),
                                              ),
                                            );
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          body: SingleChildScrollView(
                            physics: const ScrollPhysics(),
                            controller: controller,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                if (state.getCartTestData.data
                                        ?.membershipPlanId !=
                                    '0')
                                  BlocListener<SubscriptionCubit,
                                      SubscriptionState>(
                                    listener: (context, subscriptionState) {
                                      // TODO: implement listener
                                      if (subscriptionState.removeSubSuccess ==
                                          true) {
                                        setState(() {
                                          CartTempHoldValues.membershipPlanId =
                                              '0';
                                          memberberBottomsheet = true;
                                        });
                                        context
                                            .read<GetCartTestCubit>()
                                            .fetchCartTestData(
                                                customerAddressId:
                                                    CartTempHoldValues
                                                        .appliedCustomerAddressId,
                                                addressChanged: false,
                                                getcartloadingData:
                                                    loadingCardData,
                                                donation: CartTempHoldValues
                                                    .appliedDonationAmount);
                                      }
                                    },
                                    child: MembershipCardWidgetCart(
                                      membershipId: state.getCartTestData.data
                                              ?.membershipPlanId ??
                                          "",
                                      onRemove: subscriptionState
                                                      .removeSubLoad ==
                                                  false &&
                                              removeSubscriptionLoad == false
                                          ? () {
                                              context
                                                  .read<SubscriptionCubit>()
                                                  .removeSubscription(state
                                                          .getCartTestData
                                                          .data
                                                          ?.membershipPlanId ??
                                                      "");
                                              setState(() {
                                                removeSubscriptionLoad = true;
                                              });
                                            }
                                          : null,
                                    ),
                                  ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 15),
                                  child: Column(
                                    children: [
                                      ListView.builder(
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemCount: state.getCartTestData.data
                                            ?.cartItems.length,
                                        shrinkWrap: true,
                                        itemBuilder: (context, index) {
                                          final cartItem = state.getCartTestData
                                              .data?.cartItems[index];
                                          ValueNotifier<int>
                                              itemValueListenable =
                                              ValueNotifier<int>(int.parse(
                                                  cartItem?.qty ?? '0'));

                                          return CartItemCard(
                                            itemValueListenable:
                                                itemValueListenable,
                                            valueData: state.getCartTestData
                                                .data!.cartItems[index],
                                            cuisionType: state
                                                .getCartTestData
                                                .data!
                                                .restaurantInfo
                                                .cuisineTypes,
                                            index: index,
                                            removeTap: null,
                                            addTap: null,
                                          );
                                        },
                                      ),
                                      InkWell(
                                        onTap: () => {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      RestaurantViewScreen(
                                                          arguments: state
                                                              .getCartTestData
                                                              .data!
                                                              .restaurantInfo
                                                              .seoUrl)))
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15, vertical: 8),
                                          child: Container(
                                            decoration: BoxDecoration(
                                                color: Colors.white,
                                                boxShadow: const [
                                                  BoxShadow(
                                                    color: ApplicationColours
                                                        .shadowColor,
                                                    blurRadius: 4,
                                                    offset: Offset(0, 0),
                                                    spreadRadius: 0,
                                                  )
                                                ],
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                            child: const Padding(
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 14, horizontal: 15),
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Icons.add,
                                                    color: ApplicationColours
                                                        .darkColor,
                                                    size: 16,
                                                  ),
                                                  SizedBox(
                                                    width: 10,
                                                  ),
                                                  Text(
                                                    'Add More Items',
                                                    style: TextStyle(
                                                        color:
                                                            ApplicationColours
                                                                .darkColor,
                                                        fontSize: 13),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      BlocBuilder<AddCookingRequestsTestCubit,
                                          bool>(
                                        builder: (context, state) {
                                          return Column(
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15,
                                                        vertical: 8),
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      boxShadow: const [
                                                        BoxShadow(
                                                          color:
                                                              ApplicationColours
                                                                  .shadowColor,
                                                          blurRadius: 4,
                                                          offset: Offset(0, 0),
                                                          spreadRadius: 0,
                                                        )
                                                      ],
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10)),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 14,
                                                            left: 15,
                                                            right: 15,
                                                            bottom: 14),
                                                    child: Row(
                                                      children: [
                                                        Text(
                                                          CartTempHoldValues
                                                                      .cookingRequests ==
                                                                  ''
                                                              ? 'Add Cooking Requests'
                                                              : CartTempHoldValues
                                                                  .cookingRequests,
                                                          style: const TextStyle(
                                                              color:
                                                                  ApplicationColours
                                                                      .darkColor,
                                                              fontSize: 13),
                                                        ),
                                                        const Spacer(),
                                                        InkWell(
                                                          child: Container(
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          50),
                                                              border:
                                                                  Border.all(
                                                                width: 1,
                                                                color: const Color(
                                                                    0xff909090),
                                                              ),
                                                            ),
                                                            child: Icon(
                                                              state
                                                                  ? Icons.remove
                                                                  : Icons.add,
                                                              color: const Color(
                                                                  0xff909090),
                                                              size: 16,
                                                            ),
                                                          ),
                                                          onTap: () {
                                                            // BlocProvider.of<
                                                            //             AddCookingRequestsTestCubit>(
                                                            //         context)
                                                            //     .toggle();
                                                            showModalBottomSheet(
                                                              context: context,
                                                              isScrollControlled:
                                                                  true,
                                                              isDismissible:
                                                                  false,
                                                              enableDrag: false,
                                                              shape:
                                                                  const RoundedRectangleBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .only(
                                                                  topLeft: Radius
                                                                      .circular(
                                                                          15.0), // Adjust the radius as needed
                                                                  topRight: Radius
                                                                      .circular(
                                                                          15.0), // Adjust the radius as needed
                                                                ),
                                                              ),
                                                              builder:
                                                                  (BuildContext
                                                                      context) {
                                                                return Padding(
                                                                  padding: EdgeInsets.only(
                                                                      bottom: MediaQuery.of(
                                                                              context)
                                                                          .viewInsets
                                                                          .bottom,
                                                                      left: 10,
                                                                      right: 10,
                                                                      top: 15),
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .min,
                                                                    children: [
                                                                      Row(
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.spaceBetween,
                                                                          children: [
                                                                            CommonProximaNovaTextWidget(
                                                                                text: "Add Cooking Instructions",
                                                                                fontSize: 16,
                                                                                fontWeight: FontWeight.bold,
                                                                                color: ApplicationColours.headingColor),
                                                                            Container(
                                                                              height: 25,
                                                                              width: 25,
                                                                              decoration: const BoxDecoration(
                                                                                color: Colors.white,
                                                                                shape: BoxShape.circle,
                                                                                boxShadow: [
                                                                                  BoxShadow(
                                                                                    color: ApplicationColours.shadowColor,
                                                                                    spreadRadius: 2,
                                                                                    blurRadius: 5,
                                                                                    offset: Offset(0, 3), // changes position of shadow
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                              child: IconButton(
                                                                                alignment: Alignment.center,
                                                                                onPressed: () {
                                                                                  Navigator.pop(context);
                                                                                },
                                                                                icon: const Icon(Icons.close, size: 10),
                                                                              ),
                                                                            ),
                                                                          ]),
                                                                      15.ph,
                                                                      SizedBox(
                                                                        child:
                                                                            TextFormField(
                                                                          maxLines:
                                                                              6,
                                                                          onChanged:
                                                                              (value) {},
                                                                          controller:
                                                                              cookingRequestsController,
                                                                          decoration: const InputDecoration(
                                                                              hintText: 'Add Cooking Requests',
                                                                              hintStyle: TextStyle(fontSize: 13, color: Color(0xff3A3A3A)),
                                                                              contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                                                              border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(5))),
                                                                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(5)))),
                                                                        ),
                                                                      ),
                                                                      10.ph,
                                                                      MaterialButton(
                                                                          onPressed:
                                                                              () {
                                                                            setState(() {
                                                                              isSelfpick = 0;
                                                                            });
                                                                            context.read<GetCartTestCubit>().fetchCartTestData(
                                                                                addressChanged: false,
                                                                                smile: CartTempHoldValues.appliedSmileAmount,
                                                                                customerAddressId: CartTempHoldValues.appliedCustomerAddressId,
                                                                                cookingRequests: cookingRequestsController.text,
                                                                                tipAmount: tipAmount.text,
                                                                                getcartloadingData: loadingCardData,
                                                                                donation: CartTempHoldValues.appliedDonationAmount);

                                                                            setState(() {
                                                                              CartTempHoldValues.cookingRequests = cookingRequestsController.text;
                                                                            });
                                                                            Navigator.pop(context);
                                                                          },
                                                                          minWidth: double
                                                                              .infinity,
                                                                          height:
                                                                              37,
                                                                          color: ApplicationColours
                                                                              .mainColor,
                                                                          shape: OutlineInputBorder(
                                                                              borderRadius: BorderRadius.circular(5),
                                                                              borderSide: BorderSide.none),
                                                                          child: const Text(
                                                                            'ADD',
                                                                            style:
                                                                                TextStyle(
                                                                              color: ApplicationColours.whiteColor,
                                                                              fontSize: 16,
                                                                              fontFamily: ApplicationFont.manropeFontFamily,
                                                                              fontWeight: FontWeight.w600,
                                                                            ),
                                                                          ))
                                                                    ],
                                                                  ),
                                                                );
                                                              },
                                                            );
                                                          },
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          );
                                        },
                                      )
                                    ],
                                  ),
                                ),
                                TitleTextWidget(
                                    title: 'Offers and Benefits',
                                    fontsize: 14,
                                    color: ApplicationColours.headingColor),
                                InkWell(
                                    overlayColor: WidgetStateColor.resolveWith(
                                        (states) => Colors.transparent),
                                    onTap: () async {
                                      if (state.getCartTestData.data
                                              ?.hasCouponDiscount ==
                                          true) {
                                      } else {
                                        List result = await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    const ApplyCoupon()));
                                        if (result[0] == true) {
                                          CartTempHoldValues.appliedCoupon =
                                              result[1];
                                          setState(() {
                                            isSelfpick = 0;
                                          });
                                          // ignore: use_build_context_synchronously
                                          context
                                              .read<GetCartTestCubit>()
                                              .fetchCartTestData(
                                                  addressChanged: false,
                                                  smile: CartTempHoldValues
                                                      .appliedSmileAmount,
                                                  getcartloadingData:
                                                      loadingCardData,
                                                  cookingRequests:
                                                      CartTempHoldValues
                                                          .cookingRequests,
                                                  customerAddressId:
                                                      CartTempHoldValues
                                                          .appliedCustomerAddressId,
                                                  nCouponCode: result[1],
                                                  donation: CartTempHoldValues
                                                      .appliedDonationAmount);
                                        } else {
                                          CartTempHoldValues.appliedCoupon = '';
                                          setState(() {
                                            isSelfpick = 0;
                                          });
                                          // ignore: use_build_context_synchronously
                                          context
                                              .read<GetCartTestCubit>()
                                              .fetchCartTestData(
                                                  addressChanged: false,
                                                  smile: CartTempHoldValues
                                                      .appliedSmileAmount,
                                                  getcartloadingData:
                                                      loadingCardData,
                                                  customerAddressId:
                                                      CartTempHoldValues
                                                          .appliedCustomerAddressId,
                                                  cookingRequests:
                                                      CartTempHoldValues
                                                          .cookingRequests,
                                                  nCouponCode: 'remove',
                                                  donation: CartTempHoldValues
                                                      .appliedDonationAmount);
                                        }
                                      }
                                      setState(() {});
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15),
                                      child: Column(
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                                color: Colors.white,
                                                boxShadow: const [
                                                  BoxShadow(
                                                    color: ApplicationColours
                                                        .shadowColor,
                                                    blurRadius: 4,
                                                    offset: Offset(0, 0),
                                                    spreadRadius: 0,
                                                  )
                                                ],
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                            child: Column(
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        Colors.blue.shade50,
                                                        Colors.blue.shade100
                                                      ],
                                                    ),
                                                    borderRadius:
                                                        const BorderRadius
                                                            .vertical(
                                                            top:
                                                                Radius.circular(
                                                                    12)),
                                                  ),
                                                  padding:
                                                      const EdgeInsets.all(12),
                                                  child: Row(
                                                    children: const [
                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                                "Save Extra by applying",
                                                                style: TextStyle(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold)),
                                                            SizedBox(height: 4),
                                                            Text(
                                                                "Coupons on every order",
                                                                style: TextStyle(
                                                                    fontSize:
                                                                        12)),
                                                          ],
                                                        ),
                                                      ),
                                                      Icon(Icons.percent,
                                                          color: Colors.blue,
                                                          size: 32),
                                                    ],
                                                  ),
                                                ),
                                                ListTile(
                                                  dense: true,
                                                  visualDensity:
                                                      const VisualDensity(
                                                          vertical: -1.5),
                                                  leading: Image.asset(
                                                    'assets/home_page/cart_gift.png',
                                                    height: 30,
                                                  ),
                                                  title: state
                                                              .getCartTestData
                                                              .data
                                                              ?.hasCouponDiscount ==
                                                          true
                                                      ? Row(
                                                          children: [
                                                            Expanded(
                                                              child: Text(
                                                                '"${state.getCartTestData.data?.couponCode}" applied',
                                                                style: TextStyle(
                                                                    fontSize: 14,
                                                                    // height: 1.4,
                                                                    color: ApplicationColours.mainColor,
                                                                    fontWeight: FontWeight.w500),
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                              width: 5,
                                                            ),
                                                            InkWell(
                                                              onTap: () {
                                                                if (state
                                                                        .getCartTestData
                                                                        .data
                                                                        ?.hasCouponDiscount ==
                                                                    true) {
                                                                  isSelfpick =
                                                                      0;
                                                                  CartTempHoldValues
                                                                      .appliedCoupon = '';
                                                                  context.read<GetCartTestCubit>().fetchCartTestData(
                                                                      addressChanged:
                                                                          false,
                                                                      getcartloadingData:
                                                                          loadingCardData,
                                                                      smile: CartTempHoldValues
                                                                          .appliedSmileAmount,
                                                                      customerAddressId:
                                                                          CartTempHoldValues
                                                                              .appliedCustomerAddressId,
                                                                      cookingRequests:
                                                                          CartTempHoldValues
                                                                              .cookingRequests,
                                                                      nCouponCode:
                                                                          'remove',
                                                                      donation:
                                                                          CartTempHoldValues
                                                                              .appliedDonationAmount);
                                                                }
                                                                setState(() {});
                                                              },
                                                              child: const Text(
                                                                'Remove',
                                                                style: TextStyle(
                                                                    fontSize:
                                                                        12,
                                                                    height: 1.4,
                                                                    color: Colors
                                                                        .red,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600),
                                                              ),
                                                            ),
                                                          ],
                                                        )
                                                      : const Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            CommonProximaNovaTextWidget(
                                                              text:
                                                                  "Use Coupons",
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                            CommonProximaNovaTextWidget(
                                                              text: "Apply",
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                            ),
                                                          ],
                                                        ),
                                                  subtitle: state
                                                              .getCartTestData
                                                              .data
                                                              ?.hasCouponDiscount ==
                                                          true
                                                      ? Text(
                                                          '${state.getCartTestData.data?.couponDiscountMessage}',
                                                          style:
                                                              const TextStyle(
                                                                  fontSize: 10),
                                                        )
                                                      : const Text(
                                                          'Save amount on this order',
                                                          style: TextStyle(
                                                              fontSize: 12),
                                                        ),
                                                ),
                                                if (state.getCartTestData.data
                                                        ?.hasCouponDiscount ==
                                                    false)
                                                  const Divider(),
                                                if (state.getCartTestData.data
                                                        ?.hasCouponDiscount ==
                                                    false)
                                                  const CommonProximaNovaTextWidget(
                                                    text: "View More Coupons >",
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                10.ph,
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    )),
                                // state.getCartTestData.data!.tipStatus.toString() ==
                                //         "1"
                                //     ? const TitleTextWidget(
                                //         title: 'Tip your Delivery Partner',
                                //         fontsize: 14,
                                //         color: ApplicationColours.headingColor)
                                //     : const SizedBox.shrink(),
                                state.getCartTestData.data!.tipStatus
                                            .toString() ==
                                        "1"
                                    ? Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15),
                                        child: Container(
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: ApplicationColours
                                                      .shadowColor,
                                                  blurRadius: 4,
                                                  offset: Offset(0, 0),
                                                  spreadRadius: 0,
                                                )
                                              ],
                                              borderRadius:
                                                  BorderRadius.circular(10)),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 4),
                                            child: Column(
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      vertical: 10,
                                                      horizontal: 5),
                                                  child: tipsLoadigData.isEmpty
                                                      ? BlocConsumer<
                                                          TipAmountTestCubit,
                                                          TipAmountTestState>(
                                                          listener:
                                                              (context, state) {
                                                            if (state
                                                                    .tipAmountModel !=
                                                                null) {
                                                              tipsList.clear();
                                                              tipsLoadigData = state
                                                                  .tipAmountModel!
                                                                  .data;
                                                              for (var element
                                                                  in state
                                                                      .tipAmountModel!
                                                                      .data) {
                                                                tipsList.add(element
                                                                    .tipAmount);
                                                              }
                                                              if (CartTempHoldValues
                                                                      .appliedTipAmount !=
                                                                  "") {
                                                                if (tipsList.contains(
                                                                    CartTempHoldValues
                                                                        .appliedTipAmount)) {
                                                                  int ti = tipsList.indexWhere((element) =>
                                                                      element ==
                                                                      CartTempHoldValues
                                                                          .appliedTipAmount);
                                                                  tappedIndex =
                                                                      ti;
                                                                } else {
                                                                  tappedIndex =
                                                                      -2;
                                                                  tipAmount
                                                                          .text =
                                                                      CartTempHoldValues
                                                                          .appliedTipAmount;
                                                                  addTipAmount =
                                                                      true;
                                                                }
                                                              } else {
                                                                tappedIndex =
                                                                    -1;
                                                              }
                                                            }
                                                          },
                                                          builder:
                                                              (context, state) {
                                                            return BlocBuilder<
                                                                TipAmountTestCubit,
                                                                TipAmountTestState>(
                                                              builder: (context,
                                                                  state) {
                                                                if (state
                                                                        .tipAmountModel !=
                                                                    null) {
                                                                  return Column(
                                                                    children: [
                                                                      Padding(
                                                                          padding: EdgeInsets.symmetric(
                                                                              vertical:
                                                                                  8,
                                                                              horizontal:
                                                                                  10),
                                                                          child:
                                                                              Row(
                                                                            mainAxisAlignment:
                                                                                MainAxisAlignment.start,
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.center,
                                                                            children: [
                                                                              SizedBox(
                                                                                  width: MediaQuery.sizeOf(context).width * 0.5,
                                                                                  child: Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: [
                                                                                    CommonProximaNovaTextWidget(text: state.tipAmountModel!.header, color: ApplicationColours.darkColor, fontSize: 15, fontWeight: FontWeight.bold, height: 1.1),
                                                                                    CommonProximaNovaTextWidget(text: state.tipAmountModel!.description, color: ApplicationColours.darkColor, fontSize: 12, fontWeight: FontWeight.w400, height: 0.8),
                                                                                  ])),
                                                                              SizedBox(width: 5),
                                                                              SizedBox(
                                                                                width: MediaQuery.sizeOf(context).width * 0.31,
                                                                                height: 70,
                                                                                child: NetworkImageWidget(image: state.tipAmountModel!.image),
                                                                              )
                                                                            ],
                                                                          )),
                                                                      SizedBox(
                                                                        height:
                                                                            20,
                                                                        width: double
                                                                            .infinity,
                                                                        child: ListView
                                                                            .builder(
                                                                          itemCount: state
                                                                              .tipAmountModel!
                                                                              .data
                                                                              .length,
                                                                          shrinkWrap:
                                                                              true,
                                                                          scrollDirection:
                                                                              Axis.horizontal,
                                                                          itemBuilder: (context, index) =>
                                                                              StatefulBuilder(builder: (context, s) {
                                                                            return (index <= state.tipAmountModel!.data.length - 1)
                                                                                ? Padding(
                                                                                    padding: const EdgeInsets.symmetric(horizontal: 6.5),
                                                                                    child: GestureDetector(
                                                                                      onTap: () {
                                                                                        setState(() {
                                                                                          if (tappedIndex == index) {
                                                                                            tappedIndex = -1;
                                                                                            CartTempHoldValues.appliedTipAmount = '';
                                                                                          } else {
                                                                                            addTipAmount = false;
                                                                                            tipAmount.text = "";
                                                                                            tappedIndex = index;
                                                                                            CartTempHoldValues.appliedTipAmount = state.tipAmountModel!.data[index].tipAmount;
                                                                                          }
                                                                                        });
                                                                                        setState(() {
                                                                                          isSelfpick = 0;
                                                                                        });
                                                                                        context.read<GetCartTestCubit>().fetchCartTestData(addressChanged: false, getcartloadingData: loadingCardData, customerAddressId: CartTempHoldValues.appliedCustomerAddressId, smile: CartTempHoldValues.appliedSmileAmount, cookingRequests: CartTempHoldValues.cookingRequests, tipAmount: state.tipAmountModel!.data[index].tipAmount, donation: CartTempHoldValues.appliedDonationAmount);
                                                                                      },
                                                                                      child: Container(
                                                                                        alignment: Alignment.center,
                                                                                        decoration: ShapeDecoration(
                                                                                          color: index == tappedIndex ? ApplicationColours.mainColor : const Color(0xFFFFFFFF),
                                                                                          shape: RoundedRectangleBorder(
                                                                                            side: BorderSide(
                                                                                              width: 0.50,
                                                                                              color: index == tappedIndex ? ApplicationColours.mainColor : const Color(0xFFD9D9D9),
                                                                                            ),
                                                                                            borderRadius: BorderRadius.circular(7),
                                                                                          ),
                                                                                        ),
                                                                                        child: Padding(
                                                                                          padding: const EdgeInsets.symmetric(horizontal: 18),
                                                                                          child: Text(
                                                                                            '${state.tipAmountModel!.data[index].emoji} ₹ ${state.tipAmountModel!.data[index].tipAmount}',
                                                                                            style: TextStyle(
                                                                                              color: index == tappedIndex ? Colors.white : Colors.black,
                                                                                              fontSize: 12,
                                                                                              fontFamily: 'Montserrat',
                                                                                              fontWeight: FontWeight.w400,
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  )
                                                                                : Padding(
                                                                                    padding: const EdgeInsets.symmetric(horizontal: 6.5),
                                                                                    child: GestureDetector(
                                                                                      onTap: () {
                                                                                        if (tappedIndex == -2) {
                                                                                          setState(() {
                                                                                            tappedIndex = -1;
                                                                                            CartTempHoldValues.appliedTipAmount = '';
                                                                                          });
                                                                                        } else {
                                                                                          setState(() {
                                                                                            tappedIndex = -2;
                                                                                          });
                                                                                        }
                                                                                      },
                                                                                      child: Container(
                                                                                        // alignment: Alignment.center,
                                                                                        decoration: ShapeDecoration(
                                                                                          color: ((tappedIndex == -2)) ? ApplicationColours.mainColor : const Color(0xFFFFFFFF),
                                                                                          shape: RoundedRectangleBorder(
                                                                                            side: BorderSide(
                                                                                              width: 0.50,
                                                                                              color: ((tappedIndex == -2)) ? ApplicationColours.mainColor : const Color(0xFFD9D9D9),
                                                                                            ),
                                                                                            borderRadius: BorderRadius.circular(7),
                                                                                          ),
                                                                                        ),
                                                                                        child: Padding(
                                                                                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 2),
                                                                                          child: Text(
                                                                                            'other',
                                                                                            style: TextStyle(
                                                                                              color: ((tappedIndex == -2)) ? Colors.white : Colors.black,
                                                                                              fontSize: 12,
                                                                                              fontFamily: 'Montserrat',
                                                                                              fontWeight: FontWeight.w400,
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  );
                                                                          }),
                                                                        ),
                                                                      ),
                                                                      (tappedIndex == -2 ||
                                                                              tipAmount.text !=
                                                                                  "")
                                                                          ? Padding(
                                                                              padding: const EdgeInsets.only(top: 10, left: 10, right: 10, bottom: 10),
                                                                              child: TextFormField(
                                                                                maxLines: 1,
                                                                                keyboardType: TextInputType.number,
                                                                                inputFormatters: [
                                                                                  LengthLimitingTextInputFormatter(3)
                                                                                ],
                                                                                onChanged: (value) {},
                                                                                readOnly: addTipAmount,
                                                                                controller: tipAmount,
                                                                                decoration: InputDecoration(
                                                                                    suffixIcon: Padding(
                                                                                      padding: const EdgeInsets.all(8.0),
                                                                                      child: InkWell(
                                                                                        onTap: () {
                                                                                          FocusScope.of(context).unfocus();
                                                                                          setState(() {
                                                                                            isSelfpick = 0;
                                                                                          });

                                                                                          if (addTipAmount == false) {
                                                                                            setState(() {
                                                                                              addTipAmount = true;
                                                                                              CartTempHoldValues.appliedTipAmount = tipAmount.text;
                                                                                            });
                                                                                          } else {
                                                                                            setState(() {
                                                                                              addTipAmount = false;
                                                                                              tipAmount.text = "";
                                                                                              CartTempHoldValues.appliedTipAmount = tipAmount.text;
                                                                                            });
                                                                                          }
                                                                                          context.read<GetCartTestCubit>().fetchCartTestData(addressChanged: false, getcartloadingData: loadingCardData, smile: CartTempHoldValues.appliedSmileAmount, customerAddressId: CartTempHoldValues.appliedCustomerAddressId, cookingRequests: CartTempHoldValues.cookingRequests, tipAmount: tipAmount.text, donation: CartTempHoldValues.appliedDonationAmount);
                                                                                        },
                                                                                        child: Card(
                                                                                          color: addTipAmount == false ? ApplicationColours.mainColor : Colors.red,
                                                                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                                                                          child: Padding(
                                                                                            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                                                                            child: Text(
                                                                                              addTipAmount == false ? 'Add' : "Remove",
                                                                                              style: TextStyle(
                                                                                                color: tappedIndex == -2 ? Colors.white : Colors.black,
                                                                                                fontSize: 12,
                                                                                                fontFamily: 'Montserrat',
                                                                                                fontWeight: FontWeight.w400,
                                                                                              ),
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                    hintText: 'Enter Tip Amount',
                                                                                    hintStyle: const TextStyle(fontSize: 13, color: Color(0xff3A3A3A)),
                                                                                    contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                                                                    border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(5))),
                                                                                    focusedBorder: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(5)))),
                                                                              ),
                                                                            )
                                                                          : const SizedBox
                                                                              .shrink()
                                                                    ],
                                                                  );
                                                                } else {
                                                                  return SizedBox(
                                                                    height: 20,
                                                                    child: ListView.builder(
                                                                        itemCount:
                                                                            10,
                                                                        shrinkWrap:
                                                                            true,
                                                                        scrollDirection:
                                                                            Axis
                                                                                .horizontal,
                                                                        itemBuilder: (context, index) => buildSimmer1(
                                                                            width:
                                                                                46,
                                                                            height:
                                                                                20)),
                                                                  );
                                                                }
                                                              },
                                                            );
                                                          },
                                                        )
                                                      : Column(
                                                          children: [
                                                            SizedBox(
                                                              height: 20,
                                                              width: double
                                                                  .infinity,
                                                              child: ListView
                                                                  .builder(
                                                                itemCount:
                                                                    tipsLoadigData
                                                                            .length +
                                                                        1,
                                                                shrinkWrap:
                                                                    true,
                                                                scrollDirection:
                                                                    Axis.horizontal,
                                                                itemBuilder: (context,
                                                                        index) =>
                                                                    StatefulBuilder(builder:
                                                                        (context,
                                                                            s) {
                                                                  return (index <=
                                                                          tipsLoadigData.length -
                                                                              1)
                                                                      ? Padding(
                                                                          padding: const EdgeInsets
                                                                              .symmetric(
                                                                              horizontal: 6.5),
                                                                          child:
                                                                              GestureDetector(
                                                                            onTap:
                                                                                () {
                                                                              setState(() {
                                                                                if (tappedIndex == index) {
                                                                                  tappedIndex = -1;
                                                                                  CartTempHoldValues.appliedTipAmount = '';
                                                                                } else {
                                                                                  addTipAmount = false;
                                                                                  tipAmount.text = "";
                                                                                  tappedIndex = index;
                                                                                  CartTempHoldValues.appliedTipAmount = tipsLoadigData[index].tipAmount;
                                                                                }
                                                                              });

                                                                              setState(() {
                                                                                isSelfpick = 0;
                                                                              });
                                                                              context.read<GetCartTestCubit>().fetchCartTestData(addressChanged: false, getcartloadingData: loadingCardData, customerAddressId: CartTempHoldValues.appliedCustomerAddressId, smile: CartTempHoldValues.appliedSmileAmount, cookingRequests: CartTempHoldValues.cookingRequests, tipAmount: tipsLoadigData[index].tipAmount, donation: CartTempHoldValues.appliedDonationAmount);
                                                                            },
                                                                            child:
                                                                                Container(
                                                                              alignment: Alignment.center,
                                                                              decoration: ShapeDecoration(
                                                                                color: index == tappedIndex ? ApplicationColours.mainColor : const Color(0xFFFFFFFF),
                                                                                shape: RoundedRectangleBorder(
                                                                                  side: BorderSide(
                                                                                    width: 0.50,
                                                                                    color: index == tappedIndex ? ApplicationColours.mainColor : const Color(0xFFD9D9D9),
                                                                                  ),
                                                                                  borderRadius: BorderRadius.circular(7),
                                                                                ),
                                                                              ),
                                                                              child: Padding(
                                                                                padding: const EdgeInsets.symmetric(horizontal: 18),
                                                                                child: Text(
                                                                                  '${tipsLoadigData[index].emoji} ₹ ${tipsLoadigData[index].tipAmount}',
                                                                                  style: TextStyle(
                                                                                    color: index == tappedIndex ? Colors.white : Colors.black,
                                                                                    fontSize: 12,
                                                                                    fontFamily: 'Montserrat',
                                                                                    fontWeight: FontWeight.w400,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        )
                                                                      : Padding(
                                                                          padding: const EdgeInsets
                                                                              .symmetric(
                                                                              horizontal: 6.5),
                                                                          child:
                                                                              GestureDetector(
                                                                            onTap:
                                                                                () {
                                                                              if (tappedIndex == -2) {
                                                                                setState(() {
                                                                                  tappedIndex = -1;
                                                                                  CartTempHoldValues.appliedTipAmount = '';
                                                                                });
                                                                              } else {
                                                                                setState(() {
                                                                                  tappedIndex = -2;
                                                                                });
                                                                              }
                                                                            },
                                                                            child:
                                                                                Container(
                                                                              // alignment: Alignment.center,
                                                                              decoration: ShapeDecoration(
                                                                                color: ((tappedIndex == -2)) ? ApplicationColours.mainColor : const Color(0xFFFFFFFF),
                                                                                shape: RoundedRectangleBorder(
                                                                                  side: BorderSide(
                                                                                    width: 0.50,
                                                                                    color: ((tappedIndex == -2)) ? ApplicationColours.mainColor : const Color(0xFFD9D9D9),
                                                                                  ),
                                                                                  borderRadius: BorderRadius.circular(7),
                                                                                ),
                                                                              ),
                                                                              child: Padding(
                                                                                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 2),
                                                                                child: Text(
                                                                                  'other',
                                                                                  style: TextStyle(
                                                                                    color: ((tappedIndex == -2)) ? Colors.white : Colors.black,
                                                                                    fontSize: 12,
                                                                                    fontFamily: 'Montserrat',
                                                                                    fontWeight: FontWeight.w400,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        );
                                                                }),
                                                              ),
                                                            ),
                                                            (tappedIndex ==
                                                                        -2 ||
                                                                    tipAmount
                                                                            .text !=
                                                                        "")
                                                                ? Padding(
                                                                    padding: const EdgeInsets
                                                                        .only(
                                                                        top: 10,
                                                                        left:
                                                                            10,
                                                                        right:
                                                                            10,
                                                                        bottom:
                                                                            10),
                                                                    child:
                                                                        TextFormField(
                                                                      maxLines:
                                                                          1,
                                                                      keyboardType:
                                                                          TextInputType
                                                                              .number,
                                                                      inputFormatters: [
                                                                        LengthLimitingTextInputFormatter(
                                                                            3)
                                                                      ],
                                                                      onChanged:
                                                                          (value) {
                                                                        // tipAmount.text =
                                                                        // CartTempHoldValues
                                                                        //     .cookingRequests = value;
                                                                      },
                                                                      readOnly:
                                                                          addTipAmount,
                                                                      controller:
                                                                          tipAmount,
                                                                      decoration: InputDecoration(
                                                                          suffixIcon: Padding(
                                                                            padding:
                                                                                const EdgeInsets.all(8.0),
                                                                            child:
                                                                                InkWell(
                                                                              onTap: () {
                                                                                FocusScope.of(context).unfocus();
                                                                                setState(() {
                                                                                  isSelfpick = 0;
                                                                                });

                                                                                if (addTipAmount == false) {
                                                                                  setState(() {
                                                                                    addTipAmount = true;
                                                                                    CartTempHoldValues.appliedTipAmount = tipAmount.text;
                                                                                  });
                                                                                } else {
                                                                                  setState(() {
                                                                                    addTipAmount = false;
                                                                                    tipAmount.text = "";
                                                                                    CartTempHoldValues.appliedTipAmount = tipAmount.text;
                                                                                  });
                                                                                }

                                                                                context.read<GetCartTestCubit>().fetchCartTestData(addressChanged: false, getcartloadingData: loadingCardData, smile: CartTempHoldValues.appliedSmileAmount, customerAddressId: CartTempHoldValues.appliedCustomerAddressId, cookingRequests: CartTempHoldValues.cookingRequests, tipAmount: tipAmount.text, donation: CartTempHoldValues.appliedDonationAmount);
                                                                              },
                                                                              child: Card(
                                                                                color: addTipAmount == false ? ApplicationColours.mainColor : Colors.red,
                                                                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                                                                child: Padding(
                                                                                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                                                                  child: Text(
                                                                                    addTipAmount == false ? 'Add' : "Remove",
                                                                                    style: TextStyle(
                                                                                      color: tappedIndex == -2 ? Colors.white : Colors.black,
                                                                                      fontSize: 12,
                                                                                      fontFamily: 'Montserrat',
                                                                                      fontWeight: FontWeight.w400,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          hintText: 'Enter Tip Amount',
                                                                          hintStyle: const TextStyle(fontSize: 13, color: Color(0xff3A3A3A)),
                                                                          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                                                          border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(5))),
                                                                          focusedBorder: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(5)))),
                                                                    ),
                                                                  )
                                                                : const SizedBox
                                                                    .shrink()
                                                          ],
                                                        ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      )
                                    : const SizedBox.shrink(),
                                BlocBuilder<TipAmountTestCubit,
                                    TipAmountTestState>(
                                  builder: (context, tipState) {
                                    return Column(
                                      children: [
                                        tipState.donationDataLoading == true
                                            ? SizedBox.shrink()
                                            : tipState.donationModel == null
                                                ? SizedBox.shrink()
                                                : Container(
                                                    padding: EdgeInsets.all(10),
                                                    margin:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 15),
                                                    decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        boxShadow: const [
                                                          BoxShadow(
                                                            color:
                                                                ApplicationColours
                                                                    .shadowColor,
                                                            blurRadius: 4,
                                                            offset:
                                                                Offset(0, 0),
                                                            spreadRadius: 0,
                                                          )
                                                        ],
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10)),
                                                    child: Column(
                                                      children: [
                                                        Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    vertical: 8,
                                                                    horizontal:
                                                                        4),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .center,
                                                              children: [
                                                                SizedBox(
                                                                    width: MediaQuery.sizeOf(context)
                                                                            .width *
                                                                        0.5,
                                                                    child: Column(
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment
                                                                                .start,
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          CommonProximaNovaTextWidget(
                                                                              text: tipState.donationModel!.header,
                                                                              color: ApplicationColours.darkColor,
                                                                              fontSize: 15,
                                                                              fontWeight: FontWeight.bold,
                                                                              height: 1.1),
                                                                          CommonProximaNovaTextWidget(
                                                                              text: tipState.donationModel!.description,
                                                                              color: ApplicationColours.darkColor,
                                                                              fontSize: 12,
                                                                              fontWeight: FontWeight.w400,
                                                                              height: 0.8),
                                                                        ])),
                                                                const SizedBox(
                                                                    width: 5),
                                                                SizedBox(
                                                                  width: MediaQuery.sizeOf(
                                                                              context)
                                                                          .width *
                                                                      0.31,
                                                                  height: 70,
                                                                  child: NetworkImageWidget(
                                                                      image: tipState
                                                                          .donationModel!
                                                                          .image),
                                                                )
                                                              ],
                                                            )),
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal:
                                                                      8.0),
                                                          child: SizedBox(
                                                              height: 40,
                                                              width: double
                                                                  .infinity,
                                                              child: ListView
                                                                  .builder(
                                                                      itemCount: tipState
                                                                          .donationModel!
                                                                          .data
                                                                          .length,
                                                                      shrinkWrap:
                                                                          true,
                                                                      scrollDirection:
                                                                          Axis
                                                                              .horizontal,
                                                                      itemBuilder: (context,
                                                                              index) =>
                                                                          StatefulBuilder(builder:
                                                                              (context, s) {
                                                                            return GestureDetector(
                                                                              onTap: () {
                                                                                if (tipState.donationModel!.data[index].amount == 'other') {
                                                                                  if (CartTempHoldValues.appliedDonationType == 'other') {
                                                                                    setState(() {
                                                                                      addDonationAmount = false;
                                                                                      CartTempHoldValues.appliedDonationType = '';
                                                                                    });
                                                                                  } else {
                                                                                    setState(() {
                                                                                      addDonationAmount = false;
                                                                                      CartTempHoldValues.appliedDonationType = 'other';
                                                                                    });
                                                                                  }
                                                                                } else {
                                                                                  addDonationAmount = !addDonationAmount;
                                                                                  print('add donation $addDonationAmount');
                                                                                  if (addDonationAmount == false) {
                                                                                    if (tipState.donationModel!.data[index].amount == CartTempHoldValues.appliedDonationAmount) {
                                                                                      setState(() {
                                                                                        CartTempHoldValues.appliedDonationType = '';
                                                                                        CartTempHoldValues.appliedDonationAmount = '';
                                                                                      });
                                                                                    } else {
                                                                                      setState(() {
                                                                                        donationAmountController.text = '';
                                                                                        CartTempHoldValues.appliedDonationType = '';
                                                                                        CartTempHoldValues.appliedDonationAmount = tipState.donationModel!.data[index].amount;
                                                                                      });
                                                                                    }
                                                                                  } else {
                                                                                    setState(() {
                                                                                      donationAmountController.text = '';
                                                                                      CartTempHoldValues.appliedDonationType = '';
                                                                                      CartTempHoldValues.appliedDonationAmount = tipState.donationModel!.data[index].amount;
                                                                                    });
                                                                                  }
                                                                                }
                                                                                print("Temp 1${CartTempHoldValues.appliedDonationAmount}");
                                                                                context.read<TipAmountTestCubit>().donationSelected(tipState.donationModel!.data[index].amount);
                                                                                context.read<GetCartTestCubit>().fetchCartTestData(addressChanged: false, getcartloadingData: loadingCardData, smile: CartTempHoldValues.appliedSmileAmount, customerAddressId: CartTempHoldValues.appliedCustomerAddressId, cookingRequests: CartTempHoldValues.cookingRequests, tipAmount: tipAmount.text, donation: tipState.donationModel!.data[index].amount);
                                                                              },
                                                                              child: Container(
                                                                                margin: const EdgeInsets.only(right: 10),
                                                                                alignment: Alignment.center,
                                                                                decoration: ShapeDecoration(
                                                                                  color: CartTempHoldValues.appliedDonationType == ''
                                                                                      ? CartTempHoldValues.appliedDonationAmount == tipState.donationModel!.data[index].amount
                                                                                          ? ApplicationColours.mainColor
                                                                                          : const Color(0xFFFFFFFF)
                                                                                      : CartTempHoldValues.appliedDonationType == tipState.donationModel!.data[index].amount
                                                                                          ? ApplicationColours.mainColor
                                                                                          : const Color(0xFFFFFFFF),
                                                                                  shape: RoundedRectangleBorder(
                                                                                    side: BorderSide(
                                                                                      width: 0.50,
                                                                                      color: CartTempHoldValues.appliedDonationType == ''
                                                                                          ? CartTempHoldValues.appliedDonationAmount == tipState.donationModel!.data[index].amount
                                                                                              ? ApplicationColours.mainColor
                                                                                              : const Color(0xFFD9D9D9)
                                                                                          : CartTempHoldValues.appliedDonationType == tipState.donationModel!.data[index].amount
                                                                                              ? ApplicationColours.mainColor
                                                                                              : const Color(0xFFD9D9D9),
                                                                                    ),
                                                                                    borderRadius: BorderRadius.circular(7),
                                                                                  ),
                                                                                ),
                                                                                child: Padding(
                                                                                  padding: const EdgeInsets.symmetric(horizontal: 18),
                                                                                  child: Column(
                                                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                                                    children: [
                                                                                      Text(
                                                                                        '${tipState.donationModel!.data[index].title}',
                                                                                        style: TextStyle(
                                                                                          color: CartTempHoldValues.appliedDonationType == ''
                                                                                              ? CartTempHoldValues.appliedDonationAmount == tipState.donationModel!.data[index].amount
                                                                                                  ? Colors.white
                                                                                                  : Colors.black
                                                                                              : CartTempHoldValues.appliedDonationType == tipState.donationModel!.data[index].amount
                                                                                                  ? Colors.white
                                                                                                  : Colors.black,
                                                                                          fontSize: 12,
                                                                                          fontFamily: 'Montserrat',
                                                                                          fontWeight: FontWeight.w400,
                                                                                        ),
                                                                                      ),
                                                                                      SizedBox(height: 5),
                                                                                      Text(
                                                                                        tipState.donationModel!.data[index].amount != 'other' ? '₹ ${tipState.donationModel!.data[index].amount}' : tipState.donationModel!.data[index].amount,
                                                                                        style: TextStyle(
                                                                                          color: CartTempHoldValues.appliedDonationType == ''
                                                                                              ? CartTempHoldValues.appliedDonationAmount == tipState.donationModel!.data[index].amount
                                                                                                  ? Colors.white
                                                                                                  : Colors.black
                                                                                              : CartTempHoldValues.appliedDonationType == tipState.donationModel!.data[index].amount
                                                                                                  ? Colors.white
                                                                                                  : Colors.black,
                                                                                          fontSize: 12,
                                                                                          fontFamily: 'Montserrat',
                                                                                          fontWeight: FontWeight.w400,
                                                                                        ),
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            );
                                                                          }))),
                                                        ),
                                                        if (CartTempHoldValues
                                                                .appliedDonationType ==
                                                            'other')
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    top: 10,
                                                                    left: 10,
                                                                    right: 10,
                                                                    bottom: 10),
                                                            child:
                                                                TextFormField(
                                                              maxLines: 1,
                                                              keyboardType:
                                                                  TextInputType
                                                                      .number,
                                                              inputFormatters: [
                                                                LengthLimitingTextInputFormatter(
                                                                    3)
                                                              ],
                                                              onChanged:
                                                                  (value) {
                                                                // tipAmount.text =
                                                                // CartTempHoldValues
                                                                //     .cookingRequests = value;
                                                              },
                                                              readOnly:
                                                                  addDonationAmount,
                                                              controller:
                                                                  donationAmountController,
                                                              decoration:
                                                                  InputDecoration(
                                                                      suffixIcon:
                                                                          Padding(
                                                                        padding: const EdgeInsets
                                                                            .all(
                                                                            8.0),
                                                                        child:
                                                                            InkWell(
                                                                          onTap:
                                                                              () {
                                                                            FocusScope.of(context).unfocus();
                                                                            // context
                                                                            //     .read<TipAmountTestCubit>()
                                                                            //     .donationSelected(donationAmountController.text);
                                                                            if (addDonationAmount ==
                                                                                false) {
                                                                              setState(() {
                                                                                addDonationAmount = true;
                                                                              });
                                                                            } else {
                                                                              setState(() {
                                                                                addDonationAmount = false;
                                                                                donationAmountController.text = "";
                                                                              });
                                                                            }

                                                                            setState(() {
                                                                              CartTempHoldValues.appliedDonationAmount = donationAmountController.text;
                                                                            });

                                                                            context.read<GetCartTestCubit>().fetchCartTestData(
                                                                                addressChanged: false,
                                                                                getcartloadingData: loadingCardData,
                                                                                smile: CartTempHoldValues.appliedSmileAmount,
                                                                                customerAddressId: CartTempHoldValues.appliedCustomerAddressId,
                                                                                cookingRequests: CartTempHoldValues.cookingRequests,
                                                                                tipAmount: tipAmount.text,
                                                                                donation: CartTempHoldValues.appliedDonationAmount);
                                                                          },
                                                                          child:
                                                                              Card(
                                                                            color: addDonationAmount == false
                                                                                ? ApplicationColours.mainColor
                                                                                : Colors.red,
                                                                            shape:
                                                                                RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                                                            child:
                                                                                Padding(
                                                                              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                                                              child: Text(
                                                                                addDonationAmount == false ? 'Add' : "Remove",
                                                                                style: TextStyle(
                                                                                  color: Colors.white,
                                                                                  fontSize: 12,
                                                                                  fontFamily: 'Montserrat',
                                                                                  fontWeight: FontWeight.w400,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      hintText:
                                                                          'Enter Donation Amount',
                                                                      hintStyle: const TextStyle(
                                                                          fontSize:
                                                                              13,
                                                                          color: Color(
                                                                              0xff3A3A3A)),
                                                                      contentPadding: const EdgeInsets
                                                                          .symmetric(
                                                                          horizontal:
                                                                              10,
                                                                          vertical:
                                                                              10),
                                                                      border: const OutlineInputBorder(
                                                                          borderRadius: BorderRadius.all(Radius.circular(
                                                                              5))),
                                                                      focusedBorder:
                                                                          const OutlineInputBorder(
                                                                              borderRadius: BorderRadius.all(Radius.circular(5)))),
                                                            ),
                                                          )
                                                      ],
                                                    ),
                                                  )
                                      ],
                                    );
                                  },
                                ),

                                if (state.getCartTestData.data?.smileSettings
                                        .status ==
                                    "1") ...[
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 15),
                                    child: Card(
                                        color: ApplicationColours.whiteColor,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8)),
                                        elevation: 0,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Image.asset(
                                                'assets/home_page/Frame 686.png',
                                                height: 24,
                                              ),
                                              const SizedBox(
                                                width: 10,
                                              ),
                                              const Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'Donation Fee',
                                                      style: TextStyle(
                                                          fontSize: 12),
                                                    ),
                                                    Text(
                                                      '(Education and oldage and other) ',
                                                      style: TextStyle(
                                                          fontSize: 11),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Row(
                                                children: [
                                                  InkWell(
                                                    onTap: () {
                                                      setState(() {
                                                        isSelfpick = 0;
                                                      });
                                                      if (int.parse(
                                                              CartTempHoldValues
                                                                  .appliedSmileAmount
                                                                  .toString()) >
                                                          0) {
                                                        setState(() {
                                                          CartTempHoldValues
                                                                  .appliedSmileAmount =
                                                              (int.parse(CartTempHoldValues
                                                                          .appliedSmileAmount) -
                                                                      1)
                                                                  .toString();
                                                        });

                                                        context.read<GetCartTestCubit>().fetchCartTestData(
                                                            addressChanged:
                                                                false,
                                                            getcartloadingData:
                                                                loadingCardData,
                                                            customerAddressId:
                                                                CartTempHoldValues
                                                                    .appliedCustomerAddressId,
                                                            cookingRequests:
                                                                CartTempHoldValues
                                                                    .cookingRequests,
                                                            smile: CartTempHoldValues
                                                                .appliedSmileAmount,
                                                            donation:
                                                                CartTempHoldValues
                                                                    .appliedDonationAmount);
                                                      }
                                                    },
                                                    child: Container(
                                                      height: 25,
                                                      width: 25,
                                                      color: ApplicationColours
                                                          .mainColor,
                                                      child: const Center(
                                                        child: Icon(
                                                          Icons.remove,
                                                          color: Colors.white,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 5,
                                                        vertical: 10),
                                                    child: Text(
                                                      '${state.getCartTestData.data?.smileAmount}',
                                                      style: const TextStyle(
                                                          color:
                                                              Color(0xff494949),
                                                          fontSize: 16,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ),
                                                  InkWell(
                                                    onTap: () {
                                                      setState(() {
                                                        setState(() {
                                                          isSelfpick = 0;
                                                        });
                                                        CartTempHoldValues
                                                            .appliedSmileAmount = (int.parse(CartTempHoldValues
                                                                            .appliedSmileAmount ==
                                                                        ""
                                                                    ? state
                                                                        .getCartTestData
                                                                        .data!
                                                                        .smileSettings
                                                                        .amount
                                                                        .toString()
                                                                    : CartTempHoldValues
                                                                        .appliedSmileAmount
                                                                        .toString()) +
                                                                1)
                                                            .toString();
                                                      });

                                                      context.read<GetCartTestCubit>().fetchCartTestData(
                                                          addressChanged: false,
                                                          getcartloadingData:
                                                              loadingCardData,
                                                          customerAddressId:
                                                              CartTempHoldValues
                                                                  .appliedCustomerAddressId,
                                                          cookingRequests:
                                                              CartTempHoldValues
                                                                  .cookingRequests,
                                                          smile: CartTempHoldValues
                                                              .appliedSmileAmount,
                                                          donation:
                                                              CartTempHoldValues
                                                                  .appliedDonationAmount);
                                                    },
                                                    child: Container(
                                                      height: 25,
                                                      width: 25,
                                                      color: ApplicationColours
                                                          .mainColor,
                                                      child: const Center(
                                                        child: Icon(
                                                          Icons.add,
                                                          color: Colors.white,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ],
                                          ),
                                        )),
                                  ),
                                ],
                                TitleTextWidget(
                                    title: 'Special Delivery Instructions',
                                    fontsize: 14,
                                    color: ApplicationColours.headingColor),
                                SizedBox(
                                  height: 40,
                                  child: ListView.builder(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12),
                                      itemCount: CartTempHoldValues
                                          .deliveryInstructions.length,
                                      shrinkWrap: true,
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (context, index) => Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 3),
                                            child: InkWell(
                                              onTap: () {
                                                setState(() {
                                                  CartTempHoldValues
                                                          .deliveryInstructions[
                                                              index]
                                                          .status =
                                                      !CartTempHoldValues
                                                          .deliveryInstructions[
                                                              index]
                                                          .status;
                                                });
                                              },
                                              child: Container(
                                                width: 116,
                                                height: 50,
                                                decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    boxShadow: const [
                                                      BoxShadow(
                                                        color:
                                                            ApplicationColours
                                                                .shadowColor,
                                                        blurRadius: 4,
                                                        offset: Offset(0, 0),
                                                        spreadRadius: 0,
                                                      )
                                                    ],
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10)),
                                                // decoration: ShapeDecoration(
                                                //   color: const Color.fromARGB(
                                                //       255, 255, 255, 255),
                                                //   shape: RoundedRectangleBorder(
                                                //       borderRadius:
                                                //           BorderRadius.circular(8)),
                                                // ),
                                                child: Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(horizontal: 5),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 5),
                                                        child: Image.asset(
                                                          deliveryImage[index],
                                                          height: 16,
                                                        ),
                                                      ),
                                                      Expanded(
                                                        // Wrap the text and checkbox with Expanded
                                                        child: Text(
                                                          CartTempHoldValues
                                                              .deliveryInstructions[
                                                                  index]
                                                              .instructionType
                                                              .toString(),
                                                          style:
                                                              const TextStyle(
                                                            color:
                                                                ApplicationColours
                                                                    .darkColor,
                                                            fontSize: 12,
                                                            fontFamily:
                                                                ApplicationFont
                                                                    .manropeFontFamily,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width: 14,
                                                        height: 14,
                                                        child: Transform.scale(
                                                          scale: 0.8,
                                                          child: Checkbox(
                                                            materialTapTargetSize:
                                                                MaterialTapTargetSize
                                                                    .shrinkWrap,
                                                            value: CartTempHoldValues
                                                                .deliveryInstructions[
                                                                    index]
                                                                .status,
                                                            onChanged: (value) {
                                                              setState(() {
                                                                CartTempHoldValues
                                                                    .deliveryInstructions[
                                                                        index]
                                                                    .status = value!;
                                                              });
                                                            },
                                                            visualDensity:
                                                                VisualDensity
                                                                    .compact,
                                                          ),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          )),
                                ),
                                5.ph,
                                TitleTextWidget(
                                    title: 'Bill Details',
                                    fontsize: 14,
                                    color: ApplicationColours.headingColor),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        boxShadow: const [
                                          BoxShadow(
                                            color:
                                                ApplicationColours.shadowColor,
                                            blurRadius: 4,
                                            offset: Offset(0, 0),
                                            spreadRadius: 0,
                                          )
                                        ],
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15, vertical: 8),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Shimmer.fromColors(
                                            baseColor: const Color(0xffF8F8FF),
                                            highlightColor:
                                                const Color(0xcae7e7ee),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                const Text(
                                                  'Sub Total',
                                                  style: TextStyle(
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w500),
                                                ),
                                                Text(
                                                  '₹ ${state.getCartTestData.data?.subTotal}',
                                                  style: const TextStyle(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w500),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Shimmer.fromColors(
                                            baseColor: const Color(0xffF8F8FF),
                                            highlightColor:
                                                const Color(0xcae7e7ee),
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 5.0),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  const Text(
                                                    'Delivery partner fee',
                                                    style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  Text(
                                                    state.getCartTestData.data
                                                                ?.appliedDeliveryCharge ==
                                                            0
                                                        ? "Free"
                                                        : '₹ ${state.getCartTestData.data?.appliedDeliveryCharge}',
                                                    style: TextStyle(
                                                        color: state
                                                                    .getCartTestData
                                                                    .data
                                                                    ?.appliedDeliveryCharge ==
                                                                0
                                                            ? ApplicationColours
                                                                .mainColor
                                                            : Colors.black,
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          ListView.builder(
                                            shrinkWrap: true,
                                            physics:
                                                NeverScrollableScrollPhysics(),
                                            itemCount: state.getCartTestData
                                                .data!.specialCharges.length,
                                            itemBuilder: (context, index) {
                                              final tax = state.getCartTestData
                                                  .data!.specialCharges[index];
                                              return Shimmer.fromColors(
                                                baseColor:
                                                    const Color(0xffF8F8FF),
                                                highlightColor:
                                                    const Color(0xcae7e7ee),
                                                child: Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                    vertical: 4,
                                                  ), // control spacing
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(tax.chargeName ?? "",
                                                          style: const TextStyle(
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500)),
                                                      Text(
                                                          "₹${tax.appliedSpecialChargeAmount ?? "0"}",
                                                          style: const TextStyle(
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500)),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                          if (double.parse(state.getCartTestData
                                                  .data!.membershipPlanAmount
                                                  .toString()
                                                  .replaceAll(',', '')) >
                                              0) ...[
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 5.0),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  const Text(
                                                    'Membership Plan Amount',
                                                    style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  Text(
                                                    '₹ ${state.getCartTestData.data?.membershipPlanAmount}',
                                                    style: const TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                          if (double.parse(state.getCartTestData
                                                  .data!.smileAmount
                                                  .toString()
                                                  .replaceAll(',', '')) >
                                              0) ...[
                                            Shimmer.fromColors(
                                              baseColor:
                                                  const Color(0xffF8F8FF),
                                              highlightColor:
                                                  const Color(0xcae7e7ee),
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    const Text(
                                                      'Smile Amount',
                                                      style: TextStyle(
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                    Text(
                                                      '₹ ${state.getCartTestData.data?.smileAmount}',
                                                      style: const TextStyle(
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                          if (double.parse(state.getCartTestData
                                                  .data!.tipAmount
                                                  .toString()
                                                  .replaceAll(',', '')) >
                                              0) ...[
                                            Shimmer.fromColors(
                                              baseColor:
                                                  const Color(0xffF8F8FF),
                                              highlightColor:
                                                  const Color(0xcae7e7ee),
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    const Text(
                                                      'Delivery Tip',
                                                      style: TextStyle(
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                    Text(
                                                      '₹ ${(double.tryParse(state.getCartTestData.data!.tipAmount.toString()) ?? 0).toStringAsFixed(2)}',
                                                      style: const TextStyle(
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                          if (double.parse(state
                                                  .getCartTestData
                                                  .data!
                                                  .appliedPlusbenefitAmount
                                                  .toString()
                                                  .replaceAll(',', '')) >
                                              0) ...[
                                            Shimmer.fromColors(
                                              baseColor:
                                                  const Color(0xffF8F8FF),
                                              highlightColor:
                                                  const Color(0xcae7e7ee),
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    const Text(
                                                      'Plus Benfits Amount',
                                                      style: TextStyle(
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                    Text(
                                                      '- ₹ ${state.getCartTestData.data?.appliedPlusbenefitAmount}',
                                                      style: TextStyle(
                                                          fontSize: 14,
                                                          color:
                                                              ApplicationColours
                                                                  .mainColor,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                          state.getCartTestData.data
                                                      ?.hasCouponDiscount ==
                                                  true
                                              ? Shimmer.fromColors(
                                                  baseColor:
                                                      const Color(0xffF8F8FF),
                                                  highlightColor:
                                                      const Color(0xcae7e7ee),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 5.0),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        const Text(
                                                          'Coupon Discount',
                                                          style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                        ),
                                                        Text(
                                                          '- ₹ ${(double.tryParse(state.getCartTestData.data!.appliedDiscountAmount.toString()) ?? 0).toStringAsFixed(2)}',
                                                          style:
                                                              const TextStyle(
                                                            color: Color(
                                                                0xFF7EC245),
                                                            fontSize: 14,
                                                            fontFamily:
                                                                'Manrope',
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            height: 1.30,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                )
                                              : const SizedBox.shrink(),
                                          double.parse(state
                                                          .getCartTestData
                                                          .data!
                                                          .appliedGstTaxAmount
                                                          .toString()
                                                          .replaceAll(
                                                              ',', '')) ==
                                                      0 ||
                                                  state.getCartTestData.data
                                                          ?.appliedGstTaxAmount ==
                                                      null
                                              ? const SizedBox.shrink()
                                              : Shimmer.fromColors(
                                                  baseColor:
                                                      const Color(0xffF8F8FF),
                                                  highlightColor:
                                                      const Color(0xcae7e7ee),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 5.0),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        const Text(
                                                          'CGST',
                                                          style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                        ),
                                                        Text(
                                                          '₹ ${(double.tryParse(state.getCartTestData.data!.appliedGstTaxAmount.toString()) ?? 0).toStringAsFixed(2)}',
                                                          // '₹ ${state.getCartTestData.data?.appliedGstTaxAmount}',
                                                          style: const TextStyle(
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                          double.parse(state
                                                          .getCartTestData
                                                          .data!
                                                          .appliedSgstTaxAmount
                                                          .toString()
                                                          .replaceAll(
                                                              ',', '')) ==
                                                      0 ||
                                                  state.getCartTestData.data
                                                          ?.appliedSgstTaxAmount ==
                                                      null
                                              ? const SizedBox.shrink()
                                              : Shimmer.fromColors(
                                                  baseColor:
                                                      const Color(0xffF8F8FF),
                                                  highlightColor:
                                                      const Color(0xcae7e7ee),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 5.0),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        const Text(
                                                          'SGST',
                                                          style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                        ),
                                                        Text(
                                                          '₹ ${(double.tryParse(state.getCartTestData.data!.appliedSgstTaxAmount.toString()) ?? 0).toStringAsFixed(2)}',
                                                          // '₹ ${state.getCartTestData.data?.appliedSgstTaxAmount}',
                                                          style: const TextStyle(
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                          double.parse(state
                                                          .getCartTestData
                                                          .data!
                                                          .appliedOtherTaxAmount
                                                          .toString()
                                                          .replaceAll(
                                                              ',', '')) ==
                                                      0 ||
                                                  state.getCartTestData.data
                                                          ?.appliedOtherTaxAmount ==
                                                      null
                                              ? const SizedBox.shrink()
                                              : Shimmer.fromColors(
                                                  baseColor:
                                                      const Color(0xffF8F8FF),
                                                  highlightColor:
                                                      const Color(0xcae7e7ee),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 5.0),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        const Text(
                                                          'Other Tax',
                                                          style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                        ),
                                                        Text(
                                                          '₹ ${(double.tryParse(state.getCartTestData.data!.appliedOtherTaxAmount.toString()) ?? 0).toStringAsFixed(2)}',
                                                          // '₹ ${state.getCartTestData.data?.appliedOtherTaxAmount.toString()}',
                                                          style: const TextStyle(
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                          if (double.parse(state.getCartTestData
                                                  .data!.packingFee
                                                  .toString()
                                                  .replaceAll(',', '')) >
                                              0) ...[
                                            Shimmer.fromColors(
                                              baseColor:
                                                  const Color(0xffF8F8FF),
                                              highlightColor:
                                                  const Color(0xcae7e7ee),
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    const Text(
                                                      'Platform Fee',
                                                      style: TextStyle(
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                    RichText(
                                                        textAlign:
                                                            TextAlign.end,
                                                        text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text:
                                                                    "₹ ${state.getCartTestData.data?.packingFee}",
                                                                style:
                                                                    const TextStyle(
                                                                  color: ApplicationColours
                                                                      .darkColor,
                                                                  fontSize: 14,
                                                                  fontFamily:
                                                                      ApplicationFont
                                                                          .manropeFontFamily,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                              ),
                                                              WidgetSpan(
                                                                  child: Padding(
                                                                      padding: const EdgeInsets.only(left: 10),
                                                                      child: Text(
                                                                        "₹${state.getCartTestData.data?.packingFeeCutoff}",
                                                                        style: const TextStyle(
                                                                            color: Color.fromARGB(
                                                                                255,
                                                                                0,
                                                                                0,
                                                                                0),
                                                                            fontSize:
                                                                                10,
                                                                            fontFamily:
                                                                                ApplicationFont.manropeFontFamily,
                                                                            fontWeight: FontWeight.w400,
                                                                            decoration: TextDecoration.lineThrough),
                                                                      )))
                                                            ]))
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                          (double.parse(state
                                                          .getCartTestData
                                                          .data!
                                                          .appliedOtherTaxAmount
                                                          .toString()
                                                          .replaceAll(
                                                              ',', '')) ==
                                                      0 &&
                                                  double.parse(state
                                                          .getCartTestData
                                                          .data!
                                                          .appliedSgstTaxAmount
                                                          .toString()
                                                          .replaceAll(
                                                              ',', '')) ==
                                                      0 &&
                                                  double.parse(state
                                                          .getCartTestData
                                                          .data!
                                                          .appliedGstTaxAmount
                                                          .toString()
                                                          .replaceAll(
                                                              ',', '')) ==
                                                      0)
                                              ? const SizedBox.shrink()
                                              : Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(vertical: 7),
                                                  child: CustomPaint(
                                                    painter:
                                                        DottedLinePainter(),
                                                    child: const SizedBox(
                                                      width: double.infinity,
                                                      height: 1,
                                                    ),
                                                  ),
                                                ),
                                          Shimmer.fromColors(
                                            baseColor: const Color(0xffF8F8FF),
                                            highlightColor:
                                                const Color(0xcae7e7ee),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  'Total',
                                                  style: TextStyle(
                                                    color: ApplicationColours
                                                        .headingColor,
                                                    fontSize: 16,
                                                    fontFamily: 'Manrope',
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                                Text(
                                                  ' ₹ ${state.getCartTestData.data?.grandTotal}',
                                                  style: TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: ApplicationColours
                                                          .mainColor),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                TitleTextWidget(
                                    title:
                                        'Review your order and address details to avoid\ncancellations',
                                    fontsize: 12,
                                    color: ApplicationColours.headingColor),
                                const CancellationCardWidget(cancelNote: ''),
                                52.ph,
                              ],
                            ),
                          ),
                        ),
                      );
                    } else {
                      return const ShimmerCartWidget();
                    }
                  },
                );
              },
            ),
          );
        }
      },
    );
  }

  Future<dynamic> selectDeliveryOption(
      BuildContext context, String totalPrice, String vendorId) {
    return showModalBottomSheet(
      shape: const OutlineInputBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          borderSide: BorderSide.none),
      context: context,
      enableDrag: false,
      builder: (context) {
        context.read<TesttimeslotCubit>().emptyTimeSlot();
        ValueNotifier<String> timeSlat =
            ValueNotifier<String>('Select Time Slot');
        ValueNotifier<String> dateSlat =
            ValueNotifier<String>('Select the Date');
        Future<void> selectTime(BuildContext context) async {
          TimeOfDay selectedTime = TimeOfDay.now();

          final TimeOfDay? picked = await showTimePicker(
            context: context,
            initialTime: selectedTime,
          );

          if (picked != null && picked != selectedTime) {
            timeSlat.value = picked.format(context);
          }
        }

        Future<void> selectDate(BuildContext context) async {
          DateTime? initial = DateTime.now();
          final DateTime? picked = await showDatePicker(
            context: context,
            initialDate: initial,
            firstDate: DateTime.now(),
            lastDate: DateTime(2101),
          );
          if (picked != null && picked != initial) {
            dateSlat.value = '$picked'.split(' ')[0].toString();
          }
          context
              .read<TesttimeslotCubit>()
              .fetchTimeSlotsData(dateSlat.value, vendorId);
        }

        return Container(
          // height: 243,
          decoration: const BoxDecoration(
            color: Color(0xFFFFFFFF),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 8, horizontal: 15),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              color: const Color(0xffECECEC),
                              borderRadius: BorderRadius.circular(6)),
                          margin: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 8),
                          height: 30,
                          width: 30,
                          child: const Icon(
                            Icons.chevron_left,
                            color: ApplicationColours.darkColor,
                          ),
                        ),
                      ),
                      const Text(
                        'Select Delivery Option',
                        style: TextStyle(
                          color: Color(0xFF7EC245),
                          fontSize: 16,
                          fontFamily: ApplicationFont.manropeFontFamily,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                CustomPaint(
                  painter: DottedLinePainter(),
                  child: const SizedBox(
                    width: double.infinity,
                    height: 1.0,
                  ),
                ),
                GestureDetector(
                  onTap: () => selectDate(context),
                  child: ValueListenableBuilder<String>(
                    valueListenable: dateSlat,
                    builder: (context, selectedDate, _) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 12),
                        child: Container(
                          width: double.infinity,
                          height: 42,
                          decoration: ShapeDecoration(
                            color: ApplicationColours.whiteColor,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(3)),
                            shadows: const [
                              BoxShadow(
                                color: Color(0x3F000000),
                                blurRadius: 4,
                                offset: Offset(0, 0),
                                spreadRadius: 0,
                              )
                            ],
                          ),
                          child: Row(
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(
                                    top: 12, left: 16, bottom: 14),
                                child: Icon(
                                  Icons.calendar_month_outlined,
                                  color: Color(0xff7EC245),
                                  size: 16,
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: Text(
                                  selectedDate,
                                  style: const TextStyle(
                                    color: ApplicationColours.darkColor,
                                    fontSize: 12,
                                    fontFamily:
                                        ApplicationFont.manropeFontFamily,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 18),
                                child: ImageIcon(
                                  AssetImage('assets/home_page/Drop white.png'),
                                  size: 14,
                                  color: Color(0xffAEAEAE),
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                BlocBuilder<TesttimeslotCubit, TesttimeslotState>(
                  builder: (context, timeSlotState) {
                    if (timeSlotState.dataLoading == true) {
                      return const Padding(
                        padding: EdgeInsets.only(bottom: 8.0),
                        child: SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                              color: Colors.black, strokeWidth: 2),
                        ),
                      );
                    }
                    if (timeSlotState.timeSlotModelModel != null) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 15),
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount:
                              timeSlotState.timeSlotModelModel!.data.length,
                          itemBuilder: (context, index) => InkWell(
                            onTap: () {
                              context
                                  .read<TesttimeslotCubit>()
                                  .selectTimeSlot(index);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                  width: timeSlotState.timeSlotModelModel!
                                              .data[index].selectValue ==
                                          true
                                      ? 1.5
                                      : 1,
                                  color: timeSlotState.timeSlotModelModel!
                                              .data[index].selectValue ==
                                          true
                                      ? Colors.green
                                      : Colors.black,
                                ),
                                borderRadius: BorderRadius.circular(5.0),
                              ),
                              child: Center(
                                  child: Text(
                                      timeSlotState
                                          .timeSlotModelModel!.data[index].slot,
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: timeSlotState
                                                      .timeSlotModelModel!
                                                      .data[index]
                                                      .selectValue ==
                                                  true
                                              ? Colors.green
                                              : Colors.black,
                                          fontWeight: timeSlotState
                                                      .timeSlotModelModel!
                                                      .data[index]
                                                      .selectValue ==
                                                  true
                                              ? FontWeight.bold
                                              : FontWeight.normal))),
                            ),
                          ),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  mainAxisExtent: 50.0,
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 6,
                                  mainAxisSpacing: 6),
                        ),
                      );
                    } else {
                      return Container();
                    }
                  },
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: BlocBuilder<TesttimeslotCubit, TesttimeslotState>(
                    builder: (context, timeSlotState) {
                      return MaterialButton(
                        onPressed: () {
                          if (dateSlat.value == "Select the Date") {
                            Fluttertoast.showToast(
                                msg: "Please Select Date",
                                toastLength: Toast.LENGTH_SHORT,
                                gravity: ToastGravity.CENTER,
                                timeInSecForIosWeb: 1,
                                backgroundColor: Colors.red,
                                textColor: Colors.white,
                                fontSize: 16.0);
                            // FlutterToast.show(context, );
                          } else if (timeSlotState.selectedTime == null) {
                            Fluttertoast.showToast(
                                msg: "Please Select Time Slot",
                                toastLength: Toast.LENGTH_SHORT,
                                gravity: ToastGravity.CENTER,
                                timeInSecForIosWeb: 1,
                                backgroundColor: Colors.red,
                                textColor: Colors.white,
                                fontSize: 16.0);
                          } else {
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PaymentMethodScreen(
                                  deliveryType: 'order_later',
                                  orderTypeType:
                                      PaymentMethodStringText.orderTypeType,
                                  timeSlat: timeSlotState.selectedTime!,
                                  dateSlat: dateSlat.value,
                                  totalPrice: totalPrice,
                                ),
                              ),
                            );
                          }
                        },
                        minWidth: double.infinity,
                        height: 45,
                        color: const Color(0xff7EC245),
                        shape: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide.none),
                        child: const Text(
                          'Schedule Slot',
                          style:
                              TextStyle(color: ApplicationColours.whiteColor),
                        ),
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
