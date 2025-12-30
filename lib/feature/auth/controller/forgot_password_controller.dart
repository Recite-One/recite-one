import 'dart:developer';
import '../../../core/const/app_colors.dart';
import 'package:flutter/material.dart';

import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/api_urls.dart';

import '../../../core/const/token_key.dart';
import '../../../core/helper/shared_preferences_helper.dart';
import '../../../core/route/route.dart';
import '../../../core/services/network_caller.dart';

class ForgotPasswordController extends GetxController {
  TextEditingController emailController = TextEditingController();

  String? fcmToken;
  RxBool isLoading = false.obs;
  final prefs = SharedPreferencesHelper();

  Future<void> sendOtp() async {
    if (isLoading.value) return;
    isLoading.value = true;

    // await fetchFCMToken();
    // Show loading spinner
    Get.dialog(
      Center(child: SpinKitCircle(size: 70, color: AppColors.primaryColor)),
      barrierDismissible: false,
    );

    Map<String, String> body = {'email': emailController.text};

    var url = ApiUrls.resetPasswordUrl;

    log("..................${emailController.text}");

    try {
      var response = await NetworkCaller().postRequest(body: body, url: url);

      var data = response.data;
      var message = data["message"];

      if (response.isSuccess) {
        if (Get.isDialogOpen == true) Get.back(); // Ensure dialog is closed
        EasyLoading.instance
          ..loadingStyle = EasyLoadingStyle.custom
          ..indicatorColor = Colors.white
          ..maskType = EasyLoadingMaskType.none
          ..toastPosition = EasyLoadingToastPosition.bottom
          ..textColor = Colors.white
          ..fontSize = 18.0
          ..backgroundColor = AppColors.green;
        EasyLoading.showSuccess("تمّ إرسال رمز جديد", duration: const Duration(seconds: 2));

        await prefs.setString(TokenKey.email, emailController.text);


        log("message.........${response.data}..........");

        Get.toNamed(AppRoutes.varifyCodeScreen);
      } else {
        EasyLoading.showError(message, duration: const Duration(seconds: 2));
      }
    } catch (e) {
      if (Get.isDialogOpen == true) Get.back();
      Get.snackbar(
        "حدث خطأ ما. يُرجى المحاولة مرة أخرى",
        "",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      if (Get.isDialogOpen == true) Get.back(); // Safety close
      isLoading.value = false; // Reset loading
    }
  }

  fetchFCMToken() async {
    log("FCM Token:............................. $fcmToken");
  }
}

