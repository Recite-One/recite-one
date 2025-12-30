import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';

import '../../../../core/config/constants/api_endpoints.dart';
import '../../../../core/config/constants/auth_constants.dart';
import '../../../../core/const/app_colors.dart';
import '../../../../core/services/debug_ervices/debug_service.dart';
import '../../../../core/services/storage_services/storage_service.dart';
import 'image_upload_controller.dart';

class QuizReportControllerE extends GetxController {
  final emailTEController = TextEditingController();
  final detailsTEController = TextEditingController();

  Future<void> createQuizReport() async {


    EasyLoading.show(status: "Loading...");
    try {
      if (emailTEController.text.trim().isEmpty ||
          detailsTEController.text.trim().isEmpty) {

        EasyLoading.instance
          ..loadingStyle = EasyLoadingStyle.custom
          ..indicatorColor = Colors.white
          ..maskType = EasyLoadingMaskType.none
          ..toastPosition = EasyLoadingToastPosition.bottom
          ..textColor = Colors.white
          ..fontSize =
          24.0 // ✅ increase font size
          ..backgroundColor = AppColors.red;

        EasyLoading.showError("يجب ملء جميع الخانات");
        return;
      }

      // if (Get.find<ImageUploadController>().imageUrl.value.isEmpty) {
      //   EasyLoading.showError("يجب اختيار صورة من جهازك لتحميلها");
      //   return;
      // }

      final response = await post(
        Uri.parse(ApiEndpoints.reportQuestionEndpoint),
        headers: {
          "Authorization":
              StorageService().getData(AuthConstants.accessToken) ?? "",
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "document": Get.find<ImageUploadController>().imageUrl.value,
          "email": emailTEController.text.trim(),
          "details": detailsTEController.text.trim(),
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        EasyLoading.instance
          ..loadingStyle = EasyLoadingStyle.custom
          ..indicatorColor = Colors.white
          ..maskType = EasyLoadingMaskType.none
          ..toastPosition = EasyLoadingToastPosition.bottom
          ..textColor = Colors.white
          ..fontSize =
          24.0 // ✅ increase font size
          ..backgroundColor = AppColors.green;

        EasyLoading.showSuccess("تم إرسال الرسالة بنجاح");
        DebugServices().logInfo("Report Api Response Body: ${response.body}");
        clearData();
        Get.back();
      } else {
        DebugServices().logWarning(
          "Report Api Response Body: ${response.body}",
        );
        EasyLoading.showError("${jsonDecode(response.body)['message']}");
      }
    } catch (e) {
      DebugServices().logError("Report Error: $e");
      EasyLoading.showError("Something went wrong");
    }
  }

  void clearData() {
    emailTEController.clear();
    detailsTEController.clear();
    Get.find<ImageUploadController>().imageUrl.value = "";
  }
}
