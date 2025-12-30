import 'dart:async';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:najwa_brighach/core/route/route.dart';
import 'package:najwa_brighach/feature/learn/screen/get_certificate_screen.dart';
import 'package:najwa_brighach/feature/profile/setting/screen/settings_screen.dart';

import '../../core/services/debug_ervices/debug_service.dart';
import '../learn/screen/not_get_certificate_screen.dart';

class TimeStatus extends GetxController {
   var percentage = 0.obs;
  var questionLength = 0.obs;
  var length = 0.obs;

  var timeRemaining = 0.obs;

  Timer? timer;

  // 30 minutes = 1800 seconds
  int timeInSeconds = 1800;

  @override
  void onInit() {
    super.onInit();

    everAll([percentage, questionLength, length], (_) {
      if (length.value == questionLength.value) {
        stopAndReset();
        DebugServices().logInfo("Quiz Score e: ${percentage.value}");
        if (percentage.value > 84) {
          DebugServices().logInfo("Quiz Score: ${percentage.value}......");

          Get.to(GetCertificateScreen(percentage: percentage.value.toString()))?.then((__){

            Get.offAllNamed(AppRoutes.navBarScreen);

          });



        } else {
          DebugServices().logInfo("Quiz Score: ${percentage.value}......");

          https://erp.betopiagroup.com/sales/grade


          Get.to(NotGetCertificateScreen(percentage: percentage.value.toString()))?.then((__){

            Get.offAllNamed(AppRoutes.navBarScreen);

          });




        }
      }
    });
  }

  void startTimer() {
    int remaining = timeInSeconds;
    timeRemaining.value = remaining;

    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      remaining--;
      timeRemaining.value = remaining;

      int minutes = remaining ~/ 60;
      int seconds = remaining % 60;

      log("......${questionLength.value}");
      log(
        "Remaining time: ${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')} ($remaining s)",
      );

      if (remaining <= 0) {
        stopAndReset();
        timer?.cancel();

        if (percentage.value > 84) {


          Get.to(GetCertificateScreen(percentage: percentage.value.toString()))?.then((__){

            Get.offAllNamed(AppRoutes.navBarScreen);

          });
        } else {

          Get.to(NotGetCertificateScreen(percentage: percentage.value.toString()))?.then((__){

            Get.offAllNamed(AppRoutes.navBarScreen);

          });
        }
      }
    });
  }

  void updatePercentage(int newValue) {
    percentage.value = newValue;
  }

  void updateQuestionLength(int newValue) {
    questionLength.value = newValue;
  }

  void updateLength(int newValue) {
    length.value = newValue;
  }

  void stopAndReset() {
    timer?.cancel();

    length.value = 0;
    timeRemaining.value = 0;
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }
}