import 'package:event_list_task/core/constants/app_string.dart';

mixin Validation {
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return AppString.emptyFieldError;
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return AppString.emailValidationError;
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AppString.emptyFieldError;
    }
    if (value.length < 6) {
      return AppString.passwordValidationError;
    }
    return null;
  }

  String? validateConfirmPassword(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return AppString.emptyFieldError;
    }
    if (value != password) {
      return AppString.confirmPasswordValidationError;
    }
    return null;
  }
}
