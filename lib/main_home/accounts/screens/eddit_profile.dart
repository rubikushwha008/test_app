import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/authentication/screens/sign_up_screen.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/featch_profile_data_cubit.dart';
import 'package:willcartfood/main_home/accounts/logic/cubit/profile_image_upload_cubit.dart';
import 'package:willcartfood/main_home/food_module/common_food/Widgets/network_image.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/phone_number_widget.dart';
import 'package:willcartfood/widgets/theme_elevated_button.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

class EditProfileScreen extends StatefulWidget {
  final String userName;
  final String phoneNumber;
  final String emailAddress;

  const EditProfileScreen(
      {super.key,
      required this.userName,
      required this.phoneNumber,
      required this.emailAddress});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final fullnameController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final emailController = TextEditingController();
  final referCodeController = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  late ProfileImageUploadCubit imagecubit;

  @override
  void dispose() {
    super.dispose();

    phoneNumberController.dispose();
    fullnameController.dispose();
    referCodeController.dispose();
    emailController.dispose();
  }

  preDispose() {
    context
        .read<FeatchProfileDataCubit>()
        .featchProfileDataNew(showLoading: false);
  }

  @override
  void initState() {
    fullnameController.text = widget.userName;
    phoneNumberController.text = widget.phoneNumber;
    emailController.text = widget.emailAddress;
    imagecubit = ProfileImageUploadCubit();
    super.initState();
  }

  void _editUserUser() {
    context.read<FeatchProfileDataCubit>().updateProfile(
        fullnameController.text,
        phoneNumberController.text,
        emailController.text);
  }

  @override
  Widget build(BuildContext context) {
    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () async {
        preDispose();
        Navigator.pop(context);
        return true;
      },
      child: Scaffold(
        backgroundColor: ApplicationColours.whiteColor,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: Padding(
            padding: const EdgeInsets.all(5.0),
            child: InkWell(
              onTap: () {
                preDispose();
                Navigator.pop(context);
              },
              child: Container(
                decoration: BoxDecoration(
                    color: const Color(0xffECECEC),
                    borderRadius: BorderRadius.circular(6)),
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                height: 30,
                width: 30,
                child: const Icon(
                  Icons.chevron_left,
                  color: ApplicationColours.blackColor,
                ),
              ),
            ),
          ),
          titleSpacing: 0,
          backgroundColor: ApplicationColours.whiteColor,
          elevation: 0,
          title: CommonProximaNovaTextWidget(
            text: 'Edit Profile',
            color: ApplicationColours.headingColor,
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
        ),
        body: BlocProvider(
          create: (context) => imagecubit,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Form(
              key: formkey,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
                    BlocBuilder<FeatchProfileDataCubit, FeatchProfileDataState>(
                      builder: (context, featchProfileDataState) {
                        if (featchProfileDataState.dataLoading) {
                          return ThemeSpinner(
                              color: ApplicationColours.lightGrey);
                        } else if (featchProfileDataState.error != null) {
                          return Container(
                              margin: const EdgeInsets.only(right: 10),
                              height: 100,
                              width: 100,
                              decoration: const BoxDecoration(
                                color: Colors.black,
                                shape: BoxShape.circle,
                              ),
                              child: const Center(
                                  child: CommonProximaNovaTextWidget(
                                text: 'G',
                                color: ApplicationColours.whiteColor,
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              )));
                        } else {
                          final profileData =
                              featchProfileDataState.profileDataModel;

                          String formattedName = '';
                          if (profileData.customerName.isNotEmpty) {
                            final nameParts =
                                profileData.customerName.split(' ');
                            if (nameParts.length == 1) {
                              // If only one word, take the first letter
                              formattedName = nameParts[0][0].toUpperCase();
                            } else {
                              // If multiple words, take the first letter of each word
                              formattedName = nameParts
                                  .map((part) => part[0].toUpperCase())
                                  .join('');
                            }
                            // Take only the first two characters
                            if (formattedName.length > 1) {
                              formattedName = formattedName.substring(0, 2);
                            }
                          }

                          return Stack(
                            children: [
                              BlocBuilder<ProfileImageUploadCubit, File?>(
                                builder: (context, imageState) {
                                  return imageState != null
                                      ? Container(
                                          margin:
                                              const EdgeInsets.only(right: 10),
                                          height: 100,
                                          width: 100,
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                          ),
                                          child: ClipRRect(
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(50)),
                                            child: SizedBox(
                                                width: double.infinity,
                                                height: 100,
                                                child: ClipRRect(
                                                  child: Image.file(
                                                    imageState,
                                                    fit: BoxFit.cover,
                                                  ),
                                                )),
                                          ),
                                        )
                                      : Container(
                                          margin:
                                              const EdgeInsets.only(right: 10),
                                          height: 100,
                                          width: 100,
                                          decoration: BoxDecoration(
                                            color: featchProfileDataState
                                                        .profileDataModel
                                                        .image !=
                                                    ''
                                                ? Colors.transparent
                                                : Colors.black,
                                            shape: BoxShape.circle,
                                          ),
                                          child: Center(
                                            child: featchProfileDataState
                                                        .profileDataModel
                                                        .image !=
                                                    ''
                                                ? ClipRRect(
                                                    borderRadius:
                                                        const BorderRadius.all(
                                                            Radius.circular(
                                                                50)),
                                                    child: NetworkImageWidget(
                                                        height: 100,
                                                        width: 100,
                                                        image:
                                                            featchProfileDataState
                                                                .profileDataModel
                                                                .image,
                                                        fit: BoxFit.cover),
                                                  )
                                                : CommonProximaNovaTextWidget(
                                                    text: formattedName,
                                                    color: ApplicationColours
                                                        .whiteColor,
                                                    fontSize: 30,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                          ),
                                        );
                                },
                              ),
                              Positioned(
                                bottom: 0,
                                right: 15,
                                child: GestureDetector(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return BlocBuilder<
                                            ProfileImageUploadCubit, File?>(
                                          bloc: imagecubit,
                                          builder: (context, imageState) {
                                            return AlertDialog(
                                              title: const Text(
                                                  'Choose an option'),
                                              content: Row(
                                                children: <Widget>[
                                                  Expanded(
                                                    child: ElevatedButton(
                                                      onPressed: () {
                                                        imagecubit
                                                            .pickImageFromCamera();
                                                        Navigator.pop(context);
                                                      },
                                                      child:
                                                          const Text('Camera'),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Expanded(
                                                    child: ElevatedButton(
                                                      onPressed: () {
                                                        imagecubit
                                                            .pickImageFromGallery();
                                                        Navigator.pop(context);
                                                      },
                                                      child:
                                                          const Text('Gallery'),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: ApplicationColours.mainColor,
                                    ),
                                    child: Image.asset(
                                        'assets/food_restaurant/edit_icon.png'),
                                    width: 24,
                                    height: 24,
                                  ),
                                ),
                              ),
                            ],
                          );
                        }
                      },
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    CommonTextFieldAuthentication(
                      keyboardPopType: TextInputType.name,
                      controller: fullnameController,
                      hintText: 'Enter your name',
                      textInputAction: TextInputAction.next,
                      isPassword: false,
                      isObscureText: false,
                      typeOfRed: const <TextInputFormatter>[
                        // FilteringTextInputFormatter.deny(RegExp("[ ]")),
                      ],
                      validator: (value) {
                        if (value!.trim().isEmpty) {
                          return "Enter Full Name";
                        } else {
                          return null;
                        }
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CommonTextFieldAuthentication(
                      controller: phoneNumberController,
                      hintText: 'Phone Number',
                      textInputAction: TextInputAction.next,
                      isPassword: false,
                      isObscureText: false,
                      typeOfRed: [
                        LengthLimitingTextInputFormatter(10),
                        FilteringTextInputFormatter.allow(
                          RegExp(r'[0-9]'),
                        ),
                        FilteringTextInputFormatter.deny(
                          RegExp(r'^0+'), //users can't type 0 at 1st position
                        ),
                      ],
                      keyboardPopType: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Enter Phone Number";
                        } else if (value.trim().isEmpty) {
                          return "Phone Number field required";
                        } else if (value.length < 10) {
                          return "Phone Number must be 10 digit";
                        } else {
                          return null;
                        }
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CommonTextFieldAuthentication(
                      // enabled: widget.profileModel.email.isEmpty,
                      keyboardPopType: TextInputType.emailAddress,
                      controller: emailController,
                      textCapitalization: TextCapitalization.none,
                      hintText: 'Enter your email',
                      isPassword: false,
                      isObscureText: false,
                      typeOfRed: <TextInputFormatter>[
                        FilteringTextInputFormatter.deny(RegExp("[ ]")),
                      ],

                      validator: (value) {
                        String pattern =
                            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+";
                        RegExp regex = RegExp(pattern);
                        if (value == null || value.isEmpty) {
                          return "Enter Email ID";
                        } else if (!regex.hasMatch(value)) {
                          return 'Enter a valid email address';
                        } else if (value.trim().isEmpty) {
                          return "Invalid Email ID";
                        } else {
                          return null;
                        }
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    BlocConsumer<FeatchProfileDataCubit,
                        FeatchProfileDataState>(
                      listener: (context, updateProfilestate) {
                        if (updateProfilestate.isProfileUpdated == true) {
                          Navigator.pop(context);
                        }
                      },
                      builder: (context, updateProfilestate) {
                        return ThemeElevatedButton(
                          key: const Key("Update"),
                          buttonName: "Save Details",
                          backgroundColor: ApplicationColours.mainColor,
                          textFontSize: 16,
                          showLoadingSpinner: updateProfilestate.updateLoading,
                          onPressed: () {
                            FocusScope.of(context).unfocus();

                            if (!updateProfilestate.updateLoading &&
                                formkey.currentState!.validate()) {
                              _editUserUser();
                            }
                          },
                        );
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    GestureDetector(
                        onTap: () {
                          showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const CommonProximaNovaTextWidget(
                                        text:
                                            'Are you sure you want to delete account?',
                                        fontSize: 14,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      5.ph,
                                      RichText(
                                        text: const TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'Note: ',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.red,
                                                fontSize: 12,
                                                fontFamily:
                                                    'ProximaNova', // If you're using a custom font
                                              ),
                                            ),
                                            TextSpan(
                                              text:
                                                  'Deleting your account will permanently remove all your personal data and usage history from our app. This includes your account details, any money added to your wallet, saved addresses, order history.',
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 12,
                                                fontFamily: 'ProximaNova',
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const CommonProximaNovaTextWidget(
                                        text:
                                            'If you have any remaining balance or active orders, we recommend resolving them before proceeding with account deletion.',
                                        color: Colors.red,
                                        fontSize: 12,
                                      ),
                                      const SizedBox(
                                        height: 14,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          TextButton(
                                              style: TextButton.styleFrom(
                                                shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5)),
                                                backgroundColor: Colors.grey,
                                                minimumSize: const Size(50, 30),
                                              ),
                                              onPressed: () {
                                                Navigator.pop(context);
                                              },
                                              child: const Text(
                                                "Cancel",
                                                style: TextStyle(
                                                  color: ApplicationColours
                                                      .whiteColor,
                                                  fontSize: 14,
                                                  fontFamily: ApplicationFont
                                                      .manropeFontFamily,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              )),
                                          const SizedBox(
                                            width: 50,
                                          ),
                                          BlocBuilder<FeatchProfileDataCubit,
                                              FeatchProfileDataState>(
                                            builder: (context, state) {
                                              return TextButton(
                                                  style: TextButton.styleFrom(
                                                    shape:
                                                        RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        5)),
                                                    backgroundColor:
                                                        ApplicationColours
                                                            .mainColor,
                                                    minimumSize:
                                                        const Size(90, 35),
                                                  ),
                                                  onPressed: state.deleteLoading
                                                      ? () {}
                                                      : () async {
                                                          Navigator.of(context)
                                                              .popUntil((route) =>
                                                                  route
                                                                      .isFirst);
                                                          context
                                                              .read<
                                                                  FeatchProfileDataCubit>()
                                                              .deleteAccount();
                                                          Navigator.of(context).push(
                                                              MaterialPageRoute(
                                                                  builder:
                                                                      (context) =>
                                                                          SignUpScreen()));
                                                          // GoRouter.of(context)
                                                          //     .pushNamed(
                                                          //         SignUpScreen
                                                          //             .routeName);
                                                        },
                                                  child: state.deleteLoading
                                                      ? const Text(
                                                          "Wait..",
                                                          style: TextStyle(
                                                            color:
                                                                ApplicationColours
                                                                    .whiteColor,
                                                            fontSize: 14,
                                                            fontFamily:
                                                                ApplicationFont
                                                                    .manropeFontFamily,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                        )
                                                      : const Text(
                                                          "Confirm",
                                                          style: TextStyle(
                                                            color:
                                                                ApplicationColours
                                                                    .whiteColor,
                                                            fontSize: 14,
                                                            fontFamily:
                                                                ApplicationFont
                                                                    .manropeFontFamily,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                        ));
                                            },
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                );
                              });
                        },
                        child: const CommonProximaNovaTextWidget(
                          text: 'Delete Your Account',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: ApplicationColours.orangeColor,
                        ))
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
