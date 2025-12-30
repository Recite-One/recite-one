import 'dart:developer';

import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import '../../../../core/const/api_urls.dart';
import '../../../../core/const/app_colors.dart';
import '../../../../core/const/token_key.dart';
import '../../../../core/helper/shared_preferences_helper.dart';
import '../../../../core/route/route.dart';
import '../../../../core/services/network_caller.dart';
import '../../../learn/controller/learn_controller.dart';

class SettingController extends GetxController {
  RxBool isProfileLoading = false.obs;
  final prefs = SharedPreferencesHelper();

  var isDarkMode = false.obs;

  // Method to toggle the theme
  Future<void> toggleTheme(bool val) async {


    if (isLoading.value) return;

    isLoading.value = true;
    try {
      await toggleNotification(val); // Wait for success
      // Update switch value only after success
    } catch (e) {

      isDarkMode.value = !val;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleNotification(bool isEnabled) async {
    Map<String, dynamic> body = {"daailyGoalNotification": isEnabled};
    var url = ApiUrls.setGoal;

    try {
      var response = await NetworkCaller().putRequest(body: body, url: url);

      if (response.isSuccess) {
        log("Notification updated successfully: ....${response.data}");
        final learnController = Get.find<LearnController>();
        learnController.getPercentage();

        isDarkMode.value = response.data['data']['daailyGoalNotification'];


      } else {
        log("Notification updated successfully: ${response.data}");


      }
    } catch (e) {
      EasyLoading.showError(
        "Something went wrong",
        duration: const Duration(seconds: 2),
      );
      rethrow;
    }
  }

  var selectedLang = "English".obs; // default

  Future<void> deleteAccount() async {
    try {
      final uri =
          ApiUrls.deleteAccount + (prefs.getString(TokenKey.userId) ?? "");

      var response = await NetworkCaller().deleteRequest(url: uri);

      if (response.isSuccess) {
        isProfileLoading.value = true;

        log(".............................data...success...........");

        prefs.remove(TokenKey.accessToken);
        prefs.remove(TokenKey.login);

        Get.offAllNamed(AppRoutes.signInScreen);
        isProfileLoading.value = false;
      } else {
        EasyLoading.showError(
          response.data["message"] ?? "Failed to fetch completed data",
        );
      }
    } catch (e) {
      isProfileLoading.value = false;

      Get.snackbar(
        "Error",
        "Something went wrong",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      isProfileLoading.value = false;
    }
  }

  var isLoading = false.obs; // ✅ Track loading state
}
