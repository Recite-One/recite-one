import 'dart:developer';

import 'package:get/get.dart';
import 'package:najwa_brighach/core/services/debug_ervices/debug_service.dart';

import '../../../core/const/api_urls.dart';
import '../../../core/services/network_caller.dart';
import '../../test_api/chapter_response_model.dart' as chapter_model;
import '../model/question_model.dart' as review_model;

class ReviewController extends GetxController {
  RxList<chapter_model.Question> questionList = <chapter_model.Question>[].obs;
  RxList<chapter_model.Question> singleQuestionList =
      <chapter_model.Question>[].obs;

  RxList<chapter_model.ChapterResponse> reviewQuestionList =
      <chapter_model.ChapterResponse>[].obs;

  RxBool isLoading = false.obs;

  // 👉 New: filtered list
  RxList<chapter_model.Question> filteredList = <chapter_model.Question>[].obs;

  @override
  void onInit() {
    super.onInit();
    ever(questionList, (_) {
      filteredList.assignAll(questionList);
    });
  }

  void searchQuestions(String query) {
    if (query.isEmpty) {
      filteredList.assignAll(questionList);
    } else {
      filteredList.assignAll(
        questionList.where(
          (q) => (q.title ?? "").toLowerCase().contains(query.toLowerCase()),
        ),
      );
    }
  }

  Future<void> getReview() async {
    try {
      isLoading.value = true;
      final response = await NetworkCaller().getRequest(ApiUrls.getReview);

      if (response.isSuccess) {
        log("............uyt...........${response.data}...................");

        final reviewResponse = review_model.ReviewResponse.fromJson(
          response.data,
        );

        questionList.clear();

        DebugServices().logInfo("Review Question List: ${response.data}");

        for (var reviewData in reviewResponse.data ?? []) {
          final answerId = reviewData.id;
          final question = reviewData.question;

          if (question != null) {
            final converted = convertToChapterQuestion(question, answerId);
            questionList.add(converted);

            log(
              "Converted Question → ID(AnswerId): ${converted.id}, Title: ${converted.title}",
            );
          }
        }

        log("Final Question List Length: ${questionList.length}");
      } else {
        log("Failed to fetch review: ${response.message}");
        DebugServices().logWarning("Review Question List: ${response.data}");
      }
    } catch (e) {
      log("Review fetch error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  chapter_model.Question convertToChapterQuestion(
    review_model.Question q,
    String answerId,
  ) {
    return chapter_model.Question(
      lessonImage: q.lessonImage,
      id: answerId,
      document: q.document,
      answerId: answerId,
      title: q.title,
      type: q.type,
      options: q.options?.map((o) => {'id': o.id, 'text': o.text}).toList(),
      answer: q.answer,
      explanation: q.explanation,
      suggestion: q.suggestion,
      fixedScore: q.fixedScore,
      level: q.level,
      createdAt: q.createdAt,
    );
  }
}
