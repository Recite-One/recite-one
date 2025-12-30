import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/feature/questions_flow/favorite_answer_controller.dart';
import 'package:najwa_brighach/feature/questions_flow/update_answer_controller.dart';
import '../../../../core/const/app_colors.dart';
import '../test_api/chapter_response_model.dart';
import 'answer_controller.dart';

class MultipleChoiceWidget extends StatefulWidget {
  const MultipleChoiceWidget({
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
  State<MultipleChoiceWidget> createState() => _MultipleChoiceWidgetState();
}

class _MultipleChoiceWidgetState extends State<MultipleChoiceWidget> {
  RxString selectedAnswer = ''.obs;
  RxString selectedQuestionId = ''.obs;
  bool isTapped = false; // ✅ Fast tap lock

  final Map<int, GlobalKey> _keys = {};
  double maxHeight = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _calculateMaxHeight());
  }

  void _calculateMaxHeight() {
    double tempMax = 0;
    for (var key in _keys.values) {
      final context = key.currentContext;
      if (context != null) {
        final box = context.findRenderObject() as RenderBox?;
        if (box != null && box.size.height > tempMax) {
          tempMax = box.size.height;
        }
      }
    }

    if (tempMax != maxHeight) {
      setState(() {
        maxHeight = tempMax;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      fontSize: MediaQuery.of(context).size.width / 18,
      fontWeight: FontWeight.w500,
    );

    final allOptions = widget.q.options ?? [];
    final nonEmptyOptions = allOptions
        .where((o) => (o['text'] ?? '').toString().trim().isNotEmpty)
        .toList();

    List<Widget> rows = [];

    if (nonEmptyOptions.length.isOdd) {
      for (int i = 0; i < nonEmptyOptions.length; i++) {
        final text = (nonEmptyOptions[i]['text'] ?? '').toString();
        _keys[i] = GlobalKey();
        rows.add(
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
            child: _buildOption(text, textStyle, _keys[i]!),
          ),
        );
      }
    } else {
      for (int i = 0; i < nonEmptyOptions.length; i += 2) {
        final firstOption = (nonEmptyOptions[i]['text'] ?? '').toString();
        final secondOption = (i + 1 < nonEmptyOptions.length)
            ? (nonEmptyOptions[i + 1]['text'] ?? '').toString()
            : null;

        _keys[i] = GlobalKey();
        if (secondOption != null) _keys[i + 1] = GlobalKey();

        rows.add(
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
            child: Row(
              children: [
                Expanded(child: _buildOption(firstOption, textStyle, _keys[i]!)),
                if (secondOption != null) ...[
                  const SizedBox(width: 10),
                  Expanded(
                      child: _buildOption(secondOption, textStyle, _keys[i + 1]!)),
                ],
              ],
            ),
          ),
        );
      }
    }

    return Column(children: rows);
  }

  Widget _buildOption(String optionText, TextStyle textStyle, GlobalKey key) {
    return GestureDetector(
      onTap: () => _handleOptionTap(optionText),
      child: Obx(() {
        final isSelected = selectedAnswer.value.trim() == optionText.trim();
        final isCorrect = (widget.q.answer ?? '').trim() == optionText.trim();

        Color background;
        Color borderColor;
        if (selectedAnswer.value.isEmpty) {
          background = Colors.transparent;
          borderColor = Colors.black;
        } else if (isSelected) {
          background = isCorrect ? AppColors.green : Colors.red;
          borderColor = isCorrect ? AppColors.green : Colors.red;
        } else {
          background = Colors.transparent;
          borderColor = Colors.black;
        }

        return Container(
          key: key,
          height: maxHeight > 0 ? maxHeight : null,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: background,
            border: Border.all(color: borderColor),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.centerRight,
          child: Text(
            optionText,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            style: textStyle.copyWith(
              color: isSelected ? Colors.white : AppColors.textBlack,
              fontSize: MediaQuery.sizeOf(context).width / 18,
              fontWeight: FontWeight.w500,
            ),
          ),
        );
      }),
    );
  }

  Future<void> _handleOptionTap(String optionText) async {
    // ✅ Prevent multiple fast taps
    if (isTapped || selectedAnswer.value.isNotEmpty) return;
    isTapped = true;

    selectedAnswer.value = optionText;
    selectedQuestionId.value = widget.q.id ?? "";

    if (widget.isFavoriteQuestion != null && widget.isFavoriteQuestion == true) {
      await Get.find<FavoriteAnswerController>().favoriteAnswerController(
        questionId: widget.q.id ?? "",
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
        questionId: widget.q.id ?? "",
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
        questionId: widget.q.id ?? "",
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
  }
}
