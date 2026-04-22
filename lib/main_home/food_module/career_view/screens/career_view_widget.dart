import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/career_view/logic/FileUploadCubit/cubit/testuploadfile_cubit.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/dotted_border.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

class UploadCVWidget extends StatelessWidget {
  final Function() onTapped;
  final bool status;
  const UploadCVWidget(
      {super.key, required this.onTapped, required this.status});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        //height: 330,
        // width: 275,
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Text(
                    'Upload Your CV',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: ApplicationColours.mainColor),
                  ),
                  const Spacer(),
                  InkWell(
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
                          size: 16,
                        ),
                      ),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
              const Divider(),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                    'Upload your CV or Resume to apply Job vacancy in this application',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                    textAlign: TextAlign.center),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: SizedBox(
                  height: 127,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      const SizedBox(
                        height: 127,
                        width: double.infinity,
                        child: DashedRect(
                          color: ApplicationColours.darkColor,
                          strokeWidth: 2.0,
                          gap: 3.0,
                        ),
                      ),
                      InkWell(
                        onTap: onTapped,
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                'assets/home_page/uploadIcon.png',
                                height: 28,
                                width: 32.67,
                              ),
                              const SizedBox(
                                width: 8,
                              ),
                              const Text(
                                'Upload your file',
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: RichText(
                    text: const TextSpan(children: [
                  TextSpan(
                      text: "Note : ",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.red)),
                  TextSpan(
                      text: "Please upload the file below 50KB",
                      style: TextStyle(color: Colors.red))
                ])),
              ),
              const SizedBox(
                height: 10,
              ),
              BlocBuilder<TestuploadfileCubit, TestuploadfileState>(
                builder: (context, fileUploadState) {
                  return fileUploadState.dataLoading
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text("Loading",
                                style: TextStyle(
                                    color: ApplicationColours.mainColor)),
                            const SizedBox(width: 10),
                            SizedBox(
                              height: 20,
                              width: 20,
                              child: ThemeSpinner(
                                color: ApplicationColours.mainColor,
                              ),
                            )
                          ],
                        )
                      : Container();
                },
              ),
            ],
          ),
        ));
  }
}

class ShowDialogWidget extends StatelessWidget {
  final Function() okFunction;
  final Function() cancelFunction;
  const ShowDialogWidget(
      {super.key, required this.okFunction, required this.cancelFunction});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
        title: const Text(
          "Are you sure you want to upload the file?",
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
          ),
        ),
        actions: [
          TextButton(
            onPressed: okFunction,
            child: const Text(
              "Yes",
              style: TextStyle(
                color: Colors.green,
                fontSize: 18,
              ),
            ),
          ),
          TextButton(
              onPressed: cancelFunction,
              child: const Text(
                "No",
                style: TextStyle(
                  color: Colors.green,
                  fontSize: 18,
                ),
              ))
        ]);
  }
}
