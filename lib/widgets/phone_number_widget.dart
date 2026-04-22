import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';

class PhoneNumberBoxWidget extends StatelessWidget {
  final TextEditingController controller;
  const PhoneNumberBoxWidget({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: const Key("VerifyPhoneTextField"),
      controller: controller,
      autofillHints: const [
        AutofillHints.telephoneNumberLocalSuffix,
      ],
      keyboardType: TextInputType.phone,
      inputFormatters: [
        LengthLimitingTextInputFormatter(10),
        FilteringTextInputFormatter.allow(
          RegExp(r'[0-9]'),
        ),
        FilteringTextInputFormatter.deny(
          RegExp(r'^0+'), //users can't type 0 at 1st position
        ),
        FilteringTextInputFormatter.digitsOnly,
      ],
      decoration: const InputDecoration(
        hintText: "Phone Number",
        contentPadding: EdgeInsets.symmetric(horizontal: 10),
        focusedBorder: UnderlineInputBorder(
          // Remove underline color
          borderSide: BorderSide(color: Colors.black12),
        ),
        enabledBorder: UnderlineInputBorder(
          // Remove underline color
          borderSide: BorderSide(color: Colors.black12),
        ),
      ),
    );
  }
}

class CommonTextFieldAuthentication extends StatelessWidget {
  final TextInputType keyboardPopType;
  final TextEditingController controller;
  final String hintText;
  final bool isPassword;
  final bool isObscureText;
  final VoidCallback? isSuffixPressed;
  final List<TextInputFormatter>? typeOfRed;
  final ValueChanged? onChangeVal;
  final bool? isErrorText;
  final String? isErrorTextString;
  final int? maxLines;
  final bool? enabled;
  final bool readOnly;
  final TextCapitalization textCapitalization;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;

  const CommonTextFieldAuthentication({
    Key? key,
    required this.controller,
    required this.hintText,
    required this.isPassword,
    this.isSuffixPressed,
    required this.isObscureText,
    required this.typeOfRed,
    this.onChangeVal,
    this.isErrorText,
    this.isErrorTextString,
    this.maxLines,
    required this.keyboardPopType,
    this.validator,
    this.enabled,
    this.readOnly = false,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.words,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      enabled: enabled,
      readOnly: readOnly,
      keyboardType: keyboardPopType,
      controller: controller,
      obscureText: isObscureText ? true : false,
      textInputAction: textInputAction ?? TextInputAction.done,
      cursorColor: ApplicationColours.blackColor,
      inputFormatters: typeOfRed,
      textCapitalization: textCapitalization,
      style: const TextStyle(
          fontSize: 15, fontWeight: FontWeight.w400, color: Colors.black),
      cursorWidth: 1,
      validator: validator,
      decoration: InputDecoration(
        isDense: true,
        hintText: hintText,
        hintStyle: TextStyle(
            color: ApplicationColours.subTitleBlackColor, fontSize: 12),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: BorderSide(
                width: 1, color: ApplicationColours.subTitleBlackColor)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: BorderSide(
                width: 1, color: ApplicationColours.subTitleBlackColor)),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: BorderSide(
                width: 1, color: ApplicationColours.subTitleBlackColor)),

        //     // contentPadding: EdgeInsets.only(top: 0, bottom: 0, left: 5),

        fillColor: Colors.white,
        suffixIcon: IconTheme(
          data: const IconThemeData(),
          child: isPassword
              ? IconButton(
                  onPressed: isSuffixPressed,
                  icon: Icon(
                    isObscureText
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: ApplicationColours.subTitleBlackColor,
                    size: 20,
                  ),
                )
              : const SizedBox.shrink(),
        ),
        errorText: isErrorText == null
            ? null
            : isErrorText!
                ? isErrorTextString
                : null,
        filled: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18.0,
        ),
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: ApplicationColours.subTitleBlackColor, width: 1),
            borderRadius: BorderRadius.circular(5)),

        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: BorderSide(
                width: 1, color: ApplicationColours.subTitleBlackColor)),
      ),
      onChanged: onChangeVal,
    );
  }
}
