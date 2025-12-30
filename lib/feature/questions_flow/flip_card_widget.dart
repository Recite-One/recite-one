import 'dart:math';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/feature/learn/controller/learn_controller.dart';
import 'package:najwa_brighach/feature/questions_flow/document_type_widget.dart';
import '../../../../core/const/app_colors.dart';
import '../../core/widgets/question_title.dart';
import '../test_api/chapter_response_model.dart';

class FlipCardWidget extends StatefulWidget {
  const FlipCardWidget({
    super.key,
    required this.questions,
    this.lessonId,
    required this.q,
    required this.questionLength,
    this.isReviewList,
    this.isSingleReview,
    this.isFavoriteQuestion,
    this.isCheckpoint,
    this.answerId,
    this.isFinalCheckpoint,
    this.document,
  });

  final List<dynamic> questions;
  final String? lessonId;
  final Question q;
  final int questionLength;
  final bool? isReviewList;
  final bool? isSingleReview;
  final bool? isFavoriteQuestion;
  final String? isCheckpoint;
  final String? answerId;
  final String? isFinalCheckpoint;
  final String? document;

  @override
  State<FlipCardWidget> createState() => _FlipCardWidgetState();
}

class _FlipCardWidgetState extends State<FlipCardWidget> {
  final LearnController learnController = Get.find<LearnController>();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Obx(() {
            if (learnController.isFront.value == false) {
              return SizedBox.shrink();
            } else {
              return QuestionTitle(title: widget.q.title ?? "");
            }
          }),

          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(blurRadius: 10, color: Colors.grey.withValues(alpha: 0.5))],
            ),
            padding: EdgeInsets.only(top: 16, bottom: 16, left: 16, right: 8),
            child: Column(
              children: [
                widget.document != null && widget.document!.isNotEmpty
                    ? Obx(() {
                        if (learnController.isFront.value) {
                          return DocumentTypeWidget(
                            documentUrl: widget.q.document,
                            questionTitle: widget.q.title ?? "",
                            questionType: widget.q.type ?? "",
                          );
                        } else {
                          return SizedBox.shrink();
                        }
                      })
                    : SizedBox.shrink(),

                // Obx(() {
                //   if (widget.document != null &&
                //       widget.document?.isNotEmpty == true &&
                //       learnController.isFront.value) {
                //     return DocumentTypeWidget(
                //       documentUrl: widget.q.document,
                //       questionTitle: widget.q.title ?? "",
                //       questionType: widget.q.type ?? "",
                //     );
                //   } else {
                //     return SizedBox.shrink();
                //   }
                // }),
                Obx(() {
                  return TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: learnController.isFront.value ? 0 : 1),
                    duration: const Duration(milliseconds: 600),
                    builder: (context, value, child) {
                      double angle = value * pi;
                      bool showFront = value < 0.5;

                      return Scrollbar(
                        thumbVisibility: false,
                        child: Transform(
                          transform: Matrix4.rotationY(angle),
                          alignment: Alignment.center,
                          child: Obx(() {
                            return Container(
                              constraints: BoxConstraints(
                                maxHeight:
                                    learnController.isFront.value == true &&
                                        widget.q.document != null &&
                                        widget.q.document?.isNotEmpty == true
                                    ? MediaQuery.of(context).size.height / 3.2
                                    : MediaQuery.of(context).size.height / 1.82,
                                maxWidth: double.maxFinite,
                              ),
                              padding: EdgeInsets.only(
                                left: 16,
                                right: 16,
                                top:
                                    learnController.isFront.value == true &&
                                        widget.q.document != null &&
                                        widget.q.document?.isNotEmpty == true
                                    ? 16
                                    : 0,
                              ),
                              child: SingleChildScrollView(
                                child: Transform(
                                  transform: showFront ? Matrix4.identity() : Matrix4.rotationY(pi),
                                  alignment: Alignment.center,
                                  child: Text(
                                    textDirection: TextDirection.rtl,
                                    showFront ? widget.q.answer['front'] : widget.q.answer['back'],
                                    textAlign: TextAlign.right,
                                    style: TextStyle(
                                      fontSize: showFront
                                          ? MediaQuery.of(context).size.width / 17
                                          : MediaQuery.of(context).size.width / 18,
                                      fontWeight: showFront ? FontWeight.w600 : FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      );
                    },
                  );
                }),
              ],
            ),
          ),

          Gap(24),

          Obx(() {
            if (learnController.isFront.value) {
              return Align(
                alignment: Alignment.center,
                child: GestureDetector(
                  onTap: learnController.onTapFlipCard,
                  child: Card(
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.35),
                            blurRadius: 10,
                            spreadRadius: 0.05,
                            offset: const Offset(1, 5),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                      child: Text(
                        "اقْلِب البطاقة",
                        style: TextStyle(
                          fontSize: MediaQuery.of(context).size.width / 18,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            } else {
              return SizedBox.shrink();
            }
          }),
        ],
      ),
    );
  }
}
