import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';

import '../../../../core/const/api_urls.dart';
import '../../../../core/const/app_colors.dart';
import '../../../../core/route/route.dart';
import '../../../../core/services/network_caller.dart';

class SelectRoleController extends GetxController {
  List<String> title = ["Casual", "Regular", "Serious", "Intense"];
  List<String> schedule = [
    "5 min/day",
    "10 min/day",
    "15 min/day",
    "20 min/day",
  ];
  List<String> icons = [IconsPath.beginner, IconsPath.french, IconsPath.french];

  var selectedIndex = (-1).obs;
  var selectedIndexSetStudy = (-1).obs;
  RxString selectedRole = ''.obs;
  RxBool notification = false.obs;

  RxBool isBeginnerOrFrench = false.obs;
  RxBool isBeginnerOrFrenchF = false.obs;
  RxBool isNotification = false.obs;
  RxBool isCheckLock = false.obs;
  RxBool isSetStudy = false.obs;

  var progress = 0.00.obs;
  var progressE = 0.0.obs;

  final PageController pageController = PageController();
  final RxInt currentPage = 0.obs;

  @override
  void onInit() {
    super.onInit();
    pageController.addListener(() {
      currentPage.value = pageController.page?.round() ?? 0;
    });
  }

  void nextPage() {
    if (currentPage.value < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      setUserStatus();
    }
  }

  void backPage() {
    if (currentPage.value > 0) {
      pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      Get.back();
    }
  }

  Future<void> setUserStatus() async {
    Get.dialog(
      Center(child: SpinKitCircle(size: 70, color: AppColors.primaryColor)),
      barrierDismissible: false,
    );

    Map<String, dynamic> body = {
      "dailyGoal": selectedIndexSetStudy.value,
      "lavel": selectedRole.value.toString(),
      "daailyGoalNotification": notification.value,
    };

    log("........345345.............${body.toString()}..............");

    var url = ApiUrls.setGoal;

    try {
      var response = await NetworkCaller().putRequest(body: body, url: url);

      if (response.isSuccess) {
        if (Get.isDialogOpen == true) Get.back();

        EasyLoading.instance
          ..loadingStyle = EasyLoadingStyle.custom
          ..indicatorColor = Colors.white
          ..maskType = EasyLoadingMaskType.none
          ..toastPosition = EasyLoadingToastPosition.bottom
          ..textColor = Colors.white
          ..fontSize =
              18.0 //  increase font size
          ..backgroundColor = AppColors.green;

        EasyLoading.showSuccess(
          "تم التسجيل بنجاح",
          duration: const Duration(seconds: 1),
        );

        Get.toNamed(AppRoutes.signInScreen);
      } else {
        log("........ertye.............${response.message}..............");
        EasyLoading.instance
          ..loadingStyle = EasyLoadingStyle.custom
          ..indicatorColor = Colors.white
          ..maskType = EasyLoadingMaskType.none
          ..toastPosition = EasyLoadingToastPosition.bottom
          ..textColor = Colors.white
          ..fontSize =
              18.0 // ✅ increase font size
          ..backgroundColor = AppColors.red;

        EasyLoading.showError(
          ".لم يتم التسجيل بنجاح، حاول مرة أخرى",
          duration: const Duration(seconds: 1),
        );
      }
    } catch (e) {
      if (Get.isDialogOpen == true) Get.back();
      Get.snackbar(
        "",
        "",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      if (Get.isDialogOpen == true) Get.back();
    }
  }
}
