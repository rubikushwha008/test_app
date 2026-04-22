import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/widgets/text_field_validator.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';
import 'package:willcartfood/widgets/theme_text_field.dart';

import '../../../../utility/constant/application_colours.dart';
import '../cubit/location_by_prediction_cubit.dart';
import '../cubit/select_ride_address_cubit.dart';

class SearchTextField extends StatefulWidget {
  final String? hint;
  final FocusNode? focusNode;
  final bool dataLoading;
  final void Function(String)? onQuery;
  final int waitingMilliSeconds;
  final TextEditingController controller;
  // final void Function()? onAddButton;
  // final void Function()? onRemoveButton;
  const SearchTextField({
    super.key,
    this.hint,
    this.focusNode,
    this.waitingMilliSeconds = 500,
    this.dataLoading = false,
    this.onQuery,
    required this.controller,
    // this.onAddButton,
    // this.onRemoveButton
  });

  @override
  State<SearchTextField> createState() => _SearchTextFieldState();
}

class _SearchTextFieldState extends State<SearchTextField> {
  // TextEditingController searchController = TextEditingController();

  Timer? timer;

  // @override
  // void dispose() {
  //   super.dispose();
  //   widget.controller.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(builder: (context, textFieldState) {
      return ThemeTextFormField(
        focusNode: widget.focusNode,
        controller: widget.controller,
        keyboardType: TextInputType.text,
        fillColor: Colors.white,
        hint: widget.hint != null ? widget.hint! : null,
        hintStyle: const TextStyle(
          fontSize: 12,
          fontFamily: ApplicationFont.proximaNovaFontFamily,
        ),
        borderRadius: 9.0,
        prefixIcon: null,
        activeBorderStyle: widget.hint != 'Enter Pickup Location'
            ? const OutlineInputBorder(
                borderSide: BorderSide(color: Colors.white))
            : const OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xffE8E8E8))),
        deActiveBorderStyle: widget.hint != 'Enter Pickup Location'
            ? const OutlineInputBorder(
                borderSide: BorderSide(color: Colors.white))
            : const OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xffE8E8E8))),
        suffixIcon: widget.dataLoading && widget.focusNode!.hasFocus
            ? const SizedBox(
                width: 20,
                child: ThemeSpinner(
                  size: 25,
                  width: 20,
                  height: 20,
                ),
              )
            : widget.controller.text.trim().isNotEmpty
                ? IconButton(
                    onPressed: widget.controller.text.trim().isEmpty
                        ? null
                        : () {
                            print("datata");
                            widget.controller.clear();
                            context
                                .read<SelectRideAddressCubit>()
                                .emptyTextFormField(widget.hint);
                            if (widget.onQuery != null) {
                              FocusScope.of(context).unfocus();
                              widget.onQuery!.call("");
                            }
                            context
                                .read<LocationByPredictionCubit>()
                                .emptySuggestion();
                          },
                    icon: const Icon(Icons.cancel),
                  )
                : widget.hint == 'Enter Pickup Location'
                    ? IconButton(
                        onPressed: () {
                          context.read<SelectRideAddressCubit>().getLocation();
                        },
                        icon: const Icon(
                          Icons.my_location,
                          color: Colors.black,
                          size: 17,
                        ),
                      )
                    : const SizedBox.shrink(),
        onChanged: (value) {
          if (value.isEmpty) {
            if (timer != null && timer!.isActive) {
              timer!.cancel();
            }
            if (widget.onQuery != null) {
              widget.onQuery!.call(value);
            }
          } else {
            if (timer != null && timer!.isActive) {
              timer!.cancel();
            }
            timer =
                Timer(Duration(milliseconds: widget.waitingMilliSeconds), () {
              // Call method here after defined milliseconds of no activity in the text field
              if (widget.onQuery != null) {
                widget.onQuery!.call(value);
              }
            });
          }
          textFieldState(() {});
        },
        validator: (text) => TextFieldValidator.standardValidator(text),
      );
    });
  }
}
