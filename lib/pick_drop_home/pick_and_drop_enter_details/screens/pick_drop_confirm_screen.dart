import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:willcartfood/pick_drop_home/pick_and_drop_enter_details/screens/pick_up_waiting_for_driver_screen.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:share_plus/share_plus.dart';

import 'package:url_launcher/url_launcher.dart';

import '../../../../../utility/api_manager/config/env/env.dart';
import '../../../../../widgets/theme_text_field.dart';
import '../../../../../widgets/theme_toaste.dart';
import '../../../main_home/food_module/common_food/Widgets/network_image.dart';
import '../../../ride_module/ride_confirm/cubit/ride_confirm_cubit.dart';
import '../../../ride_module/ride_confirm/screens/ride_chat_screen.dart';
import '../../../ride_module/ride_confirm/widgets/more_widget.dart';
import '../../../ride_module/ride_map/repository/ride_map_repository.dart';
import '../../../ride_module/ride_success/screens/ride_success_screen.dart';
import '../../../utility/constant/application_colours.dart';
import '../../../widgets/common_text_widget.dart';
import '../../../widgets/theme_spinner.dart';
import '../logic/pick_drop_details/cubit/tips/cubit/tips_and_rules_cubit.dart';
import '../logic/pick_drop_details/pick_drop_confirm_ride/cubit/pick_drop_confirm_ride_cubit.dart';
import '../wedgets/change_pick_payment_widget.dart';
import '../wedgets/dotted_line.dart';
import 'change_pick_drop_final_drop_location.dart';

class PickAndDropRideConfirmScreen extends StatefulWidget {
  final String? rideId;
  final bool? isHome;
  const PickAndDropRideConfirmScreen({
    super.key,
    required this.rideId,
    required this.isHome,
  });

  static const routeName = 'pickanddroprideConfirmScreen';

  @override
  State<PickAndDropRideConfirmScreen> createState() =>
      _PickAndDropRideConfirmScreenState();
}

class _PickAndDropRideConfirmScreenState
    extends State<PickAndDropRideConfirmScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animController;
  final dragController = DraggableScrollableController();
  final double maxScrollHeight = 0.60;
  final double minScrollHeight = 0.45;
  Timer? _timer;
  GoogleMapController? _controller;
  TextEditingController tipAmountController = TextEditingController();
  final ValueNotifier<double> zoom = ValueNotifier<double>(19);
  final ValueNotifier<bool> _addedNotifier = ValueNotifier<bool>(false);
  late Stream<List<Marker>> _markersStream;
  Set<Polyline> _currentPolylines = {};
  bool _isNavigating = false;
  String reachedText = '';
  bool _shouldShowReachedBanner = false;
  bool startLoader = false;
  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    // Fetch initial ride status
    context
        .read<PickDropConfirmRideCubit>()
        .fetchPickDropRideStatus(widget.rideId.toString(), payChange: '');

    // Initialize markers stream
    final rideConfirmState = context.read<PickDropConfirmRideCubit>().state;
    _markersStream = rideConfirmState.confirmMarkersStream.asBroadcastStream();

    // Start real-time polyline updates
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<PickDropConfirmRideCubit>()
          .startRealTimePolylineUpdates(widget.rideId.toString());
    });

    tripStatusTimer();
  }

  void tripStatusTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      context
          .read<PickDropConfirmRideCubit>()
          .changeTripStatus(widget.rideId.toString());
    });
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    phoneNumber = phoneNumber.replaceAll(" ", "");
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  Future<void> shareRide(String url, sharedRideImage) async {
    await Share.share(
      'Hi, Join me on this ride with WillCart! 🚗\n\n'
      'Sharing a ride is cost-effective, convenient, and environmentally friendly.\n\n'
      'Check out the details here:\n\n$url',
    );
  }

  // shareRide(url, sharedRideImage) async {
  //   var documentDirectory = await getApplicationDocumentsDirectory();
  //   print(documentDirectory.path);
  //   var response = await http.get(Uri.parse(sharedRideImage == ''
  //       ? 'https://demo74.colormoon.in/vinseva/uploads/05a3e9ff6309192401b7e2fb45be573b.png'
  //       : sharedRideImage)); // <--2
  //   documentDirectory = await getApplicationDocumentsDirectory();
  //   var firstPath = "${documentDirectory.path}/assets/images";

  //   var filePathAndName =
  //       '${documentDirectory.path}/assets/images/Gift box.png';
  //   //to the device to show that it's coming from the internet
  //   await Directory(firstPath).create(recursive: true); // <-- 1
  //   File file2 = File(filePathAndName); // <-- 2
  //   file2.writeAsBytesSync(response.bodyBytes);

  //   print(filePathAndName);
  //   // await Share.shareFiles([filePathAndName], text: description);
  //   await Share.shareXFiles([XFile(filePathAndName)],
  //       text:
  //           'Hi, Join me on this ride with WillCart! Sharing a ride is cost-effective, convenient, and environmentally friendly. Check out the details here: \n\n$url');

  //   // setState(() {
  //   //   isLoading = false;
  //   // });
  // }

  @override
  void dispose() {
    _timer?.cancel();
    context.read<PickDropConfirmRideCubit>().stopPolylineUpdates();
    _animController.dispose();
    dragController.dispose();
    tipAmountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<PickDropConfirmRideCubit, PickDropConfirmRideState>(
          listener: (context, pickDropConfirmRideState) {
            if (pickDropConfirmRideState.tripStatus == 'Ride Started') {
              if (startLoader == false) {
                context
                    .read<PickDropConfirmRideCubit>()
                    .fetchPickDropRideStatus(widget.rideId ?? '',
                        payChange: 'fromTip');
                setState(() {
                  startLoader = true;
                });
              }
            }

            if (!_isNavigating &&
                pickDropConfirmRideState.tripStatus == 'Ride Cancelled') {
              print("Abkjkjk");
              setState(() {
                _isNavigating = true;
              }); // Set flag to true before navigation
              _timer?.cancel();
              Navigator.popUntil(context, (route) => route.isFirst);
              // if (startLoader == false) {
              //   clearWaitingTimer();
              // }
              if (mounted) {
                setState(() {
                  _isNavigating = false;
                });
              }
            }
            const reachedStatus = 'Rider Reached to your location';
            final newReachedText =
                (pickDropConfirmRideState.reachedText ?? '').trim();
            if (pickDropConfirmRideState.tripStatus == reachedStatus) {
              if (newReachedText.isNotEmpty) {
                reachedText = newReachedText;
              }
              _shouldShowReachedBanner = reachedText.isNotEmpty;
            } else {
              reachedText = '';
              _shouldShowReachedBanner = false;
            }
            print({reachedText});
            // Update polylines when state changes
            _currentPolylines = {
              if (pickDropConfirmRideState
                  .confirmPolylineCoordinates.isNotEmpty)
                Polyline(
                  polylineId: const PolylineId('liveRoute'),
                  points: pickDropConfirmRideState.confirmPolylineCoordinates,
                  color: Colors.blue,
                  width: 4,
                  startCap: Cap.roundCap,
                  endCap: Cap.roundCap,
                ),
            };

            // Navigate to success screen when ride is completed
            if (!_isNavigating &&
                pickDropConfirmRideState.tripStatus == 'Ride Completed') {
              _isNavigating = true;
              _timer?.cancel();
              context.read<PickDropConfirmRideCubit>().stopPolylineUpdates();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RideSuccessScreen(
                    deliveryBoy: pickDropConfirmRideState
                        .pickUPRideConfirmDataModel!.deliveryPersonName,
                    bookingId: pickDropConfirmRideState
                        .pickUPRideConfirmDataModel!.bookingId,
                    rideId: widget.rideId!,
                    isPickUp: true,
                    type: 'pickdrop',
                  ),
                ),
              ).then((_) {
                if (mounted) {
                  setState(() {
                    _isNavigating = false;
                  });
                }
              });
            }
          },
          builder: (context, pickDropConfirmRideState) {
            if (pickDropConfirmRideState.addressSuccessLoad == false) {
              return const Center(child: ThemeSpinner());
            } else if (pickDropConfirmRideState.errorMessage != '') {
              return Center(
                child: Text(pickDropConfirmRideState.errorMessage),
              );
            } else {
              return _buildMainContent(pickDropConfirmRideState);
            }
          },
        ),
      ),
    );
  }

  Widget _buildMainContent(PickDropConfirmRideState state) {
    return Stack(
      children: [
        // Google Maps Section
        _buildMapSection(state),

        // Share Button (when ride started)
        if (state.tripStatus == 'Ride Started') _buildShareButton(state),

        // SOS Button (when ride started)
        if (state.tripStatus == 'Ride Started') _buildSOSButton(state),

        // Bottom Sheet
        _buildBottomSheet(state),
      ],
    );
  }

  Widget _buildMapSection(PickDropConfirmRideState state) {
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.60,
      child: StreamBuilder<List<Marker>>(
        stream: _markersStream,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final List<Marker> markers = snapshot.data!;

            // Update camera to follow driver
            if (state.deliveryBoyLat != 0.0) {
              _controller?.animateCamera(
                CameraUpdate.newLatLng(
                  LatLng(state.deliveryBoyLat!, state.deliveryBoyLon!),
                ),
              );
            }

            return Stack(
              children: [
                GoogleMap(
                  mapType: MapType.normal,
                  zoomControlsEnabled: false,
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).padding.bottom + 50.0,
                  ),
                  initialCameraPosition: CameraPosition(
                    target: state.deliveryBoyLat != 0.0
                        ? LatLng(state.deliveryBoyLat!, state.deliveryBoyLon!)
                        : LatLng(
                            double.parse(state
                                .pickUPRideConfirmDataModel!.sourceLatitude),
                            double.parse(state
                                .pickUPRideConfirmDataModel!.sourceLongitude),
                          ),
                    zoom: 15.0,
                  ),
                  markers: markers.toSet(),
                  polylines: _currentPolylines,
                  onMapCreated: (GoogleMapController controller) {
                    if (_controller == null) {
                      _controller = controller;
                      _addedNotifier.value = true;
                    }
                  },
                  onCameraMove: (CameraPosition position) {
                    zoom.value = position.zoom;
                  },
                ),

                // Back Button
                if (widget.isHome == true)
                  Positioned(
                    top: 40,
                    left: 20,
                    child: GestureDetector(
                      onTap: () =>
                          Navigator.popUntil(context, (route) => route.isFirst),
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                          color: Color.fromARGB(255, 227, 224, 224),
                        ),
                        child: const Icon(Icons.keyboard_arrow_left),
                      ),
                    ),
                  ),

                // Status Banner
                if (state.tripStatus != 'Ride Started')
                  Positioned(
                    top: 80,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 255, 212, 132),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 5.0, horizontal: 10.0),
                          child: CommonProximaNovaTextWidget(
                            text: state.tripStatus == 'Ride Accepted'
                                ? 'Driver on the Way!'
                                : 'Driver has arrived Pickup Location',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            return const Center(child: ThemeSpinner(size: 50));
          }
        },
      ),
    );
  }

  Widget _buildShareButton(PickDropConfirmRideState state) {
    return Align(
      alignment: Alignment.bottomRight,
      child: InkWell(
        onTap: () => shareRide(state.pickUPRideConfirmDataModel!.trackingLink,
            state.pickUPRideConfirmDataModel!.sharedRideImage),
        child: Padding(
          padding: const EdgeInsets.only(top: 10, right: 20),
          child: Container(
            margin: EdgeInsets.only(
              bottom: MediaQuery.sizeOf(context).height * 0.57,
            ),
            height: 46,
            width: 46,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.share),
          ),
        ),
      ),
    );
  }

  Widget _buildSOSButton(PickDropConfirmRideState state) {
    return Align(
      alignment: Alignment.bottomRight,
      child: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: InkWell(
          onTap: () =>
              _makePhoneCall(state.pickUPRideConfirmDataModel!.sosNumber),
          child: Container(
            margin: EdgeInsets.only(
              right: 10,
              bottom: MediaQuery.sizeOf(context).height * 0.48,
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                'assets/taxi_user/sos.png',
                height: 46,
                width: 46,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomSheet(PickDropConfirmRideState state) {
    return DraggableScrollableSheet(
      controller: dragController,
      initialChildSize: minScrollHeight,
      minChildSize: minScrollHeight,
      maxChildSize: maxScrollHeight,
      snap: true,
      snapAnimationDuration: const Duration(milliseconds: 150),
      builder: (BuildContext context, ScrollController scrollController) {
        dragController.addListener(() {
          final newSize = dragController.size;
          final scrollPosition = ((newSize - minScrollHeight) /
                  (maxScrollHeight - minScrollHeight))
              .clamp(0.0, 1.0);
          _animController.animateTo(scrollPosition, duration: Duration.zero);
        });

        return SizedBox(
          width: MediaQuery.sizeOf(context).width,
          child: Stack(
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(0, 30, 0, 0),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  color: Colors.white,
                ),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Padding(
                    padding: const EdgeInsets.only(
                        left: 8.0, right: 8.0, bottom: 8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeaderSection(state),
                        const Divider(),
                        _buildDriverInfoSection(state),
                        const Divider(),
                        _shouldShowReachedBanner
                            ? _waitingCharges(reachedText)
                            : SizedBox.shrink(),
                        _buildMappingSection(state),
                        _buildDestinationList(state),
                        const Divider(),
                        _buildPaymentSection(state),
                        const Divider(),
                        _buildRulesSection(state),
                        _buildTipSection(state),
                        _buildFareBreakdown(state),
                      ],
                    ),
                  ),
                ),
              ),
              _buildDragHandle(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeaderSection(PickDropConfirmRideState state) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // PIN
          Container(
            height: 25,
            width: 90,
            decoration: ShapeDecoration(
              color: ApplicationColours.blackColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(3)),
            ),
            child: Center(
              child: CommonProximaNovaTextWidget(
                text: 'PIN:${state.pickUPRideConfirmDataModel!.pin}',
                color: Colors.white,
                fontSize: 12,
              ),
            ),
          ),

          // Status
          Row(
            children: [
              Image.asset(
                "assets/pick_and_drop/sucess_tickpng.png",
                width: 16,
                height: 16,
              ),
              5.pw,
              CommonProximaNovaTextWidget(
                text: _getStatusText(state.tripStatus!),
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: const Color(0xff038600),
              ),
            ],
          ),

          // More Info Button
          state.tripStatus == 'Ride Accepted'
              ? MoreInfoWidget(
                  type: 'pick_drop',
                  rideId: state.pickUPRideConfirmDataModel!.id.toString(),
                )
              : const Icon(Icons.more, color: Colors.transparent),
        ],
      ),
    );
  }

  String _getStatusText(String tripStatus) {
    switch (tripStatus) {
      case 'Ride Accepted':
        return "Trip Confirmed!";
      case 'Rider Reached to your location':
        return 'Partner at Location';
      case 'Ride Started':
        return 'Trip Started';
      default:
        return tripStatus;
    }
  }

  Widget _buildDriverInfoSection(PickDropConfirmRideState state) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          flex: 8,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonProximaNovaTextWidget(
                text:
                    'Booking ID:${state.pickUPRideConfirmDataModel!.bookingId}',
                fontWeight: FontWeight.w500,
                fontSize: 12,
                color: Colors.black,
              ),
              CommonProximaNovaTextWidget(
                text: state.pickUPRideConfirmDataModel!.vehicleDetails,
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Colors.black,
              ),
              Row(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      5.ph,
                      CommonProximaNovaTextWidget(
                        text: state
                            .pickUPRideConfirmDataModel!.deliveryPersonName,
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        color: Colors.black,
                      ),
                      5.ph,
                      CommonProximaNovaTextWidget(
                        text: "ID NO : ${state.pickUPRideConfirmDataModel!.id}",
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: () => _makePhoneCall(
                        state.pickUPRideConfirmDataModel!.contactNumber),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 50.0),
                      child: Image.asset(
                        'assets/taxi_user/call.png',
                        width: 30,
                        height: 30,
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
        Expanded(
          flex: 3,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              NetworkImageWidget(
                image: state.pickUPRideConfirmDataModel!.vehicleImage,
                width: 36,
                height: 22,
              ),
              10.pw,
              SizedBox(
                width: 30,
                height: 30,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: state.pickUPRideConfirmDataModel!.profilePhoto.isEmpty
                      ? const SizedBox(height: 0, width: 0)
                      : NetworkImageWidget(
                          image: state.pickUPRideConfirmDataModel!.profilePhoto,
                          fit: BoxFit.cover,
                          width: 30,
                          height: 30,
                        ),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildMappingSection(PickDropConfirmRideState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CommonProximaNovaTextWidget(
          text: "Mapping",
          fontWeight: FontWeight.w600,
          fontSize: 12,
          color: Color(0xff585858),
        ),
        10.ph,
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  'assets/pick_and_drop/svg_data/pickL.svg',
                  height: 20,
                  width: 22,
                ),
                SizedBox(
                  height: 20,
                  width: 1,
                  child: CustomPaint(
                    size: const Size(1, double.infinity),
                    painter: DashedLineVerticalPainter(),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonProximaNovaTextWidget(
                    text:
                        '${state.pickUPRideConfirmDataModel!.contactName} - ${state.pickUPRideConfirmDataModel!.contactNumber}',
                    fontSize: 12,
                    color: ApplicationColours.blackColor,
                    fontWeight: FontWeight.w700,
                  ),
                  CommonProximaNovaTextWidget(
                    text: state.pickUPRideConfirmDataModel!.fromLocation,
                    fontSize: 12,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDestinationList(PickDropConfirmRideState state) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(0),
      shrinkWrap: true,
      itemCount:
          state.pickUPRideConfirmDataModel!.pickUpDestinationLocation.length,
      itemBuilder: (BuildContext context, int index) {
        final destination =
            state.pickUPRideConfirmDataModel!.pickUpDestinationLocation[index];
        final isLast = index ==
            state.pickUPRideConfirmDataModel!.pickUpDestinationLocation.length -
                1;

        return Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      'assets/pick_and_drop/svg_data/dropL.svg',
                      height: 20,
                      width: 20,
                    ),
                    if (!isLast)
                      SizedBox(
                        height: 20,
                        width: 1,
                        child: CustomPaint(
                          size: const Size(1, double.infinity),
                          painter: DashedLineVerticalPainter(),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CommonProximaNovaTextWidget(
                            text:
                                '${destination.personname} - ${destination.personNumber}',
                            fontSize: 12,
                            color: ApplicationColours.blackColor,
                            fontWeight: FontWeight.w700,
                          ),
                          if (state.pickUPRideConfirmDataModel!
                                  .pickUpDestinationLocation.length >
                              1)
                            if (destination.status == '1')
                              const CommonProximaNovaTextWidget(
                                text: 'Reached',
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                        ],
                      ),
                      CommonProximaNovaTextWidget(
                        text: destination.address,
                        fontSize: 12,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _waitingCharges(String message) {
    return Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5), color: Colors.red),
        alignment: Alignment.center,
        margin: EdgeInsetsDirectional.symmetric(horizontal: 10, vertical: 5),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            message,
            style: const TextStyle(
                fontSize: 12, fontWeight: FontWeight.w400, color: Colors.white),
          ),
        ));
  }

  Widget _buildPaymentSection(PickDropConfirmRideState state) {
    return ListTile(
      minVerticalPadding: 0.0,
      minLeadingWidth: 5,
      dense: true,
      contentPadding: EdgeInsets.zero,
      visualDensity: const VisualDensity(vertical: -4.0, horizontal: 0.0),
      leading: Image.asset(
        "assets/taxi_user/cash.png",
        width: 18,
        height: 18,
      ),
      title: CommonProximaNovaTextWidget(
        text: '₹ ${state.pickUPRideConfirmDataModel!.grandTotal}',
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      subtitle: CommonProximaNovaTextWidget(
        text: state.pickUPRideConfirmDataModel!.paymentMode,
        fontSize: 10,
        fontWeight: FontWeight.w400,
        color: const Color(0xff585858),
      ),
    );
  }

  Widget _buildRulesSection(PickDropConfirmRideState state) {
    if (state.tripStatus == 'Ride Accepted') return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CommonProximaNovaTextWidget(
          text: "Did he followed Rules",
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        BlocBuilder<TipsAndRulesCubit, TipsAndRulesState>(
          builder: (context, tipsAndRulesState) {
            return tipsAndRulesState.followListData != null
                ? SizedBox(
                    height: 45,
                    child: Row(
                      children: [
                        Expanded(
                          child: ListView.builder(
                            physics: const BouncingScrollPhysics(),
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.all(0),
                            itemCount:
                                tipsAndRulesState.followListData!.data.length,
                            itemBuilder: (context, index) {
                              final rule =
                                  tipsAndRulesState.followListData!.data[index];
                              return Row(
                                children: [
                                  Checkbox(
                                    value: tipsAndRulesState.selectedRules
                                        .contains(rule.title),
                                    onChanged: (bool? isChecked) {
                                      context
                                          .read<TipsAndRulesCubit>()
                                          .setRules(
                                            isChecked,
                                            rule.title,
                                            widget.rideId,
                                            state.pickUPRideConfirmDataModel!
                                                .tipAmount
                                                .toString(),
                                          );
                                    },
                                  ),
                                  CommonProximaNovaTextWidget(
                                    text: rule.title,
                                    color: ApplicationColours.blackColor,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  )
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink();
          },
        ),
      ],
    );
  }

  Widget _buildTipSection(PickDropConfirmRideState state) {
    return BlocBuilder<TipsAndRulesCubit, TipsAndRulesState>(
      builder: (context, tipsAndRulesState) {
        return tipsAndRulesState.tipListData != null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (state.tripStatus != 'Ride Accepted') const Divider(),
                  const CommonProximaNovaTextWidget(
                    text: "Tip",
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                  5.ph,
                  const CommonProximaNovaTextWidget(
                    text:
                        "Add Tip to our Riders to get more Attention. The Tip amount will be directly credited to the Riders",
                    fontWeight: FontWeight.w400,
                    fontSize: 10,
                  ),
                  SizedBox(
                    height: 45,
                    width: MediaQuery.sizeOf(context).width,
                    child: Row(
                      children: [
                        Expanded(
                          flex: 10,
                          child: state.pickUPRideConfirmDataModel!.tipAmount !=
                                  '0'
                              ? CommonProximaNovaTextWidget(
                                  text:
                                      'Thank you for the tip : ₹${state.pickUPRideConfirmDataModel!.tipAmount}',
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                )
                              : ListView.builder(
                                  physics: const BouncingScrollPhysics(),
                                  shrinkWrap: true,
                                  scrollDirection: Axis.horizontal,
                                  padding: const EdgeInsets.all(10),
                                  itemCount: tipsAndRulesState
                                      .tipListData!.data.length,
                                  itemBuilder: (context, index) {
                                    final tipData = tipsAndRulesState
                                        .tipListData!.data[index];
                                    return Padding(
                                      padding:
                                          const EdgeInsets.only(right: 15.0),
                                      child: InkWell(
                                        onTap: () {
                                          context
                                              .read<TipsAndRulesCubit>()
                                              .selectTip(index);
                                          if (mounted) {
                                            setState(() {
                                              tipAmountController.text =
                                                  tipData.tipAmount.toString();
                                            });
                                          }
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          decoration: ShapeDecoration(
                                            color: tipData.isSelected
                                                ? ApplicationColours.mainColor
                                                : const Color(0xFFD9D9D9),
                                            shape: RoundedRectangleBorder(
                                              side: BorderSide(
                                                width: 0.50,
                                                color: tipData.isSelected
                                                    ? ApplicationColours
                                                        .mainColor
                                                    : const Color(0xFFD9D9D9),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(7),
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 18),
                                            child: Text(
                                              tipData.tipAmount != 'other'
                                                  ? '₹ ${tipData.tipAmount}'
                                                  : tipData.tipAmount,
                                              style: TextStyle(
                                                color: tipData.isSelected
                                                    ? Colors.white
                                                    : Colors.black,
                                                fontSize: 12,
                                                fontFamily: 'Montserrat',
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                        ),
                        Expanded(
                          flex:
                              state.pickUPRideConfirmDataModel!.tipAmount != '0'
                                  ? 3
                                  : 2,
                          child: tipsAndRulesState.tipAppliedSuccess == false
                              ? InkWell(
                                  onTap: state.pickUPRideConfirmDataModel!
                                              .tipAmount !=
                                          '0'
                                      ? () {
                                          setState(() {
                                            tipAmountController.text = '0';
                                          });
                                          context
                                              .read<TipsAndRulesCubit>()
                                              .updateTipRules(
                                                  widget.rideId, '0')
                                              .then((value) {
                                            context
                                                .read<
                                                    PickDropConfirmRideCubit>()
                                                .changePaymentMethod(
                                                  rideId: widget.rideId!,
                                                  paymentMode: "COD",
                                                  appFrom: "fromTip",
                                                );
                                          });
                                        }
                                      : () {
                                          if (tipAmountController.text == '0' ||
                                              tipAmountController.text == '') {
                                            // ThemeToast.errorToast("Please select tip");
                                          } else {
                                            context
                                                .read<TipsAndRulesCubit>()
                                                .updateTipRules(
                                                  widget.rideId,
                                                  tipAmountController
                                                          .text.isEmpty
                                                      ? '0'
                                                      : tipAmountController
                                                          .text,
                                                )
                                                .then((value) {
                                              context
                                                  .read<
                                                      PickDropConfirmRideCubit>()
                                                  .changePaymentMethod(
                                                    rideId: widget.rideId!,
                                                    paymentMode: "COD",
                                                    appFrom: "fromTip",
                                                  );
                                            });
                                          }
                                        },
                                  child: CommonProximaNovaTextWidget(
                                    text: state.pickUPRideConfirmDataModel!
                                                .tipAmount !=
                                            '0'
                                        ? 'Remove Tip'
                                        : '  Add Tip',
                                    color: ApplicationColours
                                        .editChangeButtonColor,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                )
                              : InkWell(
                                  onTap: () {},
                                  child: const CommonProximaNovaTextWidget(
                                    text: 'Please Wait..',
                                    color: ApplicationColours
                                        .editChangeButtonColor,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                        )
                      ],
                    ),
                  ),
                  if (tipsAndRulesState.isOtherSelected == true)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10.0),
                      child: ThemeTextFormField(
                        controller: tipAmountController,
                        hint: "Enter Tip Amount",
                        readOnly: tipAmountController.text ==
                            state.pickUPRideConfirmDataModel!.tipAmount,
                        hintStyle: const TextStyle(fontSize: 12),
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                          FilteringTextInputFormatter.deny(RegExp('^0+.')),
                          LengthLimitingTextInputFormatter(8),
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        keyboardType: TextInputType.number,
                      ),
                    )
                ],
              )
            : const SizedBox.shrink();
      },
    );
  }

  Widget _buildFareBreakdown(PickDropConfirmRideState state) {
    return Padding(
      padding: const EdgeInsets.only(left: 5.0, right: 5.0),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          boxShadow: const [
            BoxShadow(
              color: Color(0x26000000),
              blurRadius: 4,
              offset: Offset(0, 0),
              spreadRadius: 0,
            ),
          ],
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Column(
          children: [
            _buildFareRow("Ride Amount",
                '₹ ${state.pickUPRideConfirmDataModel!.rideAmount}'),
            _buildFareRow(
                "Other Tax", '₹ ${state.pickUPRideConfirmDataModel!.otherTax}'),
            if (state.pickUPRideConfirmDataModel!.couponCodeDiscount != '0')
              _buildFareRow(
                state.pickUPRideConfirmDataModel!.couponCode,
                '- ₹ ${state.pickUPRideConfirmDataModel!.couponCodeDiscount}',
              ),
            if (state.pickUPRideConfirmDataModel!.tipAmount != '0')
              _buildFareRow("Tip Amount",
                  '+ ₹ ${state.pickUPRideConfirmDataModel!.tipAmount}'),
            if (state.pickUPRideConfirmDataModel!.isWalletChecked == 'yes')
              _buildFareRow(
                "Wallet Amount",
                '- ₹ ${state.pickUPRideConfirmDataModel!.isWalletChecked == 'yes' ? state.pickUPRideConfirmDataModel!.walletPartPayment : state.pickUPRideConfirmDataModel!.grandTotal}',
              ),
            if (state.pickUPRideConfirmDataModel!.waitingCharges != '')
              _buildFareRow(
                "Waiting Charges",
                '₹ ${state.pickUPRideConfirmDataModel!.waitingCharges}',
              ),
            _buildFareRow(
              "Grand Total",
              "₹ ${state.pickUPRideConfirmDataModel!.grandTotal}",
              isBold: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFareRow(String title, String amount, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.only(top: 5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CommonProximaNovaTextWidget(
            text: title,
            fontSize: 12,
            color: title == 'Waiting Charges'
                ? Colors.red
                : ApplicationColours.blackColor,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w400,
          ),
          CommonProximaNovaTextWidget(
            text: amount,
            fontSize: 12,
            color: title == 'Waiting Charges'
                ? Colors.red
                : ApplicationColours.blackColor,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
          ),
        ],
      ),
    );
  }

  Widget _buildDragHandle() {
    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Container(
          height: 6,
          width: 65,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: const Color(0xffD9D9D9),
          ),
        ),
      ),
    );
  }
}

// class PickAndDropRideConfirmScreen extends StatefulWidget {
//   final String? rideId;
//   final bool? isHome;

//   const PickAndDropRideConfirmScreen({
//     super.key,
//     required this.rideId,
//     required this.isHome,
//   });

//   static const routeName = 'pickanddroprideConfirmScreen';

//   @override
//   State<PickAndDropRideConfirmScreen> createState() =>
//       _PickAndDropRideConfirmScreenState();
// }

// class _PickAndDropRideConfirmScreenState
//     extends State<PickAndDropRideConfirmScreen>
//     with SingleTickerProviderStateMixin {
//   late final AnimationController _animController;
//   final dragController = DraggableScrollableController();
//   final double maxScrollHeight = 0.60;
//   final double minScrollHeight = 0.45;
//   int? selectedTip;
//   Timer? waitingTimer;
//   int elapsedSeconds = 0;

//   // bool partnerLocation = false;
//   // bool tripStarted = false;
//   Timer? _timer;
//   GoogleMapController? _controller;
//   List selectedOptions = []; // List to store selected options

//   TextEditingController tipAmountController = TextEditingController();

//   //final Completer<GoogleMapController> _controller = Completer();
//   final ValueNotifier<double> zoom = ValueNotifier<double>(19);
//   final ValueNotifier<bool> _addedNotifier = ValueNotifier<bool>(false);
//   late Stream<List<Marker>> _markersStream;
//   DateTime? startTime;
//   bool waitLoader = false;
//   bool startLoader = false;

//   @override
//   void initState() {
//     super.initState();
//     // Initialize the animation controller
//     _animController = AnimationController(
//       duration: const Duration(milliseconds: 300),
//       vsync: this,
//     );
//     context
//         .read<PickDropConfirmRideCubit>()
//         .fetchPickDropRideStatus(widget.rideId.toString(), payChange: '');
//     // Initialize stream
//     final rideConfirmState = context.read<PickDropConfirmRideCubit>().state;
//     _markersStream = rideConfirmState.confirmMarkersStream.asBroadcastStream();
//     tripStatusTimer();
//   }

//   String _formatTime(int elapsedSeconds) {
//     final minutes = (elapsedSeconds ~/ 60).toString().padLeft(2, '0');
//     final seconds = (elapsedSeconds % 60).toString().padLeft(2, '0');
//     return "$minutes:$seconds";
//   }

//   void _loadTimerState(reachedTime) async {
//     print("Loading saved timer state...");

//     // Convert UNIX timestamp to DateTime
//     DateTime reachedDateTime =
//         DateTime.fromMillisecondsSinceEpoch(int.parse(reachedTime) * 1000);

//     // Calculate the elapsed time in seconds
//     elapsedSeconds = DateTime.now().difference(reachedDateTime).inSeconds;
//     print(
//         "Reached time loaded: $reachedDateTime, Elapsed: $elapsedSeconds seconds");

//     // Start the timer and increment the elapsed time each second
//     waitingTimer = Timer.periodic(Duration(seconds: 1), (timer) {
//       setState(() {
//         elapsedSeconds++;
//       });
//     });
//     setState(() {
//       waitLoader = true;
//     }); // Resume timer with the correct elapsed time
//   }

// // Clear saved timer state (optional, e.g., when the ride is completed)
//   void clearWaitingTimer() {
//     // Cancel the waiting timer if it's active
//     if (waitingTimer != null) {
//       waitingTimer!.cancel();
//       waitingTimer = null;
//       print("Waiting timer cleared.");
//     }

//     // Reset the timer-related variables
//     setState(() {
//       elapsedSeconds = 0;
//       waitLoader = false;
//       startTime = null;
//       startLoader = true;
//     });
//   }

//   bool _isNavigating = false;

//   Future<void> _makePhoneCall(String phoneNumber) async {
//     print("phoneNumber $phoneNumber");
//     phoneNumber = phoneNumber.replaceAll(" ", "");

//     final Uri launchUri = Uri(
//       scheme: 'tel',
//       path: phoneNumber,
//     );

//     await launchUrl(launchUri);
//   }

//   void tripStatusTimer() {
//     // Start a periodic timer to call fetchConfirmTripDetails every 2 seconds
//     _timer?.cancel(); // Cancel previous timer if exists
//     _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
//       context
//           .read<PickDropConfirmRideCubit>()
//           .changeTripStatus(widget.rideId.toString());

//       // context
//       //     .read<PickDropConfirmRideCubit>()
//       //     .getDeliveryBoyLatLons(widget.rideId.toString());
//     });

//     // context.read<PickDropConfirmRideCubit>().stream.listen((detailsData) async {
//     //   // Check if state is of type RideConfirmState
//     //   // print(
//     //   //     "New State Received: $detailsData"); // Check if any state is received

//     //   GoogleMapController googleMapController = await _controller.future;
//     //   if (mounted) {
//     //     // googleMapController.animateCamera(
//     //     CameraUpdate.newCameraPosition(
//     //       CameraPosition(
//     //         zoom: 15,
//     //         target: LatLng(
//     //           detailsData.deliveryBoyLat!,
//     //           detailsData.deliveryBoyLon!,
//     //         ),
//     //       ),
//     //       // ),
//     //     );
//     //   }
//     //   setState(() {});
//     // });
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     _animController.dispose();
//     dragController.dispose();
//     tipAmountController.dispose();
//     super.dispose();
//   }

//   Future<void> shareRide(url) async {
//     try {
//       // Get the application documents directory
//       var documentDirectory = await getApplicationDocumentsDirectory();
//       print(documentDirectory.path);
//       // Download the image from the given URL
//       var response = await http
//           .get(Uri.parse('$hostName/admin_assets/images/login-image.png'));
//       if (response.statusCode == 200) {
//         // Create the local directory to save the image
//         var firstPath = "${documentDirectory.path}/assets/images";
//         await Directory(firstPath).create(recursive: true);

//         // Define the file path and name
//         var filePathAndName = '$firstPath/Gift_box.png';
//         File file2 = File(filePathAndName);
//         file2.writeAsBytesSync(response.bodyBytes);

//         print("File Path: $filePathAndName");

//         // Share the image along with the description and URL
//         await Share.shareXFiles(
//           [XFile(filePathAndName)],
//           text:
//               'Hi, Join me on this ride with Riders! Sharing a ride is cost-effective, convenient, and environmentally friendly. Check out the details here: \n\n$url',
//         );
//       } else {
//         print("Failed to download image: ${response.statusCode}");
//       }
//     } catch (e) {
//       print("Error: $e");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//         canPop: true,
//         child: Scaffold(
//           backgroundColor: Colors.white,
//           body:
//               BlocConsumer<PickDropConfirmRideCubit, PickDropConfirmRideState>(
//                   listener: (context, pickDropConfirmRideState) {
//             if (pickDropConfirmRideState.tripStatus ==
//                 'Rider Reached to your location') {
//               if (waitLoader == false) {
//                 if (pickDropConfirmRideState
//                         .pickUPRideConfirmDataModel!.reachedTime !=
//                     '') {
//                   _loadTimerState(pickDropConfirmRideState
//                       .pickUPRideConfirmDataModel!.reachedTime);
//                 } else {
//                   int currentTime =
//                       DateTime.now().millisecondsSinceEpoch ~/ 1000;
//                   _loadTimerState(currentTime.toString());
//                 }
//               }
//             }
//             if (pickDropConfirmRideState.tripStatus == 'Ride Started') {
//               if (startLoader == false) {
//                 context
//                     .read<RideConfirmCubit>()
//                     .fetchRideStatus(widget.rideId, payChange: 'fromTip');
//                 clearWaitingTimer();
//               }
//             }
//             if (!_isNavigating &&
//                 pickDropConfirmRideState.tripStatus == 'Ride Cancelled') {
//               print("Abkjkjk");
//               setState(() {
//                 _isNavigating = true;
//               }); // Set flag to true before navigation
//               _timer?.cancel();
//               Navigator.popUntil(context, (route) => route.isFirst);
//               if (startLoader == false) {
//                 clearWaitingTimer();
//               }
//               if (mounted) {
//                 setState(() {
//                   _isNavigating = false;
//                 });
//               }
//             }
//             if (!_isNavigating &&
//                 (pickDropConfirmRideState.tripStatus == 'Ride Created')) {
//               print("adadada");
//               print(widget.rideId);
//               setState(() {
//                 _isNavigating = true;
//               }); // Set flag to true before navigation
//               _timer?.cancel();
//               clearWaitingTimer();
//               context
//                   .read<RideMapRepository>()
//                   .searchAgain(widget.rideId, "pickanddrop");
//               Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                       builder: (context) => PickUpWaitingForDriverScreen(
//                             isPickAndDrop: true,
//                             rideId: int.parse(pickDropConfirmRideState
//                                 .pickUPRideConfirmDataModel!.id),
//                           ))).then((_) {
//                 // Reset flag when navigation is complete
//                 setState(() {
//                   _isNavigating = false;
//                 });
//               });
//             }
//             if (!_isNavigating &&
//                 pickDropConfirmRideState.tripStatus == 'Ride Completed') {
//               if (mounted) {
//                 setState(() {
//                   _isNavigating = true;
//                 });
//               } // Set flag to true before navigation
//               _timer?.cancel();
//               clearWaitingTimer();

//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => RideSuccessScreen(
//                       deliveryBoy: pickDropConfirmRideState
//                           .pickUPRideConfirmDataModel!.deliveryPersonName,
//                       bookingId: pickDropConfirmRideState
//                           .pickUPRideConfirmDataModel!.bookingId,
//                       rideId: widget.rideId!,
//                       isPickUp: true,
//                       type: 'pickdrop'),
//                 ),
//               ).then((_) {
//                 if (mounted) {
//                   setState(() {
//                     _isNavigating = false;
//                   });
//                 }
//               });
//             }
//           }, builder: (context, pickDropConfirmRideState) {
//             if (pickDropConfirmRideState.addressSuccessLoad == false) {
//               return const Center(
//                 child: ThemeSpinner(),
//               );
//             } else if (pickDropConfirmRideState.errorMessage != '') {
//               return Center(
//                 child: Text(pickDropConfirmRideState.errorMessage),
//               );
//             } else {
//               return Stack(
//                 children: [
//                   SizedBox(
//                     height: MediaQuery.sizeOf(context).height * 0.60,
//                     child: StreamBuilder<List<Marker>>(
//                       stream: _markersStream,
//                       builder: (context, snapshot) {
//                         if (snapshot.hasData) {
//                           final List<Marker> markers = snapshot.data!;
//                           pickDropConfirmRideState.deliveryBoyLat != 0.0
//                               ? _controller?.animateCamera(
//                                   CameraUpdate.newLatLng(LatLng(
//                                       double.parse(pickDropConfirmRideState
//                                           .deliveryBoyLat
//                                           .toString()),
//                                       double.parse(pickDropConfirmRideState
//                                           .deliveryBoyLon
//                                           .toString()))))
//                               : _controller?.animateCamera(CameraUpdate.newLatLng(LatLng(
//                                   double.parse(pickDropConfirmRideState
//                                       .pickUPRideConfirmDataModel!
//                                       .sourceLatitude),
//                                   double.parse(pickDropConfirmRideState.pickUPRideConfirmDataModel!.sourceLongitude.toString()))));
//                           return Stack(
//                             children: [
//                               GoogleMap(
//                                 mapType: MapType.normal,
//                                 zoomControlsEnabled: false,
//                                 padding: EdgeInsets.only(
//                                   bottom: MediaQuery.of(context)
//                                           .padding
//                                           .bottom +
//                                       50.0, // Adjust the percentage as needed
//                                 ),
//                                 initialCameraPosition: CameraPosition(
//                                   target: pickDropConfirmRideState
//                                               .deliveryBoyLat !=
//                                           0.0
//                                       ? LatLng(
//                                           double.parse(pickDropConfirmRideState
//                                               .deliveryBoyLat
//                                               .toString()),
//                                           double.parse(pickDropConfirmRideState
//                                               .deliveryBoyLon
//                                               .toString()))
//                                       : LatLng(
//                                           double.parse(pickDropConfirmRideState
//                                               .pickUPRideConfirmDataModel!
//                                               .sourceLatitude),
//                                           double.parse(pickDropConfirmRideState
//                                               .pickUPRideConfirmDataModel!
//                                               .sourceLongitude)),
//                                   zoom: 15.0,
//                                 ),
//                                 // Other properties...
//                                 markers: markers.toSet(),
//                                 onMapCreated: (GoogleMapController controller) {
//                                   if (_controller == null) {
//                                     _controller = controller;
//                                     _addedNotifier.value = true;
//                                   }
//                                 },
//                                 polylines: pickDropConfirmRideState
//                                         .confirmPolylineCoordinates.isNotEmpty
//                                     ? {
//                                         Polyline(
//                                           startCap: Cap.roundCap,
//                                           endCap: Cap.roundCap,
//                                           width: 4,
//                                           color: Colors.black,
//                                           polylineId:
//                                               const PolylineId('polyline'),
//                                           points: pickDropConfirmRideState
//                                               .confirmPolylineCoordinates,
//                                         ),
//                                       }
//                                     : {},

//                                 // Other properties...
//                               ),
//                               widget.isHome == true
//                                   ? Positioned(
//                                       top: 40,
//                                       left: 20,
//                                       child: GestureDetector(
//                                         onTap: () {
//                                           if (widget.isHome == true) {
//                                             Navigator.popUntil(context,
//                                                 (route) => route.isFirst);
//                                           } else {
//                                             Navigator.popUntil(context,
//                                                 (route) => route.isFirst);
//                                           }
//                                         },
//                                         child: Container(
//                                             width: 30,
//                                             height: 30,
//                                             decoration: const BoxDecoration(
//                                                 color: Color.fromARGB(
//                                                     255, 227, 224, 224)),
//                                             child: const Icon(
//                                                 Icons.keyboard_arrow_left)),
//                                       ),
//                                     )
//                                   : const SizedBox.shrink(),
//                               if (pickDropConfirmRideState.tripStatus !=
//                                   'Ride Started')
//                                 Positioned(
//                                   top: 80,
//                                   left: 0,
//                                   right: 0,
//                                   child: Center(
//                                     child: Container(
//                                       decoration: BoxDecoration(
//                                           color: const Color.fromARGB(
//                                               255, 255, 212, 132),
//                                           borderRadius:
//                                               BorderRadius.circular(4)),
//                                       child: Padding(
//                                         padding: const EdgeInsets.symmetric(
//                                             vertical: 5.0, horizontal: 10.0),
//                                         child: CommonProximaNovaTextWidget(
//                                           text: pickDropConfirmRideState
//                                                       .tripStatus ==
//                                                   'Ride Accepted'
//                                               ? 'Driver on the Way!'
//                                               : 'Driver has arrived Pickup Location',
//                                           fontSize: 12,
//                                           fontWeight: FontWeight.w400,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                             ],
//                           );
//                         } else if (snapshot.hasError) {
//                           // Handle error
//                           return Text('Error: ${snapshot.error}');
//                         } else {
//                           // Show loading indicator or default map
//                           return const Center(
//                               child: ThemeSpinner(
//                             size: 50,
//                           ));
//                         }
//                       },
//                     ),
//                     // child: GoogleMap(
//                     //   mapType: MapType.normal,
//                     //   zoomControlsEnabled: false,
//                     //   // onMapCreated: (GoogleMapController controller) {
//                     //   //   LatLngBounds bounds =
//                     //   //       calculateBoundsFromMarkers(state.markers);
//                     //   //   controller.animateCamera(
//                     //   //     CameraUpdate.newLatLngBounds(
//                     //   //       bounds,
//                     //   //       100, // padding value
//                     //   //     ),
//                     //   //   );
//                     //   // },
//                     // initialCameraPosition: CameraPosition(
//                     //   target: LatLng(
//                     //       double.parse(pickDropConfirmRideState
//                     //           .pickUPRideConfirmDataModel!.sourceLatitude),
//                     //       double.parse(pickDropConfirmRideState
//                     //           .pickUPRideConfirmDataModel!
//                     //           .sourceLongitude)),
//                     //   zoom: 15.0,
//                     // ),

//                     //   // markers: Set<Marker>.from(
//                     //   //     pickDropConfirmRideState.confirmMarkersStream),

//                     //   polylines: pickDropConfirmRideState
//                     //           .confirmPolylineCoordinates.isNotEmpty
//                     //       ? {
//                     //           Polyline(
//                     //             startCap: Cap.roundCap,
//                     //             endCap: Cap.roundCap,
//                     //             width: 4,
//                     //             color: Colors.black,
//                     //             polylineId: const PolylineId('polyline'),
//                     //             points: pickDropConfirmRideState
//                     //                 .confirmPolylineCoordinates,
//                     //           ),
//                     //         }
//                     //       : {},
//                     // )
//                   ),
//                   if (pickDropConfirmRideState.tripStatus == 'Ride Started')
//                     Align(
//                       alignment: Alignment.bottomRight,
//                       child: InkWell(
//                         onTap: () {
//                           shareRide(pickDropConfirmRideState
//                               .pickUPRideConfirmDataModel!.trackingLink);
//                         },
//                         child: Padding(
//                             padding: const EdgeInsets.only(top: 10, right: 20),
//                             child: Container(
//                                 margin: EdgeInsets.only(
//                                     bottom: MediaQuery.sizeOf(context).height *
//                                         0.57),
//                                 height: 46,
//                                 width: 46,
//                                 decoration: const BoxDecoration(
//                                   color: Colors.white,
//                                   shape: BoxShape.circle,
//                                 ),
//                                 child: const Icon(Icons.share))),
//                       ),
//                     ),
//                   if (pickDropConfirmRideState.tripStatus == 'Ride Started')
//                     Align(
//                       alignment: Alignment.bottomRight,
//                       child: Padding(
//                           padding: const EdgeInsets.only(top: 10),
//                           child: InkWell(
//                             onTap: () async {
//                               await _makePhoneCall(pickDropConfirmRideState
//                                   .pickUPRideConfirmDataModel!.sosNumber);
//                             },
//                             child: Container(
//                               margin: EdgeInsets.only(
//                                   right: 10,
//                                   bottom:
//                                       MediaQuery.sizeOf(context).height * 0.48),
//                               child: Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: Image.asset(
//                                   'assets/taxi_user/sos.png',
//                                   height: 46,
//                                   width: 46,
//                                 ),
//                               ),
//                             ),
//                           )),
//                     ),
//                   // if (pickDropConfirmRideState.tripStatus != 'Ride Created')
//                   //   Align(
//                   //     alignment: Alignment.bottomLeft,
//                   //     child: Padding(
//                   //         padding: const EdgeInsets.only(top: 10, left: 10),
//                   //         child: InkWell(
//                   //           onTap: () async {
//                   //             Navigator.push(
//                   //                 context,
//                   //                 MaterialPageRoute(
//                   //                   builder: (context) => RideChatScreen(
//                   //                     rideId: pickDropConfirmRideState
//                   //                         .pickUPRideConfirmDataModel!
//                   //                         .bookingId,
//                   //                     loggedInUserId: pickDropConfirmRideState
//                   //                         .pickUPRideConfirmDataModel!.userId,
//                   //                     toUserId: pickDropConfirmRideState
//                   //                         .pickUPRideConfirmDataModel!.driverId,
//                   //                     type: 'pickupanddrop',
//                   //                     // fromName: rideConfirmState
//                   //                     //     .confirmRideDetails!.userName,
//                   //                     // toName: rideConfirmState
//                   //                     //     .confirmRideDetails!
//                   //                     //     .deliveryPersonName,
//                   //                     // fromImage: rideConfirmState
//                   //                     //     .confirmRideDetails!.userProfilePic,
//                   //                     // toImage: rideConfirmState
//                   //                     //     .confirmRideDetails!.profilePhoto
//                   //                   ),
//                   //                 ));
//                   //           },
//                   //           child: Container(
//                   //             margin: EdgeInsets.only(
//                   //                 right: 15,
//                   //                 bottom:
//                   //                     MediaQuery.sizeOf(context).height * 0.50),
//                   //             decoration: const BoxDecoration(
//                   //                 color: Colors.green,
//                   //                 borderRadius: BorderRadius.only(
//                   //                     topRight: Radius.circular(10),
//                   //                     bottomLeft: Radius.circular(10))),
//                   //             height: 40,
//                   //             width: 45,
//                   //             child:
//                   //                 const Icon(Icons.chat, color: Colors.white),
//                   //           ),
//                   //         )),
//                   //   ),

//                   DraggableScrollableSheet(
//                     controller: dragController,
//                     initialChildSize: minScrollHeight,
//                     minChildSize: minScrollHeight,
//                     maxChildSize: maxScrollHeight,
//                     snap: true,
//                     snapAnimationDuration: const Duration(milliseconds: 150),
//                     builder: (BuildContext context,
//                         ScrollController scrollController) {
//                       dragController.addListener(() {
//                         final newSize = dragController.size;

//                         final scrollPosition = ((newSize - minScrollHeight) /
//                                 (maxScrollHeight - minScrollHeight))
//                             .clamp(0.0, 1.0);

//                         _animController.animateTo(scrollPosition,
//                             duration: Duration.zero);
//                       });

//                       return SizedBox(
//                         width: MediaQuery.sizeOf(context).width,
//                         child: Stack(
//                           children: [
//                             Container(
//                               padding: const EdgeInsets.fromLTRB(0, 30, 0, 0),
//                               decoration: const BoxDecoration(
//                                 borderRadius: BorderRadius.only(
//                                   topLeft: Radius.circular(16),
//                                   topRight: Radius.circular(16),
//                                 ),
//                                 color: Colors.white,
//                               ),
//                               child: SingleChildScrollView(
//                                 controller: scrollController,
//                                 child: Padding(
//                                   padding: const EdgeInsets.only(
//                                       left: 8.0, right: 8.0, bottom: 8.0),
//                                   child: Column(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.start,
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Center(
//                                           child: Row(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.spaceBetween,
//                                             children: [
//                                               Container(
//                                                 height: 25,
//                                                 width: 90,
//                                                 decoration: ShapeDecoration(
//                                                   color: ApplicationColours
//                                                       .blackColor,
//                                                   shape: RoundedRectangleBorder(
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               3)),
//                                                 ),
//                                                 child: Center(
//                                                   child:
//                                                       CommonProximaNovaTextWidget(
//                                                     text:
//                                                         'PIN:${pickDropConfirmRideState.pickUPRideConfirmDataModel!.pin}',
//                                                     color: Colors.white,
//                                                     fontSize: 12,
//                                                   ),
//                                                 ),
//                                               ),
//                                               Row(
//                                                 children: [
//                                                   Image.asset(
//                                                     "assets/pick_and_drop/sucess_tickpng.png",
//                                                     width: 16,
//                                                     height: 16,
//                                                   ),
//                                                   5.pw,
//                                                   CommonProximaNovaTextWidget(
//                                                       text: pickDropConfirmRideState
//                                                                   .tripStatus ==
//                                                               'Ride Accepted'
//                                                           ? "Trip Confirmed!"
//                                                           : pickDropConfirmRideState
//                                                                       .tripStatus ==
//                                                                   'Rider Reached to your location'
//                                                               ? 'Partner at Location'
//                                                               : pickDropConfirmRideState
//                                                                           .tripStatus ==
//                                                                       'Ride Started'
//                                                                   ? 'Trip Started'
//                                                                   : pickDropConfirmRideState
//                                                                       .tripStatus!,
//                                                       // 'Partner at Location'
//                                                       // : partnerLocation ==
//                                                       //             true &&
//                                                       //         tripStarted ==
//                                                       //             true
//                                                       //     ? 'Trip Started'
//                                                       //     : ,
//                                                       fontWeight:
//                                                           FontWeight.w600,
//                                                       fontSize: 16,
//                                                       color: const Color(
//                                                           0xff038600)),
//                                                 ],
//                                               ),
//                                               pickDropConfirmRideState
//                                                           .tripStatus ==
//                                                       'Ride Accepted'
//                                                   ? MoreInfoWidget(
//                                                       // cancellationAmount: pickDropConfirmRideState.confirmRideId
//                                                       // ,
//                                                       type: 'pick_drop',
//                                                       rideId: pickDropConfirmRideState
//                                                           .pickUPRideConfirmDataModel!
//                                                           .id
//                                                           .toString(),
//                                                     )
//                                                   : const Icon(
//                                                       Icons.more,
//                                                       color: Colors.transparent,
//                                                     ),
//                                             ],
//                                           ),
//                                         ),
//                                         5.ph,
//                                         const Divider(),
//                                         10.ph,
//                                         Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.start,
//                                           children: [
//                                             Expanded(
//                                               flex: 8,
//                                               child: Column(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment.start,
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.start,
//                                                 children: [
//                                                   Row(
//                                                     children: [
//                                                       CommonProximaNovaTextWidget(
//                                                           text:
//                                                               'Booking ID:${pickDropConfirmRideState.pickUPRideConfirmDataModel!.bookingId}',
//                                                           fontWeight:
//                                                               FontWeight.w500,
//                                                           fontSize: 12,
//                                                           color: Colors.black),
//                                                     ],
//                                                   ),
//                                                   CommonProximaNovaTextWidget(
//                                                       text:
//                                                           // "Bike-AP 31 05 3453",
//                                                           pickDropConfirmRideState
//                                                               .pickUPRideConfirmDataModel!
//                                                               .vehicleDetails,
//                                                       fontWeight:
//                                                           FontWeight.w600,
//                                                       fontSize: 14,
//                                                       color: Colors.black),
//                                                   Row(
//                                                     children: [
//                                                       Column(
//                                                         mainAxisAlignment:
//                                                             MainAxisAlignment
//                                                                 .start,
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                         children: [
//                                                           5.ph,
//                                                           CommonProximaNovaTextWidget(
//                                                               text: pickDropConfirmRideState
//                                                                   .pickUPRideConfirmDataModel!
//                                                                   .deliveryPersonName,
//                                                               fontWeight:
//                                                                   FontWeight
//                                                                       .w400,
//                                                               fontSize: 12,
//                                                               color:
//                                                                   Colors.black),
//                                                           5.ph,
//                                                           /*CommonProximaNovaTextWidget(
//                                                             text:
//                                                                 "ID NO : ${pickDropConfirmRideState.pickUPRideConfirmDataModel!.id}",
//                                                             fontWeight:
//                                                                 FontWeight.w400,
//                                                             fontSize: 12,
//                                                           ),*/
//                                                         ],
//                                                       ),
//                                                       InkWell(
//                                                         onTap: () async {
//                                                           await _makePhoneCall(
//                                                               pickDropConfirmRideState
//                                                                   .pickUPRideConfirmDataModel!
//                                                                   .mobileNumber);
//                                                         },
//                                                         child: Padding(
//                                                           padding:
//                                                               const EdgeInsets
//                                                                   .only(
//                                                                   left: 50.0),
//                                                           child: Image.asset(
//                                                             'assets/taxi_user/call.png',
//                                                             width: 30,
//                                                             height: 30,
//                                                           ),
//                                                         ),
//                                                       )
//                                                     ],
//                                                   )
//                                                 ],
//                                               ),
//                                             ),
//                                             Expanded(
//                                               flex: 3,
//                                               child: Column(
//                                                 children: [
//                                                   if (elapsedSeconds > 0)
//                                                     CommonProximaNovaTextWidget(
//                                                       text:
//                                                           ' ${_formatTime(elapsedSeconds)} mins',
//                                                       color: Colors.red,
//                                                       fontWeight:
//                                                           FontWeight.w600,
//                                                     ),
//                                                   2.ph,
//                                                   Row(
//                                                       mainAxisAlignment:
//                                                           MainAxisAlignment.end,
//                                                       children: [
//                                                         NetworkImageWidget(
//                                                           image: pickDropConfirmRideState
//                                                               .pickUPRideConfirmDataModel!
//                                                               .vehicleImage,
//                                                           width: 36,
//                                                           height: 22,
//                                                         ),
//                                                         10.pw,
//                                                         SizedBox(
//                                                           width: 30,
//                                                           height: 30,
//                                                           child: ClipRRect(
//                                                             borderRadius:
//                                                                 BorderRadius
//                                                                     .circular(
//                                                                         20),
//                                                             // Adjust the radius as per your requirement
//                                                             child: pickDropConfirmRideState
//                                                                         .pickUPRideConfirmDataModel!
//                                                                         .profilePhoto ==
//                                                                     ""
//                                                                 ? const SizedBox(
//                                                                     height: 0,
//                                                                     width: 0,
//                                                                   )
//                                                                 : NetworkImageWidget(
//                                                                     image: pickDropConfirmRideState
//                                                                         .pickUPRideConfirmDataModel!
//                                                                         .profilePhoto,
//                                                                     fit: BoxFit
//                                                                         .cover,
//                                                                     width: 30,
//                                                                     height: 30,
//                                                                   ),
//                                                           ),
//                                                         ),
//                                                       ]),
//                                                 ],
//                                               ),
//                                             )
//                                           ],
//                                         ),
//                                         const Divider(),
//                                         const CommonProximaNovaTextWidget(
//                                           text: "Mapping",
//                                           fontWeight: FontWeight.w600,
//                                           fontSize: 12,
//                                           color: Color(0xff585858),
//                                         ),
//                                         10.ph,
//                                         Row(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             Column(
//                                               mainAxisSize: MainAxisSize.min,
//                                               children: [
//                                                 SvgPicture.asset(
//                                                     'assets/pick_and_drop/svg_data/pickL.svg',
//                                                     height: 20,
//                                                     width: 22),
//                                                 SizedBox(
//                                                   height: 20,
//                                                   width: 1,
//                                                   child: CustomPaint(
//                                                       size: const Size(
//                                                           1, double.infinity),
//                                                       painter:
//                                                           DashedLineVerticalPainter()),
//                                                 ),
//                                               ],
//                                             ),
//                                             const SizedBox(
//                                               width: 10,
//                                             ),
//                                             Flexible(
//                                               child: Column(
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.start,
//                                                 children: [
//                                                   CommonProximaNovaTextWidget(
//                                                     text:
//                                                         '${pickDropConfirmRideState.pickUPRideConfirmDataModel!.contactName} - ${pickDropConfirmRideState.pickUPRideConfirmDataModel!.contactNumber}',
//                                                     fontSize: 12,
//                                                     color: ApplicationColours
//                                                         .blackColor,
//                                                     fontWeight: FontWeight.w700,
//                                                   ),
//                                                   CommonProximaNovaTextWidget(
//                                                     text: pickDropConfirmRideState
//                                                         .pickUPRideConfirmDataModel!
//                                                         .fromLocation,
//                                                     fontSize: 12,
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                         ListView.builder(
//                                             physics:
//                                                 const NeverScrollableScrollPhysics(),
//                                             padding: const EdgeInsets.all(0),
//                                             shrinkWrap: true,
//                                             itemCount: pickDropConfirmRideState
//                                                 .pickUPRideConfirmDataModel!
//                                                 .pickUpDestinationLocation
//                                                 .length,
//                                             itemBuilder: (BuildContext context,
//                                                 int index) {
//                                               return Column(
//                                                 children: [
//                                                   Row(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .start,
//                                                     children: [
//                                                       Column(
//                                                         mainAxisSize:
//                                                             MainAxisSize.min,
//                                                         children: [
//                                                           SvgPicture.asset(
//                                                               'assets/pick_and_drop/svg_data/dropL.svg',
//                                                               height: 20,
//                                                               width: 20),
//                                                           index ==
//                                                                   pickDropConfirmRideState
//                                                                           .pickUPRideConfirmDataModel!
//                                                                           .pickUpDestinationLocation
//                                                                           .length -
//                                                                       1
//                                                               ? const SizedBox(
//                                                                   height: 0,
//                                                                 )
//                                                               : SizedBox(
//                                                                   height: 20,
//                                                                   width: 1,
//                                                                   child: CustomPaint(
//                                                                       size: const Size(
//                                                                           1,
//                                                                           double
//                                                                               .infinity),
//                                                                       painter:
//                                                                           DashedLineVerticalPainter()),
//                                                                 ),
//                                                         ],
//                                                       ),
//                                                       const SizedBox(
//                                                         width: 10,
//                                                       ),
//                                                       Expanded(
//                                                         child: Column(
//                                                           crossAxisAlignment:
//                                                               CrossAxisAlignment
//                                                                   .start,
//                                                           mainAxisAlignment:
//                                                               MainAxisAlignment
//                                                                   .start,
//                                                           children: [
//                                                             Row(
//                                                               mainAxisAlignment:
//                                                                   MainAxisAlignment
//                                                                       .spaceBetween,
//                                                               children: [
//                                                                 CommonProximaNovaTextWidget(
//                                                                   text:
//                                                                       '${pickDropConfirmRideState.pickUPRideConfirmDataModel!.pickUpDestinationLocation[index].personname} - ${pickDropConfirmRideState.pickUPRideConfirmDataModel!.pickUpDestinationLocation[index].personNumber}',
//                                                                   fontSize: 12,
//                                                                   color: ApplicationColours
//                                                                       .blackColor,
//                                                                   fontWeight:
//                                                                       FontWeight
//                                                                           .w700,
//                                                                 ),
//                                                                 // pickDropConfirmRideState
//                                                                 //             .pickUPRideConfirmDataModel!
//                                                                 //             .pickUpDestinationLocation
//                                                                 //             .length >
//                                                                 //         1
//                                                                 //     ? const SizedBox
//                                                                 //         .shrink()
//                                                                 //     : pickDropConfirmRideState.pickUPRideConfirmDataModel!.newLocationModel.isChanged ==
//                                                                 //             true
//                                                                 //         ? const SizedBox
//                                                                 //             .shrink()
//                                                                 //         : pickDropConfirmRideState.tripStatus ==
//                                                                 //                 'Ride Started'
//                                                                 //             ? const SizedBox.shrink()
//                                                                 //             : InkWell(
//                                                                 //                 onTap: () {
//                                                                 //                   Navigator.push(
//                                                                 //                     context,
//                                                                 //                     MaterialPageRoute(
//                                                                 //                       builder: (context) => ChangePickAndDropFinalDropLocationScreen(
//                                                                 //                         rideId: pickDropConfirmRideState.pickUPRideConfirmDataModel!.id,
//                                                                 //                       ),
//                                                                 //                     ),
//                                                                 //                   );
//                                                                 //                 },
//                                                                 //                 child: const CommonProximaNovaTextWidget(text: 'Change', fontSize: 12, fontWeight: FontWeight.w600, color: ApplicationColours.editChangeButtonColor),
//                                                                 //               ),
//                                                                 // if (pickDropConfirmRideState
//                                                                 //         .pickUPRideConfirmDataModel!
//                                                                 //         .pickUpDestinationLocation
//                                                                 //         .length >
//                                                                 //     1)
//                                                                 //   if (pickDropConfirmRideState
//                                                                 //           .pickUPRideConfirmDataModel!
//                                                                 //           .pickUpDestinationLocation[
//                                                                 //               index]
//                                                                 //           .status ==
//                                                                 //       '1')
//                                                                 //     const CommonProximaNovaTextWidget(
//                                                                 //       text:
//                                                                 //           'Reached',
//                                                                 //       fontSize:
//                                                                 //           10,
//                                                                 //       fontWeight:
//                                                                 //           FontWeight
//                                                                 //               .bold,
//                                                                 //       color: Colors
//                                                                 //           .green,
//                                                                 //     )
//                                                               ],
//                                                             ),
//                                                             CommonProximaNovaTextWidget(
//                                                               text: pickDropConfirmRideState
//                                                                   .pickUPRideConfirmDataModel!
//                                                                   .pickUpDestinationLocation[
//                                                                       index]
//                                                                   .address,
//                                                               fontSize: 12,
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ],
//                                               );
//                                             }),

//                                         // const PickDropSelectedAddressWidget(
//                                         //   pageType: 'confirm',
//                                         // ),
//                                         const Divider(),
//                                         ListTile(
//                                           minVerticalPadding: 0.0,
//                                           minLeadingWidth: 5,
//                                           dense: true,
//                                           contentPadding: EdgeInsets.zero,
//                                           visualDensity: const VisualDensity(
//                                               vertical: -4.0, horizontal: 0.0),
//                                           leading: Image.asset(
//                                             "assets/taxi_user/cash.png",
//                                             width: 18,
//                                             height: 18,
//                                           ),
//                                           title: CommonProximaNovaTextWidget(
//                                             text:
//                                                 '₹ ${pickDropConfirmRideState.pickUPRideConfirmDataModel!.grandTotal}',
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.w600,
//                                           ),
//                                           subtitle: CommonProximaNovaTextWidget(
//                                               text: pickDropConfirmRideState
//                                                           .pickUPRideConfirmDataModel!
//                                                           .paymentMode ==
//                                                       'COD'
//                                                   ? "Pay at Delivery"
//                                                   : pickDropConfirmRideState
//                                                               .pickUPRideConfirmDataModel!
//                                                               .paymentMode ==
//                                                           'ONLINE'
//                                                       ? "Pay at Pickup(Online)"
//                                                       : "Pay at Pickup(Wallet)",
//                                               fontSize: 10,
//                                               fontWeight: FontWeight.w400,
//                                               color: const Color(0xff585858)),
//                                           // trailing: InkWell(
//                                           //   onTap: () {
//                                           //     showModalBottomSheet(
//                                           //         context: context,
//                                           //         builder: (context) {
//                                           //           return ChangePickPaymentMethod(
//                                           //             walletAmount:
//                                           //                 pickDropConfirmRideState
//                                           //                     .pickUPRideConfirmDataModel!
//                                           //                     .userWalletAmount,
//                                           //             paymentType:
//                                           //                 pickDropConfirmRideState
//                                           //                     .pickUPRideConfirmDataModel!
//                                           //                     .paymentMode,
//                                           //             onTapOnClose: () {
//                                           //               Navigator.pop(
//                                           //                   context);
//                                           //             },
//                                           //           );
//                                           //         });
//                                           //   },
//                                           //   child:
//                                           //       const CommonProximaNovaTextWidget(
//                                           //           text: 'Change',
//                                           //           fontSize: 12,
//                                           //           fontWeight:
//                                           //               FontWeight.w600,
//                                           //           color: ApplicationColours
//                                           //               .editChangeButtonColor),
//                                           // )
//                                         ),
//                                         const Divider(),
//                                         if (pickDropConfirmRideState
//                                                 .tripStatus !=
//                                             'Ride Accepted')
//                                           const CommonProximaNovaTextWidget(
//                                             text: "Did he followed Rules",
//                                             fontWeight: FontWeight.w600,
//                                             fontSize: 12,
//                                           ),

//                                         if (pickDropConfirmRideState
//                                                 .tripStatus !=
//                                             'Ride Accepted')
//                                           BlocBuilder<TipsAndRulesCubit,
//                                               TipsAndRulesState>(
//                                             builder:
//                                                 (context, tipsAndRulesState) {
//                                               return tipsAndRulesState
//                                                           .followListData !=
//                                                       null
//                                                   ? SizedBox(
//                                                       height: 45,
//                                                       child: Row(
//                                                         children: [
//                                                           Expanded(
//                                                             child: ListView
//                                                                 .builder(
//                                                               physics:
//                                                                   const BouncingScrollPhysics(),
//                                                               shrinkWrap: true,
//                                                               scrollDirection:
//                                                                   Axis.horizontal,
//                                                               padding:
//                                                                   const EdgeInsets
//                                                                       .all(0),
//                                                               itemCount:
//                                                                   tipsAndRulesState
//                                                                       .followListData!
//                                                                       .data
//                                                                       .length,
//                                                               itemBuilder:
//                                                                   (context,
//                                                                       index) {
//                                                                 return Row(
//                                                                   children: [
//                                                                     Checkbox(
//                                                                       value: tipsAndRulesState.selectedRules.contains(tipsAndRulesState
//                                                                           .followListData!
//                                                                           .data[
//                                                                               index]
//                                                                           .title),
//                                                                       onChanged:
//                                                                           (bool?
//                                                                               isChecked) {
//                                                                         context.read<TipsAndRulesCubit>().setRules(
//                                                                             isChecked,
//                                                                             tipsAndRulesState.followListData!.data[index].title,
//                                                                             widget.rideId,
//                                                                             pickDropConfirmRideState.pickUPRideConfirmDataModel!.tipAmount.toString());
//                                                                       },
//                                                                     ),
//                                                                     CommonProximaNovaTextWidget(
//                                                                       text: tipsAndRulesState
//                                                                           .followListData!
//                                                                           .data[
//                                                                               index]
//                                                                           .title,
//                                                                       color: ApplicationColours
//                                                                           .blackColor,
//                                                                       fontSize:
//                                                                           13,
//                                                                       fontWeight:
//                                                                           FontWeight
//                                                                               .w500,
//                                                                     )
//                                                                   ],
//                                                                 );
//                                                               },
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     )
//                                                   : const SizedBox.shrink();
//                                             },
//                                           ),

//                                         BlocBuilder<TipsAndRulesCubit,
//                                             TipsAndRulesState>(
//                                           builder:
//                                               (context, tipsAndRulesState) {
//                                             return tipsAndRulesState
//                                                         .tipListData !=
//                                                     null
//                                                 ? Column(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .start,
//                                                     children: [
//                                                       if (pickDropConfirmRideState
//                                                               .tripStatus !=
//                                                           'Ride Accepted')
//                                                         const Divider(),
//                                                       const CommonProximaNovaTextWidget(
//                                                         text: "Tip",
//                                                         fontWeight:
//                                                             FontWeight.w600,
//                                                         fontSize: 12,
//                                                       ),
//                                                       5.ph,
//                                                       const CommonProximaNovaTextWidget(
//                                                         text:
//                                                             "Add Tip to our Riders  to get more Attention. The Tip amount will be directly credited to the Riders",
//                                                         fontWeight:
//                                                             FontWeight.w400,
//                                                         fontSize: 10,
//                                                       ),
//                                                       SizedBox(
//                                                         height: 45,
//                                                         width:
//                                                             MediaQuery.sizeOf(
//                                                                     context)
//                                                                 .width,
//                                                         child: Row(
//                                                           children: [
//                                                             Expanded(
//                                                               flex: 10,
//                                                               child: pickDropConfirmRideState
//                                                                           .pickUPRideConfirmDataModel!
//                                                                           .tipAmount !=
//                                                                       '0'
//                                                                   ? CommonProximaNovaTextWidget(
//                                                                       text:
//                                                                           'Thank you for the tip : ₹${pickDropConfirmRideState.pickUPRideConfirmDataModel!.tipAmount}',
//                                                                       color: Colors
//                                                                           .black,
//                                                                       fontSize:
//                                                                           14,
//                                                                       fontWeight:
//                                                                           FontWeight
//                                                                               .w600,
//                                                                     )
//                                                                   : ListView
//                                                                       .builder(
//                                                                       physics:
//                                                                           const BouncingScrollPhysics(),
//                                                                       shrinkWrap:
//                                                                           true,
//                                                                       scrollDirection:
//                                                                           Axis.horizontal,
//                                                                       padding: const EdgeInsets
//                                                                           .all(
//                                                                           10),
//                                                                       itemCount: tipsAndRulesState
//                                                                           .tipListData!
//                                                                           .data
//                                                                           .length,
//                                                                       itemBuilder:
//                                                                           (context,
//                                                                               index) {
//                                                                         final tipData = tipsAndRulesState
//                                                                             .tipListData!
//                                                                             .data[index];

//                                                                         return Padding(
//                                                                           padding: const EdgeInsets
//                                                                               .only(
//                                                                               right: 15.0),
//                                                                           child:
//                                                                               InkWell(
//                                                                             onTap:
//                                                                                 () {
//                                                                               // Dispatch the selectTip method with the index
//                                                                               context.read<TipsAndRulesCubit>().selectTip(index);
//                                                                               if (mounted) {
//                                                                                 setState(() {
//                                                                                   tipAmountController.text = tipData.tipAmount.toString();
//                                                                                 });
//                                                                               }
//                                                                             },
//                                                                             child:
//                                                                                 Container(
//                                                                               alignment: Alignment.center,
//                                                                               decoration: ShapeDecoration(
//                                                                                 color: tipData.isSelected ? ApplicationColours.mainColor : const Color(0xFFD9D9D9),
//                                                                                 shape: RoundedRectangleBorder(
//                                                                                   side: BorderSide(
//                                                                                     width: 0.50,
//                                                                                     color: tipData.isSelected ? ApplicationColours.mainColor : const Color(0xFFD9D9D9),
//                                                                                   ),
//                                                                                   borderRadius: BorderRadius.circular(7),
//                                                                                 ),
//                                                                               ),
//                                                                               child: Padding(
//                                                                                 padding: const EdgeInsets.symmetric(horizontal: 18),
//                                                                                 child: Text(
//                                                                                   tipsAndRulesState.tipListData!.data[index].tipAmount != 'other' ? '₹ ${tipsAndRulesState.tipListData!.data[index].tipAmount}' : tipsAndRulesState.tipListData!.data[index].tipAmount,
//                                                                                   style: TextStyle(
//                                                                                     color: tipData.isSelected ? Colors.white : Colors.black,
//                                                                                     fontSize: 12,
//                                                                                     fontFamily: 'Montserrat',
//                                                                                     fontWeight: FontWeight.w400,
//                                                                                   ),
//                                                                                 ),
//                                                                               ),
//                                                                             ),
//                                                                           ),
//                                                                         );
//                                                                       },
//                                                                     ),
//                                                             ),
//                                                             Expanded(
//                                                                 flex: pickDropConfirmRideState
//                                                                             .pickUPRideConfirmDataModel!
//                                                                             .tipAmount !=
//                                                                         '0'
//                                                                     ? 3
//                                                                     : 2,
//                                                                 child: tipsAndRulesState
//                                                                             .tipAppliedSuccess ==
//                                                                         false
//                                                                     ? InkWell(
//                                                                         onTap: pickDropConfirmRideState.pickUPRideConfirmDataModel!.tipAmount !=
//                                                                                 '0'
//                                                                             ? () {
//                                                                                 setState(() {
//                                                                                   tipAmountController.text = '0';
//                                                                                 });
//                                                                                 context
//                                                                                     .read<TipsAndRulesCubit>()
//                                                                                     .updateTipRules(
//                                                                                       widget.rideId,
//                                                                                       '0',
//                                                                                     )
//                                                                                     .then((value) {
//                                                                                   context.read<PickDropConfirmRideCubit>().changePaymentMethod(rideId: widget.rideId!, paymentMode: "COD", appFrom: "fromTip");
//                                                                                 });
//                                                                               }
//                                                                             : () {
//                                                                                 if (tipAmountController.text == '0' || tipAmountController.text == '') {
//                                                                                   ThemeToast.errorToast("Please select tip");
//                                                                                 } else {
//                                                                                   context
//                                                                                       .read<TipsAndRulesCubit>()
//                                                                                       .updateTipRules(
//                                                                                         widget.rideId,
//                                                                                         tipAmountController.text.isEmpty ? '0' : tipAmountController.text,
//                                                                                       )
//                                                                                       .then((value) {
//                                                                                     context.read<PickDropConfirmRideCubit>().changePaymentMethod(rideId: widget.rideId!, paymentMode: "COD", appFrom: "fromTip");
//                                                                                   });
//                                                                                 }
//                                                                               },
//                                                                         child:
//                                                                             CommonProximaNovaTextWidget(
//                                                                           text: pickDropConfirmRideState.pickUPRideConfirmDataModel!.tipAmount != '0'
//                                                                               ? 'Remove Tip'
//                                                                               : '  Add Tip',
//                                                                           color:
//                                                                               ApplicationColours.editChangeButtonColor,
//                                                                           fontSize:
//                                                                               13,
//                                                                           fontWeight:
//                                                                               FontWeight.w700,
//                                                                         ),
//                                                                       )
//                                                                     : InkWell(
//                                                                         onTap:
//                                                                             () {},
//                                                                         child:
//                                                                             const CommonProximaNovaTextWidget(
//                                                                           text:
//                                                                               'Please Wait..',
//                                                                           color:
//                                                                               ApplicationColours.editChangeButtonColor,
//                                                                           fontSize:
//                                                                               10,
//                                                                           fontWeight:
//                                                                               FontWeight.w700,
//                                                                         ),
//                                                                       ))
//                                                           ],
//                                                         ),
//                                                       ),
//                                                       tipsAndRulesState
//                                                                   .isOtherSelected ==
//                                                               true
//                                                           ? Padding(
//                                                               padding:
//                                                                   const EdgeInsets
//                                                                       .only(
//                                                                       bottom:
//                                                                           10.0),
//                                                               child:
//                                                                   ThemeTextFormField(
//                                                                 controller:
//                                                                     tipAmountController,
//                                                                 hint:
//                                                                     "Enter Tip Amount",
//                                                                 readOnly: tipAmountController
//                                                                             .text ==
//                                                                         pickDropConfirmRideState
//                                                                             .pickUPRideConfirmDataModel!
//                                                                             .tipAmount
//                                                                     ? true
//                                                                     : false,
//                                                                 hintStyle:
//                                                                     const TextStyle(
//                                                                         fontSize:
//                                                                             12),
//                                                                 inputFormatters: <TextInputFormatter>[
//                                                                   FilteringTextInputFormatter
//                                                                       .allow(RegExp(
//                                                                           "[0-9]")),
//                                                                   FilteringTextInputFormatter
//                                                                       .deny(RegExp(
//                                                                           '^0+.')),
//                                                                   LengthLimitingTextInputFormatter(
//                                                                       8),
//                                                                   FilteringTextInputFormatter
//                                                                       .digitsOnly,
//                                                                 ],
//                                                                 keyboardType:
//                                                                     TextInputType
//                                                                         .number,
//                                                               ),
//                                                             )
//                                                           : const SizedBox
//                                                               .shrink()
//                                                     ],
//                                                   )
//                                                 : const SizedBox.shrink();
//                                           },
//                                         ),

//                                         Padding(
//                                           padding: const EdgeInsets.only(
//                                               left: 5.0, right: 5.0),
//                                           child: Container(
//                                               padding: const EdgeInsets.all(8),
//                                               decoration: BoxDecoration(
//                                                   boxShadow: const [
//                                                     BoxShadow(
//                                                       color: Color(0x26000000),
//                                                       blurRadius: 4,
//                                                       offset: Offset(0, 0),
//                                                       spreadRadius: 0,
//                                                     ),
//                                                   ],
//                                                   color: Colors.white,
//                                                   borderRadius:
//                                                       BorderRadius.circular(5)),
//                                               child: Column(
//                                                 children: [
//                                                   Row(
//                                                     mainAxisAlignment:
//                                                         MainAxisAlignment
//                                                             .spaceBetween,
//                                                     children: [
//                                                       const CommonProximaNovaTextWidget(
//                                                         text: "Ride Amount",
//                                                         fontSize: 12,
//                                                         color:
//                                                             ApplicationColours
//                                                                 .blackColor,
//                                                         fontWeight:
//                                                             FontWeight.w400,
//                                                       ),
//                                                       CommonProximaNovaTextWidget(
//                                                         text:
//                                                             '₹ ${pickDropConfirmRideState.pickUPRideConfirmDataModel!.rideAmount}',
//                                                         fontSize: 12,
//                                                         color:
//                                                             ApplicationColours
//                                                                 .blackColor,
//                                                         fontWeight:
//                                                             FontWeight.w600,
//                                                       ),
//                                                     ],
//                                                   ),
//                                                   Padding(
//                                                     padding:
//                                                         const EdgeInsets.only(
//                                                             top: 5.0),
//                                                     child: Row(
//                                                       mainAxisAlignment:
//                                                           MainAxisAlignment
//                                                               .spaceBetween,
//                                                       children: [
//                                                         const CommonProximaNovaTextWidget(
//                                                           text: "Other Tax",
//                                                           fontSize: 12,
//                                                           color:
//                                                               ApplicationColours
//                                                                   .blackColor,
//                                                           fontWeight:
//                                                               FontWeight.w400,
//                                                         ),
//                                                         CommonProximaNovaTextWidget(
//                                                           text:
//                                                               '₹ ${pickDropConfirmRideState.pickUPRideConfirmDataModel!.otherTax}',
//                                                           fontSize: 12,
//                                                           color:
//                                                               ApplicationColours
//                                                                   .blackColor,
//                                                           fontWeight:
//                                                               FontWeight.w600,
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                   pickDropConfirmRideState
//                                                               .pickUPRideConfirmDataModel!
//                                                               .couponCodeDiscount !=
//                                                           '0'
//                                                       ? Padding(
//                                                           padding:
//                                                               const EdgeInsets
//                                                                   .only(
//                                                                   top: 5.0),
//                                                           child: Row(
//                                                             mainAxisAlignment:
//                                                                 MainAxisAlignment
//                                                                     .spaceBetween,
//                                                             children: [
//                                                               CommonProximaNovaTextWidget(
//                                                                 text: pickDropConfirmRideState
//                                                                     .pickUPRideConfirmDataModel!
//                                                                     .couponCode,
//                                                                 fontSize: 12,
//                                                                 color: ApplicationColours
//                                                                     .blackColor,
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .w400,
//                                                               ),
//                                                               CommonProximaNovaTextWidget(
//                                                                 text:
//                                                                     '- ₹ ${pickDropConfirmRideState.pickUPRideConfirmDataModel!.couponCodeDiscount}',
//                                                                 fontSize: 12,
//                                                                 color: ApplicationColours
//                                                                     .blackColor,
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .w600,
//                                                               ),
//                                                             ],
//                                                           ),
//                                                         )
//                                                       : const SizedBox.shrink(),
//                                                   if (pickDropConfirmRideState
//                                                           .pickUPRideConfirmDataModel!
//                                                           .tipAmount !=
//                                                       '0')
//                                                     Padding(
//                                                       padding:
//                                                           const EdgeInsets.only(
//                                                               top: 5.0),
//                                                       child: Row(
//                                                         mainAxisAlignment:
//                                                             MainAxisAlignment
//                                                                 .spaceBetween,
//                                                         children: [
//                                                           const CommonProximaNovaTextWidget(
//                                                             text: "Tip Amount",
//                                                             fontSize: 12,
//                                                             color:
//                                                                 ApplicationColours
//                                                                     .blackColor,
//                                                             fontWeight:
//                                                                 FontWeight.w400,
//                                                           ),
//                                                           CommonProximaNovaTextWidget(
//                                                             text:
//                                                                 '+ ₹ ${pickDropConfirmRideState.pickUPRideConfirmDataModel!.tipAmount}',
//                                                             fontSize: 12,
//                                                             color:
//                                                                 ApplicationColours
//                                                                     .blackColor,
//                                                             fontWeight:
//                                                                 FontWeight.w600,
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                   if (pickDropConfirmRideState
//                                                           .pickUPRideConfirmDataModel!
//                                                           .isWalletChecked ==
//                                                       'yes')
//                                                     Padding(
//                                                       padding:
//                                                           const EdgeInsets.only(
//                                                               top: 5.0),
//                                                       child: Row(
//                                                         mainAxisAlignment:
//                                                             MainAxisAlignment
//                                                                 .spaceBetween,
//                                                         children: [
//                                                           const CommonProximaNovaTextWidget(
//                                                             text:
//                                                                 "Wallet Amount",
//                                                             fontSize: 12,
//                                                             color:
//                                                                 ApplicationColours
//                                                                     .blackColor,
//                                                             fontWeight:
//                                                                 FontWeight.w400,
//                                                           ),
//                                                           CommonProximaNovaTextWidget(
//                                                             text: (pickDropConfirmRideState
//                                                                         .pickUPRideConfirmDataModel!
//                                                                         .isWalletChecked ==
//                                                                     'yes')
//                                                                 ? '- ₹ ${pickDropConfirmRideState.pickUPRideConfirmDataModel!.walletPartPayment}'
//                                                                 : '- ₹ ${pickDropConfirmRideState.pickUPRideConfirmDataModel!.grandTotal}',
//                                                             fontSize: 12,
//                                                             color:
//                                                                 ApplicationColours
//                                                                     .blackColor,
//                                                             fontWeight:
//                                                                 FontWeight.w600,
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                   Padding(
//                                                     padding:
//                                                         const EdgeInsets.only(
//                                                             top: 5.0),
//                                                     child: Row(
//                                                       mainAxisAlignment:
//                                                           MainAxisAlignment
//                                                               .spaceBetween,
//                                                       children: [
//                                                         const CommonProximaNovaTextWidget(
//                                                           text: "Grand Total",
//                                                           fontSize: 12,
//                                                           color:
//                                                               ApplicationColours
//                                                                   .blackColor,
//                                                           fontWeight:
//                                                               FontWeight.bold,
//                                                         ),
//                                                         CommonProximaNovaTextWidget(
//                                                           text:
//                                                               "₹ ${pickDropConfirmRideState.pickUPRideConfirmDataModel!.grandTotal}",
//                                                           fontSize: 12,
//                                                           color:
//                                                               ApplicationColours
//                                                                   .blackColor,
//                                                           fontWeight:
//                                                               FontWeight.bold,
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                 ],
//                                               )),
//                                         )
//                                       ]),
//                                 ),
//                               ),
//                             ),
//                             Align(
//                               alignment: Alignment.topCenter,
//                               child: Padding(
//                                 padding: const EdgeInsets.only(top: 10),
//                                 child: Container(
//                                   height: 6,
//                                   width: 65,
//                                   decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(10),
//                                       color: const Color(0xffD9D9D9)),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//                 ],
//               );
//             }
//           }),
//         ));
//   }
// }
