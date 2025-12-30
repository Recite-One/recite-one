import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../../../core/services/debug_ervices/debug_service.dart';
import '../learn/controller/learn_controller.dart';
import '../test_api/chapter_response_model.dart';

class PutInOrderWidget extends StatefulWidget {
  const PutInOrderWidget({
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
  State<PutInOrderWidget> createState() => _PutInOrderWidgetState();
}

class _PutInOrderWidgetState extends State<PutInOrderWidget> {
  RxString selectedAnswer = ''.obs;
  RxString selectedQuestionId = ''.obs;
  RxString selectedQuestionType = ''.obs;
  RxList<String> putInOrderList = <String>[].obs;
  RxSet<String> usedWords = <String>{}.obs;
  RxBool isWrongAnswer = false.obs;

  final GlobalKey _listKey = GlobalKey();
  double _listHeight = 0.0;

  void _calculateHeight() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final RenderBox? box = _listKey.currentContext?.findRenderObject() as RenderBox?;
      if (box != null && mounted) {
        setState(() {
          _listHeight = box.size.height;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    DebugServices().logInfo("Explanation Question: ${widget.q.explanation ?? ""}");

    final LearnController learnController = Get.find<LearnController>();


    List<String> optionTextList = [];


    if(widget.q.explanation != null && widget.q.explanation?.isNotEmpty == true){
         optionTextList = widget.q.explanation!.split('\n')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
    }

    _calculateHeight();

    final maxAllowedHeight = learnController.questionTitleHeight.value == 60
        ? MediaQuery.sizeOf(context).height / 1.2
        : learnController.questionTitleHeight.value == 88
        ? MediaQuery.sizeOf(context).height / 1.4
        : MediaQuery.sizeOf(context).height / 1.9;

    final isScrollable = _listHeight >= maxAllowedHeight;

    DebugServices().logInfo("Explanation: ${widget.q.explanation ?? ""}");

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: Scrollbar(
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: ListView.separated(
                primary: false,
                shrinkWrap: true,
                itemCount: optionTextList.length,
                itemBuilder: (context, index) {
                  return Text(
                optionTextList[index],
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize:  MediaQuery.of(context).size.width / 18,
                    ),
                  );
                },
                separatorBuilder: (_, __) => const Gap(16),
              ),
            ),
          ),
        ),

        const Gap(58),
      ],
    );
  }

}
