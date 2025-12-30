import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:najwa_brighach/core/config/constants/api_endpoints.dart';
import 'package:najwa_brighach/core/config/constants/auth_constants.dart';
import 'package:najwa_brighach/core/route/route.dart';
import 'package:najwa_brighach/core/services/debug_ervices/debug_service.dart';
import 'package:najwa_brighach/core/services/storage_services/storage_service.dart';
import 'package:najwa_brighach/feature/learn/controller/learn_controller.dart';
import 'package:najwa_brighach/feature/learn/test_skill_check_point/screen/check_point_passed_screen.dart';

import '../learn/additional_screen/screen/additional_score_screen.dart';

class CompleteLessonController extends GetxController {
  Future<void> completeLesson({
    required String lessonId,
    String? isCheckpoint,
    String? isFinalCheckpoint,
  }) async {
    try {
      DebugServices().logInfo(
        " Calling CompleteLesson with lessonId: $lessonId",
      );

      final response = await post(
        Uri.parse(ApiEndpoints.completeLessonEndpoint),
        body: {"lessonId": lessonId},
        headers: {
          "Authorization":
              StorageService().getData(AuthConstants.accessToken) ?? "",
        },
      );

      DebugServices().logInfo(
        "CompleteLesson Response Code: ${response.statusCode}",
      );
      DebugServices().logInfo("Response Body: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        // await Get.find<LearnController>().getAllChapter();

        if (isFinalCheckpoint != null &&
            isFinalCheckpoint == "FinalCheckpoint") {
          return;
        }
        if (isCheckpoint != null && isCheckpoint == "Checkpoint") {
          Future.delayed(const Duration(seconds: 1), () {
            Get.to(CheckPointPassedScreen(lessonId: lessonId))?.then((_){

              Get.offAllNamed(AppRoutes.navBarScreen);

            });
          });
        } else {
          Future.delayed(const Duration(seconds: 1), () {
            Get.to(AdditionalScoreScreen(lessonId: lessonId))?.then((_){

              Get.offAllNamed(AppRoutes.navBarScreen);


            });
          });
        }

      } else {}
    } catch (e) {
      DebugServices().logError("CompleteLesson Error: $e");
    } finally {}
  }
}
