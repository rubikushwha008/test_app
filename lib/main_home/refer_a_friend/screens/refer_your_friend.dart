import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';

import '../logic/bloc/referrals_data_bloc.dart';
import '../models/referral_data_model.dart';

class ReferYourFriend extends StatefulWidget {
  const ReferYourFriend({super.key});

  @override
  State<ReferYourFriend> createState() => _ReferYourFriendState();
}

class _ReferYourFriendState extends State<ReferYourFriend> {
  final authPref = AuthenticationTokenSharedPref();
  @override
  initState() {
    // TODO: implement initState
    super.initState();
    context.read<ReferralsDataBloc>().add(
        ReferralsFetching(accessToken: authPref.getAccessToken().toString()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: Colors.transparent,
        backgroundColor: ApplicationColours.mainColor,
        elevation: 0,
        titleSpacing: 4,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.black,
              size: 16,
            ),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30)),
                  color: ApplicationColours.mainColor,
                ),
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const CommonProximaNovaTextWidget(
                        text: 'Refer your friends',
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Colors.white),
                    const CommonProximaNovaTextWidget(
                        text: 'and Earn',
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Colors.white),
                    const SizedBox(
                      height: 10,
                    ),
                    Image.asset(
                      "assets/images/Gift box.png",
                      height: 100,
                    ),
                    10.ph,
                    BlocBuilder<ReferralsDataBloc, ReferralsDataState>(
                      builder: (context, state) {
                        if (state is ReferralsDataInitial) {
                          return const CircularProgressIndicator(
                              color: Colors.white);
                        }
                        if (state is ReferralsLoadedState) {
                          ReferralsDataModel referralData =
                              state.referralsModel;
                          return Column(
                            children: [
                              CommonProximaNovaTextWidget(
                                text: "₹ ${referralData.data.referralAmount}",
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w600,
                              ),

                              10.ph,
                              // Text(referralData.data.image.toString()),
                              Center(
                                child: Container(
                                  height: 60,
                                  width: 260,
                                  color: Colors.transparent,
                                  child: DottedBorder(
                                    borderType: BorderType.RRect,
                                    radius: const Radius.circular(10),
                                    dashPattern: const [5, 5],
                                    color: Colors.white,
                                    strokeWidth: 2,
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                          left: 8, right: 8),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              const CommonProximaNovaTextWidget(
                                                text: "Your Referral Code",
                                                color: Colors.white,
                                                fontSize: 8,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              RichText(
                                                textAlign: TextAlign.center,
                                                text: TextSpan(children: [
                                                  TextSpan(
                                                    text: referralData
                                                        .data.referralCode,
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 20,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                  WidgetSpan(
                                                      child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            left: 8.0),
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        Clipboard.setData(
                                                            ClipboardData(
                                                                text: referralData
                                                                    .data
                                                                    .referralCode));

                                                        Fluttertoast.showToast(
                                                            msg: 'Code Copied');
                                                      },
                                                      child: const Icon(
                                                        Icons.copy,
                                                        color: Colors.white,
                                                        size: 20,
                                                      ),
                                                    ),
                                                  ))
                                                ]),
                                              ),
                                            ],
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 5, horizontal: 0),
                                            child: ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: Colors.white,
                                              ),
                                              onPressed: () {
                                                shareimage(
                                                  referralData
                                                      .data.referralCode,
                                                  referralData.data.description,
                                                  referralData.data.image,
                                                );
                                              },
                                              child:
                                                  CommonProximaNovaTextWidget(
                                                text: "Refer",
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                                color: ApplicationColours
                                                    .mainColor,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              15.ph,
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15.0),
                                child: CommonProximaNovaTextWidget(
                                    text: referralData.data.description,
                                    textAlign: TextAlign.center,
                                    fontSize: 14,
                                    color: Colors.white),
                              ),
                              15.ph,
                            ],
                          );
                        }
                        return const CircularProgressIndicator(
                            color: Colors.white);
                      },
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(left: 10.0, top: 16),
              child: CommonProximaNovaTextWidget(
                text: "Your Referals",
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              child: BlocBuilder<ReferralsDataBloc, ReferralsDataState>(
                builder: (context, state) {
                  if (state is ReferralsDataInitial) {
                    return const Center(
                        child: CircularProgressIndicator(color: Colors.white));
                  }
                  if (state is ReferralsLoadedState) {
                    ReferralsDataModel referralData = state.referralsModel;
                    print("REff ${referralData.data.referallsResults.length}");
                    return referralData.data.referallsResults.isEmpty
                        ? Center(
                            child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Center(
                                child: Image.asset(
                                  'assets/images/no_referrals.png',
                                  width: 190,
                                  height: 240,
                                ),
                              ),
                              20.ph,
                              const CommonProximaNovaTextWidget(
                                text: 'No Referrals Yet',
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              )
                            ],
                          ))
                        : ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount:
                                referralData.data.referallsResults.length,
                            itemBuilder: (context, index) {
                              return getOrderFromItem(
                                  referralData.data.referallsResults[index]);
                            });
                  }
                  return const CircularProgressIndicator();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget getOrderFromItem(ReferallsResult data) {
    return ListTile(
        shape: Border(bottom: BorderSide(color: Colors.grey.shade300)),
        title: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonProximaNovaTextWidget(
                text: "${data.customerName}",
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: ApplicationColours.headingColor),
            5.ph,
            CommonProximaNovaTextWidget(
              text: data.comment,
              maxLines: 4,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
            5.ph,
          ],
        ),
        subtitle: CommonProximaNovaTextWidget(text: data.createdAt),
        trailing: Text(
          "${data.type}",
          style: TextStyle(color: ApplicationColours.greenColor),
        ));
  }

  shareimage(referCode, description, url) async {
    var documentDirectory = await getApplicationDocumentsDirectory();
    print(documentDirectory.path);
    var response = await http.get(Uri.parse(
        // '$hostName/uploads/834a4d5018b1257c3bd1f08c84db86e4.png'
        'https://willcart.in//admin_assets/images/login-image.png')); // <--2
    documentDirectory = await getApplicationDocumentsDirectory();
    var firstPath = "${documentDirectory.path}/assets/images";
    print("Description $description");
    var filePathAndName =
        '${documentDirectory.path}/assets/images/Gift box.png';
    //to the device to show that it's coming from the internet
    await Directory(firstPath).create(recursive: true); // <-- 1
    File file2 = File(filePathAndName); // <-- 2
    file2.writeAsBytesSync(response.bodyBytes);

    print(referCode);
    print(filePathAndName);
    // await Share.shareFiles([filePathAndName], text: description);
    await Share.shareXFiles([XFile(filePathAndName)], text: description);

    // setState(() {
    //   isLoading = false;
    // });
  }
}
