import 'dart:developer';

import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import '../../../../core/const/api_urls.dart';
import '../../../../core/const/app_colors.dart';
import '../../../../core/const/token_key.dart';
import '../../../../core/helper/shared_preferences_helper.dart';
import '../../../../core/route/route.dart';
import '../../../../core/services/network_caller.dart';
import '../model/week_respons.dart';

class StartSteakController extends GetxController {
  RxList<int> selectedIndexes = <int>[].obs;

  RxString streakActive = "0".obs;

  final prefs = SharedPreferencesHelper();
  var weekResponse = Rxn<WeekResponse>();

  void toggleSelection(int index) {
    if (selectedIndexes.contains(index)) {
      selectedIndexes.remove(index);
    } else {
      selectedIndexes.add(index);
    }
  }

  final days = [
    "الاثنين", // Monday
    "الثلاثاء", // Tuesday
    "الأربعاء", // Wednesday
    "الخميس", // Thursday
    "الجمعة", // Friday
    "السبت", // Saturday
    "الأحد", // Sunday
  ];
  RxBool isLoading = true.obs;

  void getNotification() async {
    isLoading.value = true;
    try {
      var response = await NetworkCaller().getRequest(ApiUrls.getNotification);

      if (response.isSuccess) {
        isLoading.value = false;
        log(" ........ded........xx..d.............${response.data}");
        weekResponse.value = WeekResponse.fromJson(response.data);

        streakActive.value =
            weekResponse.value?.data.activeCount.toString() ?? "";
      } else {
        isLoading.value = false;

        log("......................StartSteakController..................");
        prefs.remove(TokenKey.accessToken);
        prefs.remove(TokenKey.login);

        Get.offAllNamed(AppRoutes.signInScreen);

        EasyLoading.showError("…يرجى محاولة تسجيل الدخول مرة أخرى");
      }
    } catch (e) {
      isLoading.value = false;

      Get.snackbar(
        "Error",
        "…يرجى محاولة تسجيل الدخول مرة أخرى",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  var checkedDays = <bool>[false, false, false, false, false, false, false].obs;

  @override
  void onInit() {
    getNotification();

    super.onInit();
  }
}
