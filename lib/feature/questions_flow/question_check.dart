import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:najwa_brighach/core/app_colors/app_colors.dart';
import 'package:najwa_brighach/core/global_widget/custom_submit_button.dart';
import 'package:najwa_brighach/core/services/debug_ervices/debug_service.dart';
import 'package:najwa_brighach/feature/learn/controller/learn_controller.dart';
import 'package:najwa_brighach/feature/questions_flow/favorite_answer_controller.dart';
import 'package:najwa_brighach/feature/questions_flow/question_type_widget.dart';
import 'package:najwa_brighach/feature/questions_flow/update_answer_controller.dart';

import '../../../../core/const/app_sizes.dart';
import '../../../../core/const/icons_path.dart';
import '../../core/const/token_key.dart';
import '../../core/helper/shared_preferences_helper.dart';
import '../../core/widgets/question_title.dart';
import '../../core/widgets/question_type_header.dart';
import '../learn/controller/question_controller.dart';
import '../learn/controller/quiz_report_controller.dart';
import '../learn/widget/questions_progress.dart';
import '../test_api/chapter_response_model.dart';
import 'answer_controller.dart';
import 'audio_player_controller.dart';
import 'complete_lesson_controller.dart';
import 'document_type_widget.dart';

class QuestionCheck extends StatelessWidget {
  QuestionCheck({
    super.key,
    required this.questions,
    this.lessonId,
    this.isReviewList,
    this.isSingleReview,
    this.isFavoriteQuestion,
    this.isCheckpoint,
    this.answerId,
    this.isFinalCheckpoint,
  });

  final String? isCheckpoint;
  final bool? isReviewList;
  final bool? isSingleReview;
  final String? lessonId;
  final List<dynamic> questions;
  final bool? isFavoriteQuestion;
  final String? answerId;
  final String? isFinalCheckpoint;
  final LearnController controller = Get.put(LearnController());
  final CompleteLessonController completeLessonController = Get.put(
    CompleteLessonController(),
  );
  final UpdateAnswerController updateAnswerController = Get.put(
    UpdateAnswerController(),
  );
  final FavoriteAnswerController favoriteAnswerController = Get.put(
    FavoriteAnswerController(),
  );
  final AnswerController answerController = Get.put(AnswerController());
  final AudioPlayerController audioPlayerController = Get.put(
    AudioPlayerController(),
  );
  final QuizReportController quizReportController = Get.put(
    QuizReportController(),
  );

  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    controller.currentPage.value = 0;
    DebugServices().logInfo("Question List: $questions");

    controller.isShowSuggestions.value = false;

    return Scaffold(
      body: SafeArea(
        child: questions.isEmpty
            ? Center(
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: Icon(Icons.arrow_back),
                        ),
                      ),
                    ),
                    Spacer(),
                    Text(
                      "لم يتم العثور على أي سؤال!",
                      textDirection: TextDirection.rtl,
                    ),
                    Spacer(),
                  ],
                ),
              )
            : Column(
                children: [
                  Expanded(
                    child: PageView.builder(
                      reverse: true,
                      scrollDirection: Axis.horizontal,
                      controller: controller.pageController,
                      itemCount: questions.length,
                      physics: NeverScrollableScrollPhysics(),
                      onPageChanged: (index) {
                        controller.currentPage.value = index;
                      },

                      itemBuilder: (context, qIndex) {
                        final Question q = questions[qIndex];

                        return Stack(
                          alignment: AlignmentGeometry.bottomCenter,
                          children: [
                            Stack(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Row(
                                              children: [
                                                q.suggestion?.isEmpty == true ||
                                                        q.suggestion == null
                                                    ? SizedBox.shrink()
                                                    : Row(
                                                        children: [
                                                          GestureDetector(
                                                            onTap: () {
                                                              controller
                                                                  .showSuggestions();
                                                            },
                                                            child: Image.asset(
                                                              IconsPath.light,
                                                              height: getHeight(
                                                                32,
                                                              ),
                                                              width: getWidth(
                                                                32,
                                                              ),
                                                              color: AppColors
                                                                  .primaryThemeColor,
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            width: getWidth(16),
                                                          ),
                                                        ],
                                                      ),

                                                Expanded(
                                                  child: QuestionsProgress(
                                                    maxStep: questions.length,
                                                    currentStep: qIndex + 1,
                                                  ),
                                                ),

                                                IconButton(
                                                  onPressed: () {
                                                    showDialog(
                                                      barrierDismissible: false,
                                                      context: context,
                                                      builder: (context) {
                                                        return AlertDialog(
                                                          title: Text(
                                                            textAlign: TextAlign
                                                                .center,
                                                            "هل ترغب في مغادرة الدرس؟",
                                                            style: GoogleFonts.inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontSize:
                                                                  MediaQuery.of(
                                                                    context,
                                                                  ).size.width /
                                                                  18,
                                                            ),
                                                            textDirection:
                                                                TextDirection
                                                                    .rtl,
                                                          ),
                                                          content: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Center(
                                                                child: Text(
                                                                  "لن يتم حفظ تقدمك.",
                                                                  style: GoogleFonts.inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        MediaQuery.of(
                                                                          context,
                                                                        ).size.width /
                                                                        18,
                                                                  ),
                                                                  textDirection:
                                                                      TextDirection
                                                                          .rtl,
                                                                ),
                                                              ),

                                                              Gap(8),
                                                              Divider(),
                                                              Gap(8),
                                                              Center(
                                                                child: GestureDetector(
                                                                  onTap: () async {
                                                                    Get.find<
                                                                              LearnController
                                                                            >()
                                                                            .lessonIdBrother
                                                                            .value =
                                                                        "";

                                                                    final audioController =
                                                                        Get.find<
                                                                          AudioPlayerController
                                                                        >();

                                                                    await audioController
                                                                        .audioPlayer
                                                                        .stop();

                                                                    audioController
                                                                            .isPlaying
                                                                            .value =
                                                                        false;
                                                                    Get.back();
                                                                    Get.back();
                                                                  },
                                                                  child: Text(
                                                                    "إنهاء",
                                                                    style: GoogleFonts.inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w400,
                                                                      color: Colors
                                                                          .red,
                                                                      fontSize:
                                                                          MediaQuery.of(
                                                                            context,
                                                                          ).size.width /
                                                                          18,
                                                                    ),
                                                                    textDirection:
                                                                        TextDirection
                                                                            .rtl,
                                                                  ),
                                                                ),
                                                              ),
                                                              Gap(8),
                                                              Divider(),
                                                              Gap(8),
                                                              Center(
                                                                child: GestureDetector(
                                                                  onTap: () {
                                                                    Get.back();
                                                                  },
                                                                  child: Text(
                                                                    "استمر في التعلم",

                                                                    style: GoogleFonts.inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w400,
                                                                      fontSize:
                                                                          MediaQuery.of(
                                                                            context,
                                                                          ).size.width /
                                                                          18,

                                                                      color: AppColors
                                                                          .primaryThemeColor,
                                                                    ),
                                                                    textDirection:
                                                                        TextDirection
                                                                            .rtl,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        );
                                                      },
                                                    );
                                                    //
                                                  },
                                                  icon: Icon(Icons.close),
                                                ),
                                              ],
                                            ),

                                            Gap(16),

                                            // Align(
                                            //   alignment: Alignment.centerRight,
                                            //   child: Obx(
                                            //     () => GestureDetector(
                                            //       onTap: () {
                                            //         controller.addBookMark(q.id ?? "");
                                            //         DebugServices().logInfo(q.id ?? "");
                                            //       },
                                            //       child: Container(
                                            //         decoration: BoxDecoration(
                                            //           shape: BoxShape.circle,
                                            //           border: Border.all(
                                            //             width: 2,
                                            //             color: AppColors.primaryThemeColor,
                                            //           ),
                                            //         ),
                                            //         padding: EdgeInsets.all(2),
                                            //         child: Icon(
                                            //           controller.isBookmarked(q.id ?? "").value ||
                                            //               questions[qIndex].isSaved == true
                                            //               ? Icons.bookmark
                                            //               : Icons.bookmark_outline,
                                            //           size: getHeight(25),
                                            //           color: AppColors.primaryThemeColor,
                                            //         ),
                                            //       ),
                                            //     ),
                                            //   ),
                                            // ),
                                            if (isSingleReview != true &&
                                                isReviewList != true)
                                              Align(
                                                alignment:
                                                    Alignment.centerRight,
                                                child:
                                                    isFavoriteQuestion == true
                                                    ? GestureDetector(
                                                        onTap: () async {
                                                          log(
                                                            "........${q.id}.........",
                                                          );

                                                          await controller
                                                              .addBookMark(
                                                                q.id ?? "",
                                                              );
                                                          if (isFavoriteQuestion ??
                                                              false) {
                                                            Get.back();
                                                          }
                                                          DebugServices()
                                                              .logInfo(
                                                                q.id ?? "",
                                                              );
                                                        },
                                                        child: Icon(
                                                          Icons.bookmark,
                                                          color: Colors.blue,
                                                        ),
                                                      )
                                                    : Obx(
                                                        () => GestureDetector(
                                                          onTap: () async {
                                                            log(
                                                              "........${q.id}.........",
                                                            );

                                                            await controller
                                                                .addBookMark(
                                                                  q.id ?? "",
                                                                );
                                                            if (isFavoriteQuestion ??
                                                                false) {
                                                              Get.back();
                                                            }
                                                            DebugServices()
                                                                .logInfo(
                                                                  q.id ?? "",
                                                                );
                                                          },
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                              shape: BoxShape
                                                                  .circle,
                                                              border: Border.all(
                                                                width: 2,
                                                                color: AppColors
                                                                    .primaryThemeColor,
                                                              ),
                                                            ),
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  2,
                                                                ),
                                                            child: Icon(
                                                              controller
                                                                          .isBookmarked(
                                                                            q.id ??
                                                                                "",
                                                                          )
                                                                          .value ||
                                                                      (qIndex <
                                                                              questions.length &&
                                                                          questions[qIndex].isSaved ==
                                                                              true)
                                                                  ? Icons
                                                                        .bookmark
                                                                  : Icons
                                                                        .bookmark_outline,

                                                              size: 25,
                                                              color: AppColors
                                                                  .primaryThemeColor,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                              )
                                            else
                                              SizedBox(height: 24),

                                            Gap(24),
                                            Expanded(
                                              child: Scrollbar(
                                                child: SingleChildScrollView(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.end,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      questionType(q.type),

                                                      if (q.document != null &&
                                                          q
                                                                  .document
                                                                  ?.isNotEmpty ==
                                                              true &&
                                                          q.type != "FLIPCARD")
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets.only(
                                                                right: 16.0,
                                                              ),
                                                          child:
                                                              DocumentTypeWidget(
                                                                documentUrl:
                                                                    q.document!,
                                                                questionTitle:
                                                                    q.title ??
                                                                    "",
                                                                questionType:
                                                                    q.type ??
                                                                    "",
                                                              ),
                                                        ),
                                                      Gap(16),

                                                      if (q.type != "FLIPCARD")
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets.only(
                                                                right: 16.0,
                                                              ),
                                                          child: QuestionTitle(
                                                            title: q.title,
                                                          ),
                                                        ),

                                                      QuestionTypeWidget(
                                                        q: q,
                                                        questionLength:
                                                            questions.length,
                                                        lessonId: lessonId,
                                                        questions: questions,
                                                        isSingleReview:
                                                            isSingleReview,
                                                        isReviewList:
                                                            isReviewList,
                                                        isFavoriteQuestion:
                                                            isFavoriteQuestion,
                                                        isCheckpoint:
                                                            isCheckpoint,
                                                        answerId: answerId,
                                                        isFinalCheckpoint:
                                                            isFinalCheckpoint,
                                                        document: q.document,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Obx(() {
                                  if (controller.isShowSuggestions.value ==
                                      false) {
                                    return SizedBox.shrink();
                                  }

                                  return Positioned(
                                    top: getHeight(60),
                                    left: getWidth(16),
                                    right: 48,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: [
                                          BoxShadow(
                                            blurRadius: 10,
                                            color: Colors.grey.withValues(
                                              alpha: 0.5,
                                            ),
                                          ),
                                        ],
                                      ),

                                      child: Column(
                                        children: [
                                          Align(
                                            alignment:
                                                AlignmentGeometry.topRight,
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                right: 16.0,
                                                top: 16,
                                              ),
                                              child: GestureDetector(
                                                onTap: () {
                                                  controller
                                                          .isShowSuggestions
                                                          .value =
                                                      false;
                                                },
                                                child: Icon(
                                                  Icons.close,
                                                  size: 30,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                          ),

                                          Container(
                                            width:
                                                MediaQuery.of(
                                                  context,
                                                ).size.width /
                                                0.9,
                                            constraints: BoxConstraints(
                                              maxHeight:
                                                  MediaQuery.sizeOf(
                                                    context,
                                                  ).height /
                                                  1.6,
                                            ),

                                            padding: const EdgeInsets.all(20),
                                            child: Scrollbar(
                                              controller: _scrollController,
                                              thumbVisibility: true,
                                              radius: const Radius.circular(10),
                                              child: SingleChildScrollView(
                                                controller: _scrollController,
                                                physics:
                                                    const BouncingScrollPhysics(),
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        right: 16.0,
                                                      ),
                                                  child: Text(
                                                    textDirection:
                                                        TextDirection.rtl,
                                                    q.suggestion ??
                                                        "لا توجد اقتراحات!",
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize:
                                                          MediaQuery.sizeOf(
                                                            context,
                                                          ).width /
                                                          16,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                              ],
                            ),

                            Positioned(
                              child: q.type == "PUT_IN_ORDER"
                                  ? Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: nextButton(
                                        questionId: q.id ?? "",
                                        userAnswer: q.answer,
                                        context: context,
                                        q: q,
                                        totalQuestions: questions.length,
                                        lessonId: lessonId ?? "",
                                        questions: questions,
                                        isCheckpoint: isCheckpoint,
                                        isFinalCheckpoint: isFinalCheckpoint,
                                        questionType: q.type,
                                        isFavoriteQuestion: isFavoriteQuestion,
                                        isReviewList: isReviewList,
                                      ),
                                    )
                                  : q.type == "FLIPCARD"
                                  ? Obx(
                                      () => controller.isFront.value == false
                                          ? Padding(
                                              padding: const EdgeInsets.all(
                                                16.0,
                                              ),
                                              child: nextButton(
                                                questionId: q.id ?? "",
                                                userAnswer: q.answer ?? "",
                                                context: context,
                                                q: q,
                                                totalQuestions:
                                                    questions.length,
                                                lessonId: lessonId ?? "",
                                                questions: questions,
                                                isCheckpoint: isCheckpoint,
                                                isFinalCheckpoint:
                                                    isFinalCheckpoint,
                                                questionType: q.type,
                                                isFavoriteQuestion:
                                                    isFavoriteQuestion,
                                                isReviewList: isReviewList,
                                              ),
                                            )
                                          : const SizedBox.shrink(),
                                    )
                                  : const SizedBox.shrink(),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

Widget nextButton({
  required String lessonId,
  required String questionId,
  required dynamic userAnswer,
  required BuildContext context,
  required Question q,
  required int totalQuestions,
  required List<dynamic> questions,
  String? isCheckpoint,
  final String? isFinalCheckpoint,
  String? questionType,
  bool? isFavoriteQuestion,
  bool? isReviewList,
}) {
  return CustomSubmitButton(
    text: "تابع",
    onTap: () async {
      final audioController = Get.find<AudioPlayerController>();
      audioController.audioPlayer.stop();
      audioController.isPlaying.value = false;
      final prefs = SharedPreferencesHelper();
      var id = prefs.getString(TokenKey.qId);

      final videoQuestionPlayer = Get.put(
        VideoQuestionPlayer(videoUrl: ''),
        tag: id,
      );
      videoQuestionPlayer.pause();

      log("..........................aid........${questionId}");

      log("22222222video22222222");

      log("audio.................................");

      log("audio.................................");

      final lastQuestionId = questions.last.id.toString();
      final currentQuestionId = questionId.toString();

      DebugServices().logInfo(
        "CurrentQID: $currentQuestionId | LastQID: $lastQuestionId",
      );

      if (isFavoriteQuestion != null && isFavoriteQuestion == true) {
        await Get.find<FavoriteAnswerController>().favoriteAnswerController(
          questionId: q.id ?? "",
          userAnswer: q.answer,
          context: context,
          q: q,
          totalQuestions: questions.length,
          questions: questions,
          lessonId: lessonId,
        );
        return;
      }

      if (isReviewList != null && isReviewList != null) {
        Get.find<UpdateAnswerController>().updateAnswer(
          questionId: q.id ?? "",
          userAnswer: q.answer,
          context: context,
          q: q,
          totalQuestions: questions.length,
          questions: questions,
          isReviewList: isReviewList,
          isSingleReview: true,
          answerId: q.answerId ?? "",
        );
        return;
      }

      if (lessonId != null) {
        await Get.find<AnswerController>().createAnswer(
          questionId: q.id ?? "",
          userAnswer: q.answer,
          context: context,
          q: q,
          totalQuestions: questions.length,
          lessonId: lessonId,
          questions: questions,
          isCheckpoint: isCheckpoint,
          isFinalCheckpoint: isFinalCheckpoint,
        );
      }

      // else {
      //   if (currentQuestionId == lastQuestionId) {
      //     DebugServices().logInfo("Last question reached. Calling CompleteLesson API...");
      //     Get.find<LearnController>().lessonIdBrother.value = "";
      //
      //     await Get.find<CompleteLessonController>().completeLesson(
      //       lessonId: lessonId,
      //       isCheckpoint: isCheckpoint,
      //       isFinalCheckpoint: isFinalCheckpoint,
      //     );
      //   } else {
      //     DebugServices().logInfo("Moving to next question...");
      //     final learnController = Get.find<LearnController>();
      //     learnController.nextPage(totalQuestions);
      //   }
      // }

      Get.put(LearnController()).isShowSuggestions.value = false;
    },
  );
}

Widget questionType(String? questionType) {
  if (questionType != null) {
    if (questionType == "MULTIPLE_CHOICE") {
      return QuestionTypeHeader(title: "سؤال متعدد الخيارات");
    } else if (questionType == "TRUE_FALSE") {
      return QuestionTypeHeader(title: "صحيح أو خطأ؟");
    } else if (questionType == "MATCH_PAIRS") {
      return QuestionTypeHeader(title: "سؤال مطابقة الأزواج");
    } else {
      return SizedBox.shrink();
    }
  } else {
    return SizedBox.shrink();
  }
}
