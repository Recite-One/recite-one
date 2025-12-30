import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/route/route.dart';

import '../../../core/const/api_urls.dart';
import '../../../core/const/app_colors.dart';
import '../../../core/helper/shared_preferences_helper.dart';
import '../../../core/services/network_caller.dart';

class GetCertificateController extends GetxController {
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  final prefs = SharedPreferencesHelper();

  String? fcmToken;
  RxBool isLoading = false.obs;

  Future<void> sendCertificate() async {
    if (isLoading.value) return;
    isLoading.value = true;

    Get.dialog(
      Center(child: SpinKitCircle(size: 70, color: AppColors.primaryColor)),
      barrierDismissible: false,
    );

    Map<String, dynamic> body = {
      "email": emailController.text,
      "fullName": nameController.text,
    };

    var url = ApiUrls.sendCertificate;
    log("..................body   ${body} ");

    try {
      var response = await NetworkCaller().postRequest(body: body, url: url);

      if (response.isSuccess) {
        if (Get.isDialogOpen == true) Get.back();

        log("......xxxx.....${response.data}.......}");

        EasyLoading.instance
          ..loadingStyle = EasyLoadingStyle.custom
          ..indicatorColor = Colors.white
          ..maskType = EasyLoadingMaskType.none
          ..toastPosition = EasyLoadingToastPosition.bottom
          ..textColor = Colors.white
          ..fontSize = 18.0
          ..backgroundColor = AppColors.green;

        EasyLoading.showSuccess(
          "لقد أكملت الشهادة بنجاح",
          duration: const Duration(seconds: 2),
        );
        Get.offAllNamed(AppRoutes.navBarScreen);
      } else {
        EasyLoading.showError(
          "يرجى إدخال عنوان بريد إلكتروني صالح",
          duration: const Duration(seconds: 2),
        );


        log(".......................................");
      }
    } catch (e) {
      log("..................${e.toString()}");
      if (Get.isDialogOpen == true) Get.back();
    } finally {
      if (Get.isDialogOpen == true) Get.back();
      isLoading.value = false;
    }
  }

  Future<void> blockUser(String blockUnBlock) async {
    if (isLoading.value) return;
    isLoading.value = true;

    Get.dialog(
      Center(child: SpinKitCircle(size: 70, color: AppColors.primaryColor)),
      barrierDismissible: false,
    );

    Map<String, dynamic> body = {"data": blockUnBlock};

    var url = ApiUrls.blockUnblockUser;

    try {
      var response = await NetworkCaller().postRequest(body: body, url: url);

      if (response.isSuccess) {
        if (Get.isDialogOpen == true) Get.back();

        log(".....blockUnblockUser......${response.data}.......}");

        // EasyLoading.showSuccess(
        //   "مبروك! شهادتك جاهزة",
        //   duration: const Duration(seconds: 2),
        // );
      } else {
        EasyLoading.showError(
          "يرجى إدخال عنوان بريد إلكتروني صالح",
          duration: const Duration(seconds: 2),
        );




        log(".......................................");
      }
    } catch (e) {
      log("..................${e.toString()}");
      if (Get.isDialogOpen == true) Get.back();
    } finally {
      if (Get.isDialogOpen == true) Get.back();
      isLoading.value = false;
    }
  }
}
