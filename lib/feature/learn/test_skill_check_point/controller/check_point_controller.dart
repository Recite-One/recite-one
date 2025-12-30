import 'dart:developer';

import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import '../../../../../core/const/api_urls.dart';
import '../../../../../core/const/app_colors.dart';
import '../../../../../core/const/token_key.dart';
import '../../../../../core/helper/shared_preferences_helper.dart';
import '../../../../../core/route/route.dart';
import '../../../../../core/services/network_caller.dart';
import '../model/model_check_point.dart';

class CheckPointController extends GetxController {
  //
  final prefs = SharedPreferencesHelper();
  RxString myScore = "".obs;
  RxString star = "".obs;

  RxBool isCheck = true.obs;

  final String lessonId;

  CheckPointController(this.lessonId);

  Future<void> getScoreAndPercentageLesson(String id) async {
    final url = ApiUrls.getScoreAndPercentage + lessonId;

    try {

      var response = await NetworkCaller().getRequest(url);

      if (response.isSuccess) {
        if (Get.isDialogOpen ?? false) Get.back();
        isCheck.value = false;
        log(
          ",,,,,,,,,........fddd"
              "..ccc.....${response.data}............................}",
        );
        final responseData = CheckPointResponse.fromJson(response.data);
        log(
          ",,,,,,,,,........fddd"
          "..ccc.....${response.data}............................}",
        );

        log(
          ",,,ggggggg,,,,,,${responseData.data?.totalPoints}....${responseData.data?.stars} ",
        );

        myScore.value = responseData.data?.percentage.toString() ?? "";
        star.value = responseData.data?.stars.toString() ?? "";
      } else {
        log(",,,,,,,,,${response.message}");

        isCheck.value = false;

        // if (Get.isDialogOpen ?? false) Get.back();
        // prefs.remove(TokenKey.accessToken);
        // prefs.remove(TokenKey.login);
        //
        // Get.offAllNamed(AppRoutes.signInScreen);
      }
    } catch (e) {
      isCheck.value = false;

      if (Get.isDialogOpen ?? false) Get.back();
      log(
        ",,,,,,,,,........fddd"
            "..ccc.....${e.toString()}............................}",
      );
      Get.snackbar(
        "Error",
        "Something wrong",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    }
  }
}
