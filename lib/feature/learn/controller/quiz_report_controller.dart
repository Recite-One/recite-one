import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:najwa_brighach/core/config/constants/api_endpoints.dart';
import 'package:najwa_brighach/core/config/constants/auth_constants.dart';
import 'package:najwa_brighach/core/services/debug_ervices/debug_service.dart';
import 'package:najwa_brighach/core/services/storage_services/storage_service.dart';

class QuizReportController extends GetxController {
  final emailTEController = TextEditingController();
  final detailsTEController = TextEditingController();

  Future<void> createQuizReport({required String questionId}) async {
    EasyLoading.show(status: "Loading...");
    try {
      if (emailTEController.text.trim().isEmpty || detailsTEController.text.trim().isEmpty) {
        EasyLoading.showError("You have fill up all the fields");
        return;
      }

      final response = await post(
        Uri.parse(ApiEndpoints.reportQuestionEndpoint),
        body: {
          "questionId": questionId,
          "email": emailTEController.text.trim(),
          "details": detailsTEController.text.trim(),
        },

        headers: {"Authorization": StorageService().getData(AuthConstants.accessToken) ?? ""},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        EasyLoading.showSuccess("Question report successfully submitted!");
        DebugServices().logInfo("Complete Lesson Api Response Body: ${response.body}");
        clearData();
        Get.back();
      } else {
        DebugServices().logWarning("Complete Lesson Api Response Body: ${response.body}");
        EasyLoading.showError("${jsonDecode(response.body)['message']}");
      }
    } catch (e) {
      DebugServices().logError("Complete Lesson Error: $e");
    }
  }

  void clearData() {
    emailTEController.clear();
    detailsTEController.clear();
  }

}
