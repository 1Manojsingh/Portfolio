import 'package:flutter/material.dart';

class AppUtils {
  static bool emailValidation(String value) {
    final validEmail =
        RegExp(r"^([a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})$");
    return validEmail.hasMatch(value);
  }

  static void unfocusAll(BuildContext context) {
    FocusScopeNode currentFocus = FocusScope.of(context);
    if (!currentFocus.hasPrimaryFocus) {
      currentFocus.unfocus();
    }
  }


}
