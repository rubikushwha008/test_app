// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:willcartfood/widgets/text_field_validator.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';
import 'package:willcartfood/widgets/theme_text_field.dart';

class SearchTextField extends StatefulWidget {
  final String? hint;
  final FocusNode? focusNode;
  final bool dataLoading;
  final void Function(String)? onQuery;
  final int waitingMilliSeconds;
  const SearchTextField({
    super.key,
    this.hint,
    this.focusNode,
    this.waitingMilliSeconds = 500,
    this.dataLoading = false,
    this.onQuery,
  });

  @override
  State<SearchTextField> createState() => _SearchTextFieldState();
}

class _SearchTextFieldState extends State<SearchTextField> {
  TextEditingController searchController = TextEditingController();

  Timer? timer;

  @override
  void dispose() {
    super.dispose();
    searchController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(builder: (context, textFieldState) {
      return ThemeTextFormField(
        focusNode: widget.focusNode,
        controller: searchController,
        keyboardType: TextInputType.text,
        fillColor: const Color.fromRGBO(249, 249, 249, 1),
        hint: widget.hint != null ? (widget.hint!) : null,
        hintStyle: const TextStyle(fontSize: 15),
        prefixIcon: const Icon(
          Icons.search,
          color: Color.fromRGBO(193, 193, 194, 1),
        ),
        suffixIcon: widget.dataLoading
            ? const SizedBox(
                width: 20,
                child: ThemeSpinner(size: 25),
              )
            : IconButton(
                onPressed: searchController.text.trim().isEmpty
                    ? null
                    : () {
                        searchController.clear();
                        if (widget.onQuery != null) {
                          FocusScope.of(context).unfocus();
                          widget.onQuery!.call("");
                        }
                      },
                icon: const Icon(Icons.cancel),
              ),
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
