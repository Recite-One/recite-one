import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';
import 'package:najwa_brighach/core/services/debug_ervices/debug_service.dart';
import 'package:najwa_brighach/feature/questions_flow/update_answer_controller.dart';

import '../test_api/chapter_response_model.dart';
import 'answer_controller.dart';
import 'favorite_answer_controller.dart';

class MatchPairsWidget extends StatefulWidget {
  final List<dynamic> questions;
  final Question q;
  final int questionLength;
  final String? lessonId;
  final bool? isFavoriteQuestion;

  const MatchPairsWidget({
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

  final bool? isReviewList;
  final bool? isSingleReview;
  final String? isCheckpoint;
  final String? isFinalCheckpoint;
  final String? answerId;

  @override
  State<MatchPairsWidget> createState() => _MatchPairsWidgetState();
}

class _MatchPairsWidgetState extends State<MatchPairsWidget> {
  final RxList<Map<String, dynamic>> selectedLeft =
      <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> selectedRight =
      <Map<String, dynamic>>[].obs;
  final RxList<Map<String, Map<String, dynamic>>> matchedPairs =
      <Map<String, Map<String, dynamic>>>[].obs;

  /// Now incorrectPair will store unique keys like "L_2", "R_1"
  final RxSet<String> incorrectPair = <String>{}.obs;

  late final List<String> leftOptionsOriginal = [];
  late final List<String> rightOptionsOriginal = [];

  late List<String> leftOptionsShuffled = [];
  late List<String> rightOptionsShuffled = [];

  late final List<Map<String, String>> answers = [];

  double maxContainerHeight = 80.0;

  /// helper to make a unique key for each tile
  String _makeKey(int index, bool isLeft) => "${isLeft ? 'L' : 'R'}_$index";

  @override
  void initState() {
    super.initState();

    if (widget.q.type == "MATCH_PAIRS" && widget.q.options is List) {
      final optionsList = widget.q.options as List;
      if (optionsList.isNotEmpty && optionsList[0] is List) {
        leftOptionsOriginal.addAll(
          (optionsList[0] as List).map((e) => e.toString()),
        );
        rightOptionsOriginal.addAll(
          (optionsList[1] as List).map((e) => e.toString()),
        );

        leftOptionsShuffled = List.from(leftOptionsOriginal)..shuffle();
        rightOptionsShuffled = List.from(rightOptionsOriginal)..shuffle();
      }
    }

    if (widget.q.answer is List) {
      answers.addAll(
        (widget.q.answer as List).map((item) {
          if (item is Map) {
            return {
              "leftside": item['left'].toString(),
              "rightside": item['right'].toString(),
            };
          } else if (item is String) {
            final parts = item.split('-');
            return {
              "leftside": parts[0],
              "rightside": parts.length > 1 ? parts[1] : '',
            };
          } else {
            return {"leftside": '', "rightside": ''};
          }
        }),
      );
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _calculateMaxHeight();
    });
  }

  bool isMatchingPair(String left, String right) {
    return answers.any(
      (pair) => pair['leftside'] == left && pair['rightside'] == right,
    );
  }

  void handleTap(String word, int index, bool isLeft) async {
    final item = {'index': index, 'word': word};

    if (isLeft) {
      if (!selectedLeft.contains(item)) selectedLeft.assignAll([item]);
    } else {
      if (!selectedRight.contains(item)) selectedRight.assignAll([item]);
    }

    if (selectedLeft.isNotEmpty && selectedRight.isNotEmpty) {
      final leftItem = selectedLeft.first;
      final rightItem = selectedRight.first;

      if (isMatchingPair(leftItem['word'], rightItem['word'])) {
        if (!matchedPairs.any(
          (pair) =>
              pair['left']!['index'] == leftItem['index'] ||
              pair['right']!['index'] == rightItem['index'],
        )) {
          matchedPairs.add({'left': leftItem, 'right': rightItem});

          if (matchedPairs.length == answers.length) {
            DebugServices().logInfo("All pairs matched!");
            DebugServices().logInfo("Answers: $answers");

            if (widget.isFavoriteQuestion != null &&
                widget.isFavoriteQuestion == true) {
              await Get.find<FavoriteAnswerController>()
                  .favoriteAnswerController(
                    questionId: widget.q.id ?? "",
                    userAnswer: widget.q.answer,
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
                questionId: widget.q.id ?? "",
                userAnswer: widget.q.answer,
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
                questionId: widget.q.id ?? "",
                userAnswer: widget.q.answer,
                context: context,
                q: widget.q,
                totalQuestions: widget.questionLength,
                lessonId: widget.lessonId!,
                questions: widget.questions,
                isCheckpoint: widget.isCheckpoint,
                isFinalCheckpoint: widget.isFinalCheckpoint,
              );
            }
          }
        }
      } else {
        // store unique keys for incorrect pair
        incorrectPair
          ..clear()
          ..add(_makeKey(leftItem['index'], true))
          ..add(_makeKey(rightItem['index'], false));

        Future.delayed(const Duration(seconds: 2), () {
          incorrectPair.clear();
        });
      }

      Future.delayed(const Duration(milliseconds: 300), () {
        selectedLeft.clear();
        selectedRight.clear();
      });
    }
  }

  bool isMatched(int index, bool isLeft) {
    return matchedPairs.any(
      (pair) =>
          (isLeft ? pair['left']!['index'] : pair['right']!['index']) == index,
    );
  }

  void _calculateMaxHeight() {
    final textStyle = TextStyle(
      fontSize: MediaQuery.of(context).size.width / 16,
      fontWeight: FontWeight.bold,
    );
    final maxWidth = (MediaQuery.of(context).size.width / 2) - 32;

    double maxHeight = 0;
    final allOptions = [...leftOptionsOriginal, ...rightOptionsOriginal];

    for (final option in allOptions) {
      final textSpan = TextSpan(text: option, style: textStyle);
      final textPainter = TextPainter(
        text: textSpan,
        textDirection: TextDirection.ltr,
        maxLines: null,
        textWidthBasis: TextWidthBasis.longestLine,
      );

      textPainter.layout(maxWidth: maxWidth);
      final height = textPainter.size.height + 16;

      if (height > maxHeight) maxHeight = height;
    }

    if (maxHeight < 60) maxHeight = 60;

    setState(() {
      maxContainerHeight = maxHeight;
    });
  }

  Widget buildTile(String word, int index, bool isLeft) {
    final isSelected = isLeft
        ? selectedLeft.any((item) => item['index'] == index)
        : selectedRight.any((item) => item['index'] == index);

    final isIncorrect = incorrectPair.contains(_makeKey(index, isLeft));
    final isWordMatched = isMatched(index, isLeft);

    Color borderColor = Colors.grey.shade300;
    Color bgColor = Colors.transparent;
    Color textColor = Colors.black;

    if (isIncorrect) {
      borderColor = Colors.red;
      bgColor = Colors.red;
      textColor = Colors.white;
    } else if (isSelected) {
      borderColor = Colors.green;
      bgColor = Colors.green;
      textColor = Colors.white;
    }

    if (isWordMatched) {
      bgColor = Colors.green;
      borderColor = Colors.green;
      textColor = Colors.white;
    }

    return Container(
      height: maxContainerHeight - MediaQuery.of(context).size.width / 20 + 20,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      alignment: Alignment.centerRight,
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(color: borderColor, width: 2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: CustomText(
        text: word,

        fontSize: MediaQuery.of(context).size.width / 18,
        fontWeight: FontWeight.w500,
        color: textColor,
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.right,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      List<Map<String, dynamic>> leftList = leftOptionsShuffled
          .asMap()
          .entries
          .map((e) => {'index': e.key, 'word': e.value})
          .toList();

      List<Map<String, dynamic>> rightList = rightOptionsShuffled
          .asMap()
          .entries
          .map((e) => {'index': e.key, 'word': e.value})
          .toList();

      List<Map<String, dynamic>> sortedLeft = [
        ...matchedPairs.map((pair) => pair['left']!),
        ...leftList.where((item) => !isMatched(item['index'], true)),
      ];

      List<Map<String, dynamic>> sortedRight = [
        ...matchedPairs.map((pair) => pair['right']!),
        ...rightList.where((item) => !isMatched(item['index'], false)),
      ];

      return Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  children: sortedLeft
                      .map(
                        (item) => GestureDetector(
                          onTap: () =>
                              handleTap(item['word'], item['index'], true),
                          child: buildTile(item['word'], item['index'], true),
                        ),
                      )
                      .toList(),
                ),
              ),
              const Gap(16),
              Expanded(
                child: Column(
                  children: sortedRight
                      .map(
                        (item) => GestureDetector(
                          onTap: () =>
                              handleTap(item['word'], item['index'], false),
                          child: buildTile(item['word'], item['index'], false),
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
        ],
      );
    });
  }
}
