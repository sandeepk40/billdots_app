import 'package:get/get.dart';

class InputValidator {
  static String? validateEmail(String? value, var controller) {
    if (value == null || value.trim().isEmpty) {
      controller.emailErrorbool = true;
      controller.emailError = "Please enter email.";
      controller.updateController();
      return " ";
    } else if (!GetUtils.isEmail(value.trim())) {
      controller.emailErrorbool = true;
      controller.emailError = "Please enter a valid email.";
      controller.updateController();
      return " ";
    } else {
      controller.emailError = null;
      controller.emailErrorbool = false;
      controller.updateController();
      return null;
    }
  }

  static String? validatePassword(String? value, var controller) {
    final passwordRegex = RegExp(
        r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$');

    if (value == null || value.trim().isEmpty) {
      controller.passwordErrorbool = true;
      controller.passwordError = "Please enter password.";
      controller.updateController();
      return "";
    } else if (!passwordRegex.hasMatch(value)) {
      controller.passwordErrorbool = true;
      controller.passwordError =
          "Password must be at least 8 characters long, contain at least 1 uppercase, 1 lowercase, 1 number, and 1 special character.";
      controller.updateController();
      return '';
    } else {
      controller.passwordError = null;
      controller.passwordErrorbool = false;
      controller.updateController();
      return null;
    }
  }

  static String? validateConfirmPassword(String? value, var controller) {
    if (value == null || value.trim().isEmpty) {
      controller.confirmPasswordErrorbool = true;
      controller.confirmPasswordError = "Please confirm password.";
      controller.updateController();
      return " ";
    } else if (value.trim() != controller.passwordController.text.trim()) {
      controller.confirmPasswordErrorbool = true;
      controller.confirmPasswordError =
          "The password you entered doesn’t match.";
      controller.updateController();
      return " ";
    } else {
      controller.confirmPasswordError = null;
      controller.confirmPasswordErrorbool = false;
      controller.updateController();
      return null;
    }
  }

  static String? validateEmptyTextField(String? value, String name) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter $name.";
    } else {
      return null;
    }
  }
}
