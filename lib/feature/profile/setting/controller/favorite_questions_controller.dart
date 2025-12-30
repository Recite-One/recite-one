import 'dart:developer';

import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import '../../../../core/const/api_urls.dart';
import '../../../../core/const/app_colors.dart';
import '../../../../core/const/token_key.dart';
import '../../../../core/helper/shared_preferences_helper.dart';
import '../../../../core/route/route.dart';
import '../../../../core/services/network_caller.dart';
import '../../../test_api/chapter_response_model.dart';

class FavoriteQuestionsController extends GetxController {
  var questionList = <Question>[].obs;
  var filteredList = <Question>[].obs; // <-- filtered list for search
  RxBool isProfileLoading = true.obs;
  final prefs = SharedPreferencesHelper();

  RxList<dynamic> singleQuestionList = <dynamic>[].obs;

  @override
  void onInit() {
    super.onInit();
    getSaveQuestion();
  }

   getSaveQuestion() async {
    try {
      var response = await NetworkCaller().getRequest(
        ApiUrls.getMySaveQuestion,
      );
      isProfileLoading.value = true;
      if (response.isSuccess) {
        isProfileLoading.value = false;

        final responseData = response.data["data"];
        if (responseData != null && responseData is List) {
          questionList.value = responseData
              .map((e) => Question.fromJson(e['question']))
              .toList();

          // Initialize filteredList with all questions
          filteredList.value = List.from(questionList);
        }
      } else {
        prefs.remove(TokenKey.accessToken);
        prefs.remove(TokenKey.login);
        Get.offAllNamed(AppRoutes.signInScreen);
        isProfileLoading.value = false;
        EasyLoading.showError("فشل في جلب البيانات المكتملة");
      }
    } catch (e) {
      isProfileLoading.value = false;
      log("......................yukt...........$e");

      Get.snackbar(
        "فشل في جلب البيانات المكتملة",
        "",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.red,
        colorText: AppColors.white,
      );
    } finally {
      isProfileLoading.value = false;
    }
  }

  /// Search function
  void searchQuestions(String query) {
    if (query.isEmpty) {
      filteredList.value = List.from(questionList);
    } else {
      filteredList.value = questionList
          .where(
            (q) => (q.title ?? "").toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    }
  }
}
