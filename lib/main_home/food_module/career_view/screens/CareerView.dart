// ignore_for_file: unused_local_variable

import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/career_view/logic/FileUploadCubit/cubit/testuploadfile_cubit.dart';
import 'package:willcartfood/main_home/food_module/career_view/screens/career_view_widget.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';

import '../logic/CategoriesCubit/CareerView_cubit.dart';

class CareerViewScreen extends StatefulWidget {
  final String args;
  const CareerViewScreen({Key? key, required this.args}) : super(key: key);

  @override
  State<CareerViewScreen> createState() => _CareerViewScreenState();
}

class _CareerViewScreenState extends State<CareerViewScreen> {
  var access;
  final authPref = AuthenticationTokenSharedPref();

  // late FileUploadCubit fileUploadCubit;

  @override
  void initState() {
    super.initState();
//     Future.delayed(const Duration(milliseconds: 500), () {
// // Here you can write your code

//       setState(() {
//         String? access = SharedPreferencesData.getAccessToken().toString();
//       });

//     });
  }

  Future<void> didChangeDependencies() async {
    String? access = await authPref.getAccessToken();
    super.didChangeDependencies();
    print(access);
  }

  Future<void> showPermanentMediaDeniedHandlerDialog(
      BuildContext context) async {
    await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog.adaptive(
        content: Text(
          "Permission has been permanently denied. Please open the app info settings to grant the necessary permission.",
        ),
        actions: [
          OutlinedButton(
            onPressed: () {
              // Close the dialog
              Navigator.pop(context, true);
            },
            child: const Text(
              "Cancel",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.red,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<File?> pickDocument() async {
    bool showErrorToast = true;
    try {
      final status = await Permission.storage.request();
      if (status.isPermanentlyDenied) {
        await showPermanentMediaDeniedHandlerDialog(context);
        showErrorToast = false;
      }
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      final androidSdkVersion = androidInfo.version.sdkInt;

      //from sdk 33 storage permission is not required
      if (androidSdkVersion >= 33 || status.isGranted) {
        final pickedRawDoc = await FilePicker.platform.pickFiles(
            type: FileType.custom, allowedExtensions: ['pdf', 'doc', 'docx']);
        if (pickedRawDoc == null) {
          return null;
        } else {
          //Handle the file
          return File(pickedRawDoc.files.first.path!);
        }
      } else {
        await Permission.storage.request();
      }
    } catch (e) {
      if (showErrorToast) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
          ),
        );
      }

      return null;
    }
    return null;
  }

  void getImagePath(String job_id) async {
    final pickedFile = await pickDocument();
    if (pickedFile != null) {
      showDialog(
          useSafeArea: true,
          context: context,
          builder: (context) => StatefulBuilder(
                  builder: (BuildContext context, StateSetter myState) {
                return ShowDialogWidget(
                  okFunction: () {
                    Navigator.pop(context);
                    print("Ok function");
                    context
                        .read<TestuploadfileCubit>()
                        .submitFile(File(pickedFile.path), job_id);
                  },
                  cancelFunction: () {
                    Navigator.pop(context);
                  },
                );
              }));
    } else {
      if (kDebugMode) {
        print('no image found');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size(double.infinity, 60),
        child: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          title: Row(
            children: [
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: const Color(0xffECECEC),
                      borderRadius: BorderRadius.circular(6)),
                  margin:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  height: 30,
                  width: 30,
                  child: const Icon(
                    Icons.chevron_left,
                    color: ApplicationColours.darkColor,
                  ),
                ),
              ),
              const Text('Career View',
                  style: TextStyle(
                      fontSize: 16, color: ApplicationColours.blackColor)),
            ],
          ),
          backgroundColor: ApplicationColours.backColor,
          shape: const OutlineInputBorder(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
              borderSide: BorderSide.none),
        ),
      ),
      body: BlocProvider<CareerViewCubit>(
        create: (context) => CareerViewCubit(widget.args),
        child: BlocBuilder<CareerViewCubit, CareerViewState>(
          builder: (context, state) {
            if (state is CareerViewLoadedState) {
              return Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      'Location',
                      // state.careerView.data.restaurantsName,
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 14,
                          color: ApplicationColours.mainColor,
                        ),
                        const SizedBox(
                          width: 3,
                        ),
                        Text(
                          state.careerView.data.location,
                          style: const TextStyle(
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Role',
                          style: TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          state.careerView.data.title,
                          style: const TextStyle(
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Experience',
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            state.careerView.data.exp,
                            style: const TextStyle(
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Vacancy',
                          style: TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          state.careerView.data.vacancy,
                          style: const TextStyle(
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Salary',
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            state.careerView.data.salary,
                            style: const TextStyle(
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(),
                    const Text(
                      'Skills',
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(
                      height: 6,
                    ),
                    Text(
                      state.careerView.data.skills,
                      style: const TextStyle(
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(
                      height: 14,
                    ),
                    const Text(
                      'Description',
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(
                      height: 6,
                    ),
                    Text(
                      state.careerView.data.description,
                      style: const TextStyle(
                        fontSize: 12,
                      ),
                    ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 25),
                      child: MaterialButton(
                        onPressed: () {
                          showModalBottomSheet(
                              shape: const OutlineInputBorder(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(20),
                                    topRight: Radius.circular(20),
                                  ),
                                  borderSide: BorderSide.none),
                              context: context,
                              builder: (context) => BlocListener<
                                      TestuploadfileCubit, TestuploadfileState>(
                                    listener: (context, fileState) {
                                      if (fileState.isSuccess == true) {
                                        final response =
                                            fileState.fileUploadModel;
                                        if (response != null) {
                                          print(response.errorCode);
                                          if (response.errorCode == "valid") {
                                            Navigator.pop(context);
                                            buttomSheet();
                                          } else {
                                            Fluttertoast.showToast(
                                                msg:
                                                    "${response.message.toString()}",
                                                // backgroundColor: appthemeColor,
                                                fontSize: 12,
                                                gravity: ToastGravity.BOTTOM,
                                                textColor: Colors.white);
                                          }
                                        }
                                      }
                                    },
                                    child: UploadCVWidget(
                                        onTapped: () {
                                          getImagePath(
                                            state.careerView.data.id,
                                          );
                                          // uploadDocument(
                                          //   state.careerView.data.id,
                                          // );
                                        },
                                        status: true),
                                  ));
                        },
                        color: ApplicationColours.mainColor,
                        minWidth: double.infinity,
                        height: 45,
                        shape: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(9),
                            borderSide: BorderSide.none),
                        child: const Text(
                          'Apply Now',
                          style:
                              TextStyle(color: ApplicationColours.whiteColor),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            } else {
              return Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    buildSimmer1(height: 19, width: 121),
                    const SizedBox(
                      height: 5,
                    ),
                    buildSimmer1(height: 14, width: 89),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        buildSimmer1(height: 16, width: 100),
                        buildSimmer1(height: 16, width: 103),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          buildSimmer1(height: 16, width: 26),
                          buildSimmer1(height: 16, width: 26),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        buildSimmer1(height: 16, width: 36),
                        buildSimmer1(height: 16, width: 52),
                      ],
                    ),
                    const Divider(),
                    buildSimmer1(height: 16, width: 30),
                    const SizedBox(
                      height: 6,
                    ),
                    buildSimmer1(height: 56, width: double.infinity),
                    const SizedBox(
                      height: 14,
                    ),
                    buildSimmer1(height: 16, width: 67),
                    const SizedBox(
                      height: 6,
                    ),
                    buildSimmer1(height: 56, width: double.infinity),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 25),
                      child: buildSimmer1(height: 45, width: double.infinity),
                    ),
                  ],
                ),
              );
            }
          },
        ),
      ),
    );
  }

  void buttomSheet() {
    showModalBottomSheet(
      shape: const OutlineInputBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          borderSide: BorderSide.none),
      context: context,
      builder: (context) => InkWell(
        onTap: () {},
        child: SizedBox(
            // height: MediaQuery.sizeOf(context).height * 0.50,
            width: 275,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    child: Image.asset(
                      'assets/home_page/Uploaded.png',
                      width: 192,
                      height: 167.82,
                    ),
                  ),
                  Text(
                    'Successfully Uploaded',
                    style: TextStyle(
                        color: ApplicationColours.mainColor,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                    child: Text(
                        'Willcart will inform you as soon as possible as they receive any application',
                        style: TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w500),
                        textAlign: TextAlign.center),
                  ),
                  MaterialButton(
                    onPressed: () {
                      Navigator.pop(context);

                      Navigator.pop(context);
                    },
                    color: ApplicationColours.mainColor,
                    shape: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    minWidth: double.maxFinite,
                    child: const Text(
                      'Submit',
                      style: TextStyle(
                          fontSize: 16, color: ApplicationColours.whiteColor),
                    ),
                  ),
                ],
              ),
            )),
      ),
    );
  }
}
