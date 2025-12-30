import 'package:flutter/material.dart';
import 'package:najwa_brighach/core/services/debug_ervices/debug_service.dart';
import 'package:najwa_brighach/feature/questions_flow/put_in_order_widget.dart';
import 'package:najwa_brighach/feature/questions_flow/true_false_widget.dart';
import '../test_api/chapter_response_model.dart';
import 'flip_card_widget.dart';
import 'match_pairs_widget.dart';
import 'multiple_choice_widget.dart';

class QuestionTypeWidget extends StatelessWidget {
  const QuestionTypeWidget({
    super.key,
    required this.q,
    required this.questionLength,
    this.lessonId,
    required this.questions,
    this.isSingleReview,
    this.isReviewList,
    this.isFavoriteQuestion,
    this.isCheckpoint,
    this.answerId,
    this.isFinalCheckpoint,
    this.document,
  });

  final Question q;
  final int questionLength;
  final String? isCheckpoint;
  final String? lessonId;
  final List<dynamic> questions;
  final bool? isSingleReview;
  final bool? isReviewList;
  final String? answerId;
  final bool? isFavoriteQuestion;
  final String? isFinalCheckpoint;
  final String? document;

  @override
  Widget build(BuildContext context) {
    DebugServices().logInfo("Questions: $questions");

    final type = q.type;

    switch (type) {
      case "MULTIPLE_CHOICE":
        return MultipleChoiceWidget(
          q: q,
          questionLength: questionLength,
          lessonId: lessonId,
          questions: questions,
          isReviewList: isReviewList,
          isSingleReview: isSingleReview,
          isFavoriteQuestion: isFavoriteQuestion,
          isCheckpoint: isCheckpoint,
          answerId: answerId,
          isFinalCheckpoint: isFinalCheckpoint,
        );

      case "TRUE_FALSE":
        return TrueFalseWidget(
          q: q,
          questionLength: questionLength,
          lessonId: lessonId,
          questions: questions,
          isReviewList: isReviewList,
          isSingleReview: isSingleReview,
          isFavoriteQuestion: isFavoriteQuestion,
          isCheckpoint: isCheckpoint,
          answerId: answerId,
          isFinalCheckpoint: isFinalCheckpoint,
        );

      case "PUT_IN_ORDER":
        return PutInOrderWidget(
          q: q,
          questionLength: questionLength,
          lessonId: lessonId,
          questions: questions,
          isReviewList: isReviewList,
          isSingleReview: isSingleReview,
          isFavoriteQuestion: isFavoriteQuestion,
          isCheckpoint: isCheckpoint,
          answerId: answerId,
          isFinalCheckpoint: isFinalCheckpoint,
        );

      case "MATCH_PAIRS":
        return MatchPairsWidget(
          q: q,
          questionLength: questionLength,
          lessonId: lessonId,
          questions: questions,
          isReviewList: isReviewList,
          isSingleReview: isSingleReview,
          isFavoriteQuestion: isFavoriteQuestion,
          isCheckpoint: isCheckpoint,
          answerId: answerId,
          isFinalCheckpoint: isFinalCheckpoint,
        );

      case "FLIPCARD":
        return FlipCardWidget(
          q: q,
          questionLength: questionLength,
          lessonId: lessonId,
          questions: questions,
          isReviewList: isReviewList,
          isSingleReview: isSingleReview,
          isFavoriteQuestion: isFavoriteQuestion,
          isCheckpoint: isCheckpoint,
          answerId: answerId,
          isFinalCheckpoint: isFinalCheckpoint,
          document: document,
        );

      default:
        return const Text("Unknown question type");
    }
  }
}
