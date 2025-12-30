import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';

import '../../../../core/const/api_urls.dart';
import '../../../../core/const/app_colors.dart';
import '../../../../core/const/token_key.dart';
import '../../../../core/helper/shared_preferences_helper.dart';
import '../../../../core/route/route.dart';
import '../../../../core/services/network_caller.dart';

class ChangePasswordController extends GetxController {
  TextEditingController oldPassController = TextEditingController();
  TextEditingController newPassController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();
  var isNewPasswordHidden = true.obs;

  void toggleNewPasswordVisibility() {
    isNewPasswordHidden.value = !isNewPasswordHidden.value;
  }

  var isConPasswordHidden = true.obs;

  void toggleConPasswordVisibility() {
    isConPasswordHidden.value = !isConPasswordHidden.value;
  }

  var isOldPasswordHidden = true.obs;

  void toggleOldPasswordVisibility() {
    isOldPasswordHidden.value = !isOldPasswordHidden.value;
  }

  final prefs = SharedPreferencesHelper();

  String? fcmToken;
  RxBool isLoading = false.obs;

  Future<void> changePassword() async {
    if (isLoading.value) return;
    isLoading.value = true;

    await fetchFCMToken();
    Get.dialog(
      Center(child: SpinKitCircle(size: 70, color: AppColors.primaryColor)),
      barrierDismissible: false,
    );

    Map<String, String> body = {
      'oldPassword': oldPassController.text,
      'newPassword': newPassController.text,
    };

    var url = ApiUrls.changePassword;

    try {
      var response = await NetworkCaller().postRequest(url: url, body: body);

      if (response.isSuccess) {
        final message = response.message;
        log("check $message");
        if (Get.isDialogOpen == true) Get.back();

        EasyLoading.showSuccess(
          "تم تغيير كلمة المرور بنجاح",
          duration: const Duration(seconds: 2),
        );
        clearController();
        Get.back();
      } else {
        final message = response.message;

        if (message == "Password incorrect!") {
          EasyLoading.showError(
            "كلمة المرور القديمة غير صحيحة، يرجى المحاولة مرة أخرى.\u200E",
            duration: const Duration(seconds: 2),
          );
        } else {
          prefs.remove(TokenKey.accessToken);
          prefs.remove(TokenKey.login);

          Get.offAllNamed(AppRoutes.signInScreen);
          log("check $message");
        }
      }
    } catch (e) {
      if (Get.isDialogOpen == true) Get.back();
      Get.snackbar(
        "$e} حدث خطأ ما. يُرجى المحاولة مرة أخرى.",
        "",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      if (Get.isDialogOpen == true) Get.back();
      isLoading.value = false;
    }
  }

  fetchFCMToken() async {
    log("FCM Token:............................. $fcmToken");
  }

  void clearController() {
    oldPassController.clear();
    newPassController.clear();
    confirmPassController.clear();
  }
}
