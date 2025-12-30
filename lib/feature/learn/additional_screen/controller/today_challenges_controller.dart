import 'dart:developer';

import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import '../../../../core/const/api_urls.dart';
import '../../../../core/const/app_colors.dart';
import '../../../../core/const/token_key.dart';
import '../../../../core/helper/shared_preferences_helper.dart';
import '../../../../core/route/route.dart';
import '../../../../core/services/network_caller.dart';
import '../../model/today_challenge.dart';

class TodayChallengesController extends GetxController {
  var earnStarProgress = 0.10.obs;
  var completeProgress = 0.100.obs;
  var scoreProgress = 1.0.obs;
  var dailyChallengesResponse = Rxn<ChallengeResponse>();
  final prefs = SharedPreferencesHelper();

  RxBool isCheck = true.obs;

  Future<void> getChallenge() async {
    var url = ApiUrls.getChallenges;

    try {
      var response = await NetworkCaller().getRequest(url);
      var data = response.data;
      var message = data["message"];

      if (response.isSuccess) {
        if (Get.isDialogOpen ?? false) Get.back();
        log("...ggggggggg....${response.data}...data.................");

        dailyChallengesResponse.value = ChallengeResponse.fromJson(
          response.data,
        );


        if(dailyChallengesResponse.value?.data.totalChallenge==0){
          getChallenge();

        }else{
          isCheck.value = false;

        }



        log("...........................");
      } else {
        isCheck.value = false;
        log(".............${response.data}..............");

        if (Get.isDialogOpen ?? false) Get.back();
        prefs.remove(TokenKey.accessToken);
        prefs.remove(TokenKey.login);

        Get.offAllNamed(AppRoutes.signInScreen);
        EasyLoading.showError(message, duration: Duration(seconds: 2));
      }
    } catch (e) {
      isCheck.value = false;

      if (Get.isDialogOpen ?? false) Get.back();

      Get.snackbar(
        "Error",
        "Something wrong",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      isCheck.value = false;

      if (Get.isDialogOpen ?? false) Get.back();
    }
  }

  Future<void> challengeRequest() async {
    var url = ApiUrls.calculateWeekChallenges;

    try {
      var response = await NetworkCaller().postRequest(url: url, body: {});

      if (response.isSuccess) {
        if (Get.isDialogOpen == true) Get.back();

        log(".....blockUnblockUser......${response.data}.......}");
        getChallenge();
      } else {

        getChallenge();

        // EasyLoading.showError(
        //   "يرجى إدخال عنوان بريد إلكتروني صالح",
        //   duration: const Duration(seconds: 2),
        // );

        log(".......................................");
      }
    } catch (e) {
      log("..................${e.toString()}");
      if (Get.isDialogOpen == true) Get.back();
    } finally {
      if (Get.isDialogOpen == true) Get.back();
    }
  }

  final showCheckIcon = false.obs;

  @override
  void onInit() {
    Future.delayed(const Duration(seconds: 2), () {
      showCheckIcon.value = true;
    });
    challengeRequest();
    super.onInit();
  }
}
