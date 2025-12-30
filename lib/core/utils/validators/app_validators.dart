import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';


class AppValidator {
  AppValidator._();

  static String? validateEmail(String? value) {
    EasyLoading.instance
      ..loadingStyle = EasyLoadingStyle.custom
      ..indicatorColor = Colors.white
      ..maskType = EasyLoadingMaskType.none
      ..toastPosition = EasyLoadingToastPosition.bottom
      ..textColor = Colors.white
      ..fontSize = 18.0 // ✅ increase font size

      ..backgroundColor = Colors.red;

    if (value == null || value.isEmpty) {
      EasyLoading.showError(
        '.البريد الإلكتروني مطلوب',
        duration: const Duration(seconds: 2),
      );




      return '.البريد الإلكتروني مطلوب';
    }

    // Regular expression for email validation
    final emailRegExp = RegExp(r'^[\w\-.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegExp.hasMatch(value)) {
      EasyLoading.showError(
        '.البريد الإلكتروني غير صالح',
        duration: const Duration(seconds: 2),
      );

      return '.البريد الإلكتروني غير صالح';
    }

    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      EasyLoading.showError(
        '.كلمة المرور مطلوبة' ,
        duration: const Duration(seconds: 2),
      );
      return '.كلمة المرور مطلوبة';
    }

    // Check for minimum password length
    if (value.length < 6) {
      EasyLoading.instance
        ..loadingStyle = EasyLoadingStyle.custom
        ..indicatorColor = Colors.white
        ..maskType = EasyLoadingMaskType.none
        ..toastPosition = EasyLoadingToastPosition.bottom
        ..textColor = Colors.white
        ..backgroundColor = Colors.red
        ..fontSize = 16;

// Show RTL toast
      EasyLoading.showToast(
        'كلمة المرور يجب ألا تقل عن 6 . ',
        duration: const Duration(seconds: 2),
        toastPosition: EasyLoadingToastPosition.bottom,
        dismissOnTap: true,

      );
      return  ' كلمة المرور يجب ألا تقل عن 6 .';
    }
    // Check for uppercase letters
    //     if (!value.contains(RegExp(r'[A-Z]'))) {
    //       return 'Password must contain at least one uppercase letter.';
    //     }

    // // Check for numbers
    //     if (!value.contains(RegExp(r'[0-9]'))) {
    //       return 'Password must contain at least one number.';
    //     }

    // // Check for special characters
    //     if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
    //       return 'Password must contain at least one special character.';
    //     }
    return null;
  }

  static String? validatePasswordLogin(String? value) {
    if (value == null || value.isEmpty) {
      EasyLoading.instance
        ..loadingStyle = EasyLoadingStyle.custom
        ..indicatorColor = Colors.white
        ..maskType = EasyLoadingMaskType.none
        ..toastPosition = EasyLoadingToastPosition.center
        ..textColor = Colors.white
        ..backgroundColor = Colors.red
        ..fontSize = 16;


        EasyLoading.showError(
          '.كلمة المرور مطلوبة' ,
          duration: const Duration(seconds: 2),
        );
        return '.كلمة المرور مطلوبة';

    }



    if (value.length < 6) {


// Show RTL toast
      EasyLoading.showToast(
        'كلمة المرور يجب ألا تقل عن 6 أحرف',
        duration: const Duration(seconds: 2),
        toastPosition: EasyLoadingToastPosition.center,
        dismissOnTap: true,

      );
      return  ' كلمة المرور يجب ألا تقل عن 6';
    }




    return null;
  }

  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required.';
    }

    // Regular expression for phone number validation (assuming a 10-digit US phone number format)
    final phoneRegExp = RegExp(r'^\d{10}$');

    if (!phoneRegExp.hasMatch(value)) {
      return 'Invalid phone number format (10 digits required).';
    }

    return null;
  }

  static String? validateField(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required.';
    }

    return null;
  }
}
