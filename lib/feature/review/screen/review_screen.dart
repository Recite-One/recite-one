import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:najwa_brighach/core/const/app_sizes.dart';
import 'package:najwa_brighach/core/global_widget/custom_appbar.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';
import 'package:najwa_brighach/feature/profile/setting/controller/favorite_questions_controller.dart';
import 'package:najwa_brighach/feature/review/controller/review_controller.dart';

import '../../../core/services/debug_ervices/debug_service.dart';
import '../../questions_flow/question_check.dart';
import '../widget/review_item.dart';

class ReviewScreen extends StatelessWidget {
  final controller = Get.put(ReviewController());

  ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    controller.getReview();
    final FavoriteQuestionsController favoriteQuestionsController = Get.put(
      FavoriteQuestionsController(),
    );
    favoriteQuestionsController.getSaveQuestion();
    return Scaffold(
      appBar: CustomAppBar(title: "مراجعة", centerTitle: true),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(
            child: SpinKitCircle(size: 80, color: AppColors.primaryColor),
          );
        }

        if (controller.questionList.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.only(left: 24, right: 24),
              child: CustomText(
                textDirection: TextDirection.rtl,
                text:
                    "ستظهر هنا الأسئلة التي تم الإجابة عليها بشكل خاطئ حتى تتمكن من مراجعتها في وقت آخر.",
                fontWeight: FontWeight.w500,
                color: AppColors.hintText,
                textAlign: TextAlign.center,
                fontSize: getWidth(24),
              ),
            ),
          );
        }

        return Container(
          decoration: BoxDecoration(
            color: AppColors.scaffoldBgColor.withAlpha(550),
          ),
          padding: EdgeInsets.only(
            top: getHeight(0),
            left: getWidth(24),
            right: getWidth(24),
          ),
          child: Stack(
            children: [
              Column(
                children: [
                  Row(
                    textDirection: TextDirection.rtl,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: TextField(
                          textDirection: TextDirection.rtl,
                          textAlign: TextAlign.right,
                          onChanged: (value) =>
                              controller.searchQuestions(value),
                          decoration: InputDecoration(
                            hintText: "ابحث عن سؤال...",
                            hintTextDirection: TextDirection.rtl,
                            prefixIcon: Icon(Icons.search),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: AppColors.primaryColor,
                                width: 2,
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 12,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: getHeight(16)),

                  // 👉 List of questions OR no result message
                  Expanded(
                    child: Obx(() {
                      if (controller.filteredList.isEmpty) {
                        return Center(
                          child: CustomText(
                            text: "لا توجد نتائج",
                            fontWeight: FontWeight.w700,
                            fontSize: getWidth(20),
                          ),
                        );
                      }

                      return ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: controller.filteredList.length,
                        itemBuilder: (context, index) {
                          final item = controller.filteredList[index];

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: GestureDetector(
                              onTap: () {
                                controller.singleQuestionList.value = [item];

                                log("................${item}");

                                Get.to(
                                  QuestionCheck(
                                    questions: controller.singleQuestionList,
                                    isSingleReview: true,
                                    isReviewList: false,
                                  ),
                                );
                              },
                              child: ReviewItem(
                                title: item.title ?? "No Title",
                                imagePath: item.lessonImage ?? "",
                              ),
                            ),
                          );
                        },
                      );
                    }),
                  ),
                ],
              ),

              Positioned(
                bottom: 24,
                left: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: GestureDetector(
                    onTap: () async {
                      DebugServices().logInfo(
                        "Total Review Question List = ${controller.questionList.length}",
                      );

                      await Get.to(
                        () => QuestionCheck(
                          questions: controller.questionList,
                          isReviewList: true,
                          isSingleReview: false,
                        ),
                      );

                      controller.getReview();
                    },
                    child: Row(
                      children: [
                        Icon(
                          Icons.arrow_back_ios,
                          size: getHeight(18),
                          color: AppColors.white,
                        ),
                        SizedBox(width: getWidth(2)),
                        CustomText(
                          text: "ابدأ الاختبار",
                          color: AppColors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: getWidth(18, maxWidth: getWidth(22)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
