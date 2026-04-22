import 'package:willcartfood/widgets/text_field_regx.dart';

class TextFieldValidator {
  static String? emailValidator(String? value) {
    RegExp regex = RegExp(TextFieldValidatorRegx.email);
    RegExp comRegex = RegExp(r'\.com$');

    if (value == null || value.isEmpty) {
      return "Field can't be empty";
    } else if (!comRegex.hasMatch(value)) {
      return 'Email address should end with .com';
    } else if (!regex.hasMatch(value)) {
      return 'Enter a valid email address';
    } else if (value.trim().isEmpty) {
      return "Invalid entry";
    } else {
      return null;
    }
  }

  static String? passwordValidator(String? value, {String? matcher}) {
    if (value == null || value.isEmpty) {
      return "Field can't be empty";
    } else if (matcher != null && value != matcher) {
      // check matcher to confirm password
      return "Password doesn't match";
    } else if (value.length < 8) {
      // Password length check
      return 'Password must be at least 8 characters long';
    }

    // Uppercase letter check
    if (!RegExp(r'(?=.*[A-Z])').hasMatch(value)) {
      return 'Password must contain at least one uppercase letter';
    }

    // Lowercase letter check
    if (!RegExp(r'(?=.*[a-z])').hasMatch(value)) {
      return 'Password must contain at least one lowercase letter';
    }

    // Digit check
    if (!RegExp(r'(?=.*\d)').hasMatch(value)) {
      return 'Password must contain at least one digit';
    }

    // Password is valid
    return null;
  }

  static String? phoneNumberValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Phone number field required";
    } else if (value.trim().isEmpty) {
      return "Invalid entry";
    } else if (value.length < 10) {
      return "Phone number must be 10 digit";
    } else {
      return null;
    }
  }

  static String? standardValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Field can't be empty";
    } else if (value.trim().isEmpty) {
      return "Invalid entry";
    } else {
      return null;
    }
  }
}
