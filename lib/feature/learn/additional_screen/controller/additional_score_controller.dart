import 'dart:developer';

import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import '../../../../core/const/api_urls.dart';
import '../../../../core/const/app_colors.dart';
import '../../../../core/const/token_key.dart';
import '../../../../core/helper/shared_preferences_helper.dart';
import '../../../../core/route/route.dart';
import '../../../../core/services/network_caller.dart';

class AdditionalScoreController extends GetxController {
  final String lessonId;
  final prefs = SharedPreferencesHelper();

  RxString myScore = "".obs;
  RxString star = "".obs;
  RxBool isCheck = true.obs;

  AdditionalScoreController(this.lessonId);

  Future<void> getScoreAndPercentageLesson(String? id) async {
    final url = ApiUrls.getScoreAndPercentage + lessonId;
    log("message lesson id.....................................$lessonId");

    try {
      isCheck.value = true;

      final response = await NetworkCaller().getRequest(url);

      if (response.isSuccess) {
        // Close any open dialogs
        if (Get.isDialogOpen ?? false) Get.back();

        final data = response.data["data"];
        star.value = data["stars"].toString();
        myScore.value = data["percentage"].toString();

        log("Lesson Score: ...ggg............${response.data}");
      } else {
        log("Lesson Score: ...............}, ${response.data}:}");

        // Unauthorized or failed response
        if (Get.isDialogOpen ?? false) Get.back();

        prefs.remove(TokenKey.accessToken);
        prefs.remove(TokenKey.login);

        Get.offAllNamed(AppRoutes.signInScreen);
        EasyLoading.showError(
          response.data[""],
          duration: const Duration(seconds: 2),
        );
      }
    } catch (e, s) {
      log("Error fetching lesson score: $e", stackTrace: s);

      if (Get.isDialogOpen ?? false) Get.back();

      Get.snackbar(
        "Error",
        "Something went wrong, please try again",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      isCheck.value = false;
    }
  }
  @override
  void onInit() {
    super.onInit();
    getScoreAndPercentageLesson(lessonId);
  }






}
