import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/feature/questions_flow/update_answer_controller.dart';
import '../../../../core/const/app_colors.dart';
import '../../../../core/services/debug_ervices/debug_service.dart';
import '../test_api/chapter_response_model.dart';
import 'answer_controller.dart';
import 'favorite_answer_controller.dart';

class TrueFalseWidget extends StatefulWidget {
  const TrueFalseWidget({
    super.key,
    required this.q,
    required this.questionLength,
    this.lessonId,
    required this.questions,
    this.isReviewList,
    this.isSingleReview,
    this.isFavoriteQuestion,
    this.isCheckpoint,
    this.answerId,
    this.isFinalCheckpoint,
  });

  final Question q;
  final int questionLength;
  final String? lessonId;
  final List<dynamic> questions;
  final bool? isReviewList;
  final bool? isSingleReview;
  final bool? isFavoriteQuestion;
  final String? isCheckpoint;
  final String? answerId;
  final String? isFinalCheckpoint;

  @override
  State<TrueFalseWidget> createState() => _TrueFalseWidgetState();
}

class _TrueFalseWidgetState extends State<TrueFalseWidget> {
  RxString selectedAnswer = ''.obs;
  RxString selectedQuestionId = ''.obs;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: widget.q.options!.map<Widget>((o) {
            final optionText = (o as Map<String, dynamic>)['text'] ?? '';

            return Expanded(
              child: GestureDetector(
                onTap: () async {
                  // ✅ Prevent multiple selections
                  if (selectedAnswer.value.isNotEmpty) return;

                  selectedAnswer.value = optionText;
                  DebugServices().logInfo("Selected True And False: ${selectedAnswer.value}");
                  selectedQuestionId.value = widget.q.id ?? "";
                  DebugServices().logInfo("Selected Question Id: ${selectedQuestionId.value}");

                  if (widget.isFavoriteQuestion != null) {
                    await Get.find<FavoriteAnswerController>().favoriteAnswerController(
                      questionId: selectedQuestionId.value,
                      userAnswer: selectedAnswer.value,
                      context: context,
                      q: widget.q,
                      totalQuestions: widget.questionLength,
                      questions: widget.questions,
                      lessonId: widget.lessonId ?? "",
                    );
                    return;
                  }

                  if (widget.isSingleReview != null && widget.isReviewList != null) {
                    Get.find<UpdateAnswerController>().updateAnswer(
                      questionId: selectedQuestionId.value,
                      userAnswer: selectedAnswer.value,
                      context: context,
                      q: widget.q,
                      totalQuestions: widget.questionLength,
                      questions: widget.questions,
                      isReviewList: widget.isReviewList!,
                      isSingleReview: widget.isSingleReview!,
                      answerId: widget.answerId ?? "",
                    );
                    return;
                  }

                  if (widget.lessonId != null) {
                    await Get.find<AnswerController>().createAnswer(
                      questionId: selectedQuestionId.value,
                      userAnswer: selectedAnswer.value,
                      context: context,
                      q: widget.q,
                      totalQuestions: widget.questionLength,
                      lessonId: widget.lessonId!,
                      questions: widget.questions,
                      isCheckpoint: widget.isCheckpoint,
                      isFinalCheckpoint: widget.isFinalCheckpoint,
                    );
                  }
                },
                child: Obx(() {
                  final isSelected = selectedAnswer.value.trim() == optionText.trim();
                  final isCorrect = (widget.q.answer ?? '').trim() == optionText.trim();

                  // background logic:
                  Color background;
                  Color borderColor;
                  if (selectedAnswer.value.isEmpty) {
                    background = Colors.transparent;
                    borderColor = Colors.black;
                  } else if (isSelected) {
                    background = isCorrect ? Colors.green : Colors.red;
                    borderColor = isCorrect ? AppColors.green : Colors.red;
                  } else {
                    background = Colors.transparent;
                    borderColor = Colors.black;
                  }

                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    decoration: BoxDecoration(
                      color: background,
                      border: Border.all(color: borderColor),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      textDirection: TextDirection.rtl,
                      optionText == "False" ? "خطأ" : "صحيح",
                      style: TextStyle(
                        fontSize: MediaQuery.sizeOf(context).width / 18,
                        color: isSelected ? Colors.white : Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
