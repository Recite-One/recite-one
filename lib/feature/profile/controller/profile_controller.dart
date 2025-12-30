import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/api_urls.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/services/network_caller.dart';
import '../model/answers_response.dart';
import '../model/get_compleated.dart';
import '../model/get_profile_data.dart';

class ProfileController extends GetxController {
  var selectedIndex = 2.obs;

  void select(int index) {
    selectedIndex.value = index;
  }

  var userModel = Rxn<GetProfileDate>();
  var getCompletedData = Rxn<ChapterAnswerResponse>();
  Rxn<AnswersResponse> answersResponse = Rxn<AnswersResponse>();

  RxDouble progress = 0.0.obs;

  RxBool isProfileLoading = false.obs;
  RxBool isCompletedLoading = false.obs;

  String? fcmToken;

  void updateProgress(double value) {
    progress.value = value;
  }

  /// Fetch profile data
  Future<void> getProfileData() async {
    if (isProfileLoading.value) return;
    isProfileLoading.value = true;

    var url = ApiUrls.getProfile;

    try {
      var response = await NetworkCaller().getRequest(url);

      if (response.isSuccess) {
        userModel.value = GetProfileDate.fromJson(response.data);

        log(".................prifile data ${response.data}");
      } else {
        EasyLoading.instance
          ..loadingStyle = EasyLoadingStyle.custom
          ..indicatorColor = Colors.white
          ..maskType = EasyLoadingMaskType.none
          ..toastPosition = EasyLoadingToastPosition.bottom
          ..textColor = Colors.white
          ..fontSize = 18.0
          ..backgroundColor = AppColors.red;
        log(".............................profile....................");
        EasyLoading.showError("…يرجى محاولة تسجيل الدخول مرة أخرى");
      }
    } catch (e) {
      EasyLoading.instance
        ..loadingStyle = EasyLoadingStyle.custom
        ..indicatorColor = Colors.white
        ..maskType = EasyLoadingMaskType.none
        ..toastPosition = EasyLoadingToastPosition.bottom
        ..textColor = Colors.white
        ..fontSize =
            18.0 // ✅ increase font size
        ..backgroundColor = AppColors.red;
      Get.snackbar(
        "",
        "…يرجى محاولة تسجيل الدخول مرة أخرى",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      isProfileLoading.value = false;
    }
  }

  /// Fetch completed chapters
  Future<void> getCompleted() async {
    if (isCompletedLoading.value) return;
    isCompletedLoading.value = true;

    var url = ApiUrls.getCompleted;

    try {
      var response = await NetworkCaller().getRequest(url);

      if (response.isSuccess) {
        log("Completed data:,.................. ${response.data}}");
        getCompletedData.value = ChapterAnswerResponse.fromJson(response.data);

        log(
          "Completed data: ${getCompletedData.value?.data.completedChaptersCount}}",
        );
      } else {
        log(
          "Completed data:,......gggggggg.......getCompleted()..... ${response.data}}",
        );
        EasyLoading.instance
          ..loadingStyle = EasyLoadingStyle.custom
          ..indicatorColor = Colors.white
          ..maskType = EasyLoadingMaskType.none
          ..toastPosition = EasyLoadingToastPosition.bottom
          ..textColor = Colors.white
          ..fontSize =
              18.0 // ✅ increase font size
          ..backgroundColor = AppColors.red;
        EasyLoading.showError("…يرجى محاولة تسجيل الدخول مرة أخرى");
      }
    } catch (e) {
      EasyLoading.instance
        ..loadingStyle = EasyLoadingStyle.custom
        ..indicatorColor = Colors.white
        ..maskType = EasyLoadingMaskType.none
        ..toastPosition = EasyLoadingToastPosition.bottom
        ..textColor = Colors.white
        ..fontSize =
            18.0 // ✅ increase font size
        ..backgroundColor = AppColors.red;
      Get.snackbar(
        "",
        "…يرجى محاولة تسجيل الدخول مرة أخرى",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      isCompletedLoading.value = false;
    }
  }

  Future<void> getAnswered() async {
    var url = ApiUrls.getAnswered;

    try {
      var response = await NetworkCaller().getRequest(url);

      if (response.isSuccess) {
        answersResponse.value = AnswersResponse.fromJson(response.data);

        log(
          "Completed data:.......gggg........... ${answersResponse.value?.data.correctAnswer}}.............",
        );
      } else {
        EasyLoading.instance
          ..loadingStyle = EasyLoadingStyle.custom
          ..indicatorColor = Colors.white
          ..maskType = EasyLoadingMaskType.none
          ..toastPosition = EasyLoadingToastPosition.bottom
          ..textColor = Colors.white
          ..fontSize =
              18.0 // ✅ increase font size
          ..backgroundColor = AppColors.red;
        EasyLoading.showError("…يرجى محاولة تسجيل الدخول مرة أخرى");
      }
    } catch (e) {
      EasyLoading.instance
        ..loadingStyle = EasyLoadingStyle.custom
        ..indicatorColor = Colors.white
        ..maskType = EasyLoadingMaskType.none
        ..toastPosition = EasyLoadingToastPosition.bottom
        ..textColor = Colors.white
        ..fontSize =
            18.0 // ✅ increase font size
        ..backgroundColor = AppColors.red;
      Get.snackbar(
        "",
        "…يرجى محاولة تسجيل الدخول مرة أخرى",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      isCompletedLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    getCompleted();
    getProfileData();
    getAnswered();
  }
}
