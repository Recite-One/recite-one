import 'dart:developer';
import 'package:flutter/material.dart';

import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/api_urls.dart';
import 'package:najwa_brighach/core/const/token_key.dart';
import 'package:najwa_brighach/core/route/route.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/helper/shared_preferences_helper.dart';

import '../../../core/services/network_caller.dart';
import '../../../core/utils/validators/app_validators.dart';
import '../screen/reset_password_screen.dart';

class ResetPasswordController extends GetxController {
  TextEditingController newPassController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();
  final prefs = SharedPreferencesHelper();
  RxString successValue = "".obs;

  var isNewPasswordHidden = true.obs;
  var isConPasswordHidden = true.obs;

  // Reactive variable to hold new password validation error message
  RxnString newPasswordError = RxnString();
  RxnString conPasswordError = RxnString();

  void toggleNewPasswordVisibility() {
    isNewPasswordHidden.value = !isNewPasswordHidden.value;
  }

  void toggleConPasswordVisibility() {
    isConPasswordHidden.value = !isConPasswordHidden.value;
  }

  void validateNewPassword(String value) {
    final error = AppValidator.validatePassword(value);
    newPasswordError.value = error;
  }

  void validateConPassword(String value) {
    final error = AppValidator.validatePassword(value);
    conPasswordError.value = error;
  }

  @override
  void onClose() {
    newPassController.dispose();
    confirmPassController.dispose();
    super.onClose();
  }

  String? fcmToken;
  RxBool isLoading = false.obs;

  Future<void> resetPassword() async {
    if (isLoading.value) return;
    isLoading.value = true;

    await fetchFCMToken();

    // Show loading spinner
    Get.dialog(
      Center(child: SpinKitCircle(size: 70, color: AppColors.primaryColor)),
      barrierDismissible: false,
    );

    final token = prefs.getString(TokenKey.accessToken);

    final email = prefs.getString(TokenKey.email);
    Map<String, String> body = {
      'email': email ?? "",
      'password': confirmPassController.text,
      'token': token ?? "",
    };
    log("body  .......${body}");

    var url = ApiUrls.setNewPassword;

    try {
      var response = await NetworkCaller().postRequest(body: body, url: url);
      var data = response.data;
      var message = data["message"];
      log("message  .......${response.data}");

      if (response.isSuccess) {
        if (Get.isDialogOpen == true) Get.back();
        log("message  .......${response.data}");

        EasyLoading.instance
          ..loadingStyle = EasyLoadingStyle.custom
          ..indicatorColor = Colors.white
          ..maskType = EasyLoadingMaskType.none
          ..toastPosition = EasyLoadingToastPosition.bottom
          ..textColor = Colors.white
          ..fontSize = 24.0
          ..backgroundColor = AppColors.green;
        EasyLoading.showSuccess("تمّت إعادة تعيين كلمة المرور بنجاح", duration: const Duration(seconds: 2));



        Get.offAllNamed(AppRoutes.signInScreen);
      } else {
        if (Get.isDialogOpen == true) Get.back(); // Close loading
        EasyLoading.showError(message, duration: const Duration(seconds: 2));
      }
    } catch (e) {
      if (Get.isDialogOpen == true) Get.back(); // Close loading
      Get.snackbar(
        "Error",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      // Don't close dialogs here! This was closing your CustomAlertDialog immediately.
      isLoading.value = false;
    }
  }

  fetchFCMToken() async {
    log("FCM Token:............................. $fcmToken");
  }
}
