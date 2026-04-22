// ignore_for_file: must_be_immutable, unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/congrulations/screens/CongratulationsScreen.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/back_button_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/flutter_toast_widget.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

import '../logic/CateringRequest_cubit.dart';

class CateringRequest extends StatefulWidget {
  final Map args;
  const CateringRequest({super.key, required this.args});

  @override
  State<CateringRequest> createState() => _CateringRequestState();
}

class _CateringRequestState extends State<CateringRequest> {
  final TextEditingController name = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController address = TextEditingController();
  final TextEditingController pinCode = TextEditingController();
  final TextEditingController typeOfFunction = TextEditingController();
  final TextEditingController noOfPacksNeeded = TextEditingController();
  final TextEditingController addSomeMore = TextEditingController();
  final _key = GlobalKey<FormState>();
  bool showFullAddress = false;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ApplicationColours.whiteColor,
        appBar: PreferredSize(
          preferredSize: const Size(double.infinity, 245),
          child: AppBar(
            toolbarHeight: 245,
            titleSpacing: 15,
            leadingWidth: double.infinity,
            automaticallyImplyLeading: false,
            shape: const OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(25),
                bottomLeft: Radius.circular(25),
              ),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 13),
                  child: BackBtn.backButton(context),
                ),
                Container(
                  decoration: BoxDecoration(
                      color: ApplicationColours.whiteColor,
                      borderRadius: BorderRadius.circular(9)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 15, right: 25),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  widget.args['restaurantName'],
                                  style: const TextStyle(
                                    color: ApplicationColours.darkColor,
                                    fontSize: 16,
                                    fontFamily:
                                        ApplicationFont.manropeFontFamily,
                                    fontWeight: FontWeight.w700,
                                    height: 2,
                                  ),
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 2),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      CircleAvatar(
                                        backgroundColor:
                                            ApplicationColours.mainColor,
                                        radius: 6,
                                        child: const Icon(
                                          Icons.star,
                                          color: ApplicationColours.whiteColor,
                                          size: 8,
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 4,
                                      ),
                                      Text(
                                        widget.args['ratting'],
                                        style: const TextStyle(
                                          color: Color(0xFF616161),
                                          fontSize: 12,
                                          fontFamily:
                                              ApplicationFont.manropeFontFamily,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: showFullAddress ? 250 : 250,
                                  child: Text(
                                    widget.args['address'],
                                    style: const TextStyle(
                                      color: Color(0xFF3A3A3A),
                                      fontSize: 10,
                                      fontFamily:
                                          ApplicationFont.manropeFontFamily,
                                      fontWeight: FontWeight.w300,
                                    ),
                                    maxLines: showFullAddress ? 2 : 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                          ],
                        ),
                      ),
                      const Divider(),
                      Row(
                        children: [
                          const SizedBox(
                            width: 15,
                          ),
                          Image.asset(
                            'assets/home_page/Group 1428.png',
                            height: 35,
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                widget.args['restaurantName'],
                                style: const TextStyle(
                                  color: Color(0xFF3A3A3A),
                                  fontSize: 12,
                                  fontFamily: ApplicationFont.manropeFontFamily,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              11.ph,
                              Row(
                                children: [
                                  SizedBox(
                                    width: showFullAddress ? 250 : 250,
                                    child: Text(
                                      widget.args['delivery_address'],
                                      style: const TextStyle(
                                        color: Color(0xFF3A3A3A),
                                        fontSize: 12,
                                        fontFamily:
                                            ApplicationFont.manropeFontFamily,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      maxLines: showFullAddress ? 2 : 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {},
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                          top: 5, left: 5),
                                      child: ImageIcon(
                                        const AssetImage(
                                            'assets/home_page/Frame 174.png'),
                                        size: 8,
                                        color: ApplicationColours.mainColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          )
                        ],
                      ),
                      const Divider(),
                      8.ph,
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              'assets/home_page/delivery boy.png',
                              height: 13.78,
                              width: 16.09,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: widget.args['kms'],
                                    style: const TextStyle(
                                      color: Color(0xFF3A3A3A),
                                      fontSize: 10,
                                      fontFamily:
                                          ApplicationFont.manropeFontFamily,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const TextSpan(
                                    text: ' | Free Delivery',
                                    style: TextStyle(
                                      color: Color(0xFF3A3A3A),
                                      fontSize: 10,
                                      fontFamily:
                                          ApplicationFont.manropeFontFamily,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      11.ph
                    ],
                  ),
                ),
              ],
            ),
            backgroundColor: ApplicationColours.mainColor,
            elevation: 0,
          ),
        ),
        body: SingleChildScrollView(
          child: Form(
            key: _key,
            child: Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Text(
                        'Catering Details',
                        style: TextStyle(
                          color: ApplicationColours.darkColor,
                          fontSize: 14,
                          fontFamily: ApplicationFont.manropeFontFamily,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      12.ph,
                      TextFormField(
                        controller: name,
                        keyboardType: TextInputType.text,
                        textCapitalization: TextCapitalization.sentences,
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.allow(
                              RegExp(r'^[a-zA-Z-,]+(\s{0,1}[a-zA-Z-, ])*$')),
                        ],
                        decoration: const InputDecoration(
                          hintText: 'Name*',
                          hintStyle: TextStyle(
                            color: Color(0xFF3A3A3A),
                            fontSize: 12,
                            fontFamily: ApplicationFont.manropeFontFamily,
                            fontWeight: FontWeight.w400,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(5),
                            ),
                          ),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Catering Details Name is Empty";
                          }
                          return null;
                        },
                      ),
                      15.ph,
                      TextFormField(
                        controller: phone,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                          FilteringTextInputFormatter.deny(RegExp('^0+')),
                          FilteringTextInputFormatter.deny(RegExp('^1+')),
                          FilteringTextInputFormatter.deny(RegExp('^2+')),
                          FilteringTextInputFormatter.deny(RegExp('^3+')),
                          FilteringTextInputFormatter.deny(RegExp('^4+')),
                          FilteringTextInputFormatter.deny(RegExp('^5+')),
                          LengthLimitingTextInputFormatter(10),
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: const InputDecoration(
                          hintText: 'Phone Number*',
                          hintStyle: TextStyle(
                            color: Color(0xFF3A3A3A),
                            fontSize: 12,
                            fontFamily: ApplicationFont.manropeFontFamily,
                            fontWeight: FontWeight.w400,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5))),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Catering Details Phone is Empty";
                          }
                          return null;
                        },
                      ),
                      15.ph,
                      TextFormField(
                        controller: address,
                        decoration: const InputDecoration(
                            hintText: 'Address*',
                            hintStyle: TextStyle(
                              color: Color(0xFF3A3A3A),
                              fontSize: 12,
                              fontFamily: ApplicationFont.manropeFontFamily,
                              fontWeight: FontWeight.w400,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(5)))),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Catering Details Pin Code is Empty";
                          }
                          return null;
                        },
                      ),
                      15.ph,
                      TextFormField(
                        controller: typeOfFunction,
                        decoration: const InputDecoration(
                            hintText: 'Type of Function*',
                            hintStyle: TextStyle(
                              color: Color(0xFF3A3A3A),
                              fontSize: 12,
                              fontFamily: ApplicationFont.manropeFontFamily,
                              fontWeight: FontWeight.w400,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(5)))),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Catering Details Type of Function is Empty";
                          }
                          return null;
                        },
                      ),
                      15.ph,
                      TextFormField(
                        controller: noOfPacksNeeded,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                            hintText: 'No of Packs Needed*',
                            hintStyle: TextStyle(
                              color: Color(0xFF3A3A3A),
                              fontSize: 12,
                              fontFamily: ApplicationFont.manropeFontFamily,
                              fontWeight: FontWeight.w400,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(5)))),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Catering Details No of Packs Needed is Empty";
                          }
                          return null;
                        },
                      ),
                      15.ph,
                      TextFormField(
                        controller: addSomeMore,
                        maxLines: 3,
                        decoration: const InputDecoration(
                            hintText: 'Add some more instructions*',
                            hintStyle: TextStyle(
                              color: Color(0xFF3A3A3A),
                              fontSize: 12,
                              fontFamily: ApplicationFont.manropeFontFamily,
                              fontWeight: FontWeight.w400,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(5)))),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Catering Details Add some more is Empty";
                          }
                          return null;
                        },
                      ),
                      15.ph,
                      BlocConsumer<CateringRequestCubit, CateringRequestSate>(
                        listener: (context, state) {
                          if (state is CateringRequestError) {
                            FlutterToast.show(context, state.error);
                          }
                          if (state is CateringRequestFound) {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const Congratulations()));

                            print("Hello Boss");
                          }
                        },
                        builder: (context, state) {
                          if (state is CateringRequestLoading) {
                            return MaterialButton(
                                elevation: 0,
                                onPressed: () {},
                                color: ApplicationColours.mainColor,
                                minWidth: double.infinity,
                                height: 43,
                                shape: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5),
                                  borderSide: BorderSide.none,
                                ),
                                child: const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: ThemeSpinner(
                                    color: ApplicationColours.whiteColor,
                                  ),
                                ));
                          } else {
                            return MaterialButton(
                              elevation: 0,
                              onPressed: () {
                                if (_key.currentState!.validate()) {
                                  final bloc =
                                      BlocProvider.of<CateringRequestCubit>(
                                          context);
                                  bloc.cateringRequests(
                                      mobile: phone.text,
                                      name: name.text,
                                      address: address.text,
                                      // pinCode: pinCode.text,
                                      typeFunction: typeOfFunction.text,
                                      packs: noOfPacksNeeded.text,
                                      instructions: addSomeMore.text,
                                      restaurantsId:
                                          widget.args['restaurantsId']);
                                  phone.clear();
                                  name.clear();
                                  address.clear();
                                  pinCode.clear();
                                  typeOfFunction.clear();
                                  noOfPacksNeeded.clear();
                                  addSomeMore.clear();
                                }
                              },
                              color: ApplicationColours.mainColor,
                              minWidth: double.infinity,
                              height: 43,
                              shape: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5),
                                borderSide: BorderSide.none,
                              ),
                              child: const Text(
                                'SUBMIT',
                                style: TextStyle(
                                  color: ApplicationColours.whiteColor,
                                  fontSize: 16,
                                  fontFamily: ApplicationFont.manropeFontFamily,
                                  fontWeight: FontWeight.w700,
                                ),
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
        ),
      ),
    );
  }
}
