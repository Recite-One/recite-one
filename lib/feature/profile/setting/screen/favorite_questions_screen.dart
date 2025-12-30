import 'dart:developer';

import 'package:flutter/material.dart';

import 'package:flutter_spinkit/flutter_spinkit.dart';

import 'package:get/get.dart';

import 'package:najwa_brighach/core/global_widget/custom_text.dart';
import 'package:najwa_brighach/core/route/route.dart';
import 'package:najwa_brighach/feature/learn/controller/learn_controller.dart';
import 'package:najwa_brighach/feature/nav_bar/controller/nav_bar_controller.dart';
import 'package:najwa_brighach/feature/profile/controller/profile_controller.dart';

import '../../../../core/const/app_colors.dart';

import '../../../../core/const/app_sizes.dart';

import '../../../questions_flow/question_check.dart';

import '../../../review/widget/review_item.dart';

import '../../../test_api/chapter_response_model.dart';

import '../../controller/profile_controller.dart';
import '../controller/favorite_questions_controller.dart';

class FavoriteQuestionsScreen extends StatelessWidget {
  FavoriteQuestionsScreen({super.key});

  final controller = Get.find<FavoriteQuestionsController>();

  @override
  Widget build(BuildContext context) {
    controller.getSaveQuestion();

    return Obx(() {
      if (controller.isProfileLoading.value) {
        return Center(
          child: SpinKitCircle(size: 80, color: AppColors.primaryColor),
        );
      }

      return Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade50,

          borderRadius: BorderRadius.circular(12),
        ),

        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(16)),

          child: Column(
            children: [
              Row(
                textDirection: TextDirection.rtl,

                children: [
                  Expanded(
                    child: TextField(
                      textDirection: TextDirection.rtl,

                      textAlign: TextAlign.right,

                      onChanged: (value) => controller.searchQuestions(value),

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

                        contentPadding: EdgeInsets.symmetric(horizontal: 12),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: getHeight(16)),

              Expanded(
                child: Obx(() {
                  if (controller.filteredList.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 24, right: 24),

                        child: CustomText(
                          textDirection: TextDirection.rtl,

                          text: "ستظهر هنا الأسئلة التي قمت بحفظها.",

                          fontWeight: FontWeight.w500,

                          color: AppColors.hintText,

                          textAlign: TextAlign.center,

                          fontSize: getWidth(24),
                        ),
                      ),
                    );
                  }

                  return Scrollbar(
                    thumbVisibility: true,

                    thickness: 6,

                    radius: Radius.circular(8),

                    child: ListView.builder(
                      padding: EdgeInsets.only(bottom: 16),

                      itemCount: controller.filteredList.length,

                      itemBuilder: (context, index) {
                        final question = controller.filteredList[index];

                        return Container(
                          padding: EdgeInsets.only(bottom: 12),

                          child: GestureDetector(
                            onTap: () {
                              final convertedQuestion = Question(
                                id: question.id,

                                type: question.type,

                                title: question.title,

                                document: question.document,

                                documentType: question.documentType,

                                point: question.point,

                                order: question.order,

                                answerId: question.answerId,

                                options: question.convertedOptions,

                                // <-- options 2D array
                                answer: question.answer,

                                suggestion: question.suggestion,

                                fixedScore: question.fixedScore,

                                level: question.level,

                                createdAt: question.createdAt,

                                isSaved: question.isSaved,

                                explanation: question.explanation,

                                lessonImage: question.lessonImage,
                              );

                              controller.singleQuestionList.value = [
                                convertedQuestion,
                              ];

                              // log(

                              //   ".option...${[convertedQuestion]}.......wewe  options...${convertedQuestion.options}.....",

                              // );

                              if (question.type == "MULTIPLE_CHOICE" ||
                                  question.type == "TRUE_FALSE") {
                                log(
                                  ".option...${[question]}.......wewe  options.....{}}.....",
                                );

                                Get.to(
                                  QuestionCheck(
                                    questions: [question],

                                    isFavoriteQuestion: true,
                                  ),
                                )?.then((returnedValue) async{
                                  log("my data check...........");
                                  Get.offAllNamed(AppRoutes.navBarScreen);
                                  await Future.delayed(Duration(milliseconds: 100));
                                  var navController =
                                      Get.find<NavBarController>();
                                  var profileController =
                                      Get.find<ProfileController>();

                                  navController.selectedIndex.value = 3;
                                  profileController.selectedIndex.value = 0;

                                  controller.getSaveQuestion();
                                });
                              } else {
                                Get.to(
                                  QuestionCheck(
                                    questions: [convertedQuestion],

                                    isFavoriteQuestion: true,
                                  ),
                                )?.then((returnedValue)async {
                                  Get.offAllNamed(AppRoutes.navBarScreen);
                                  await Future.delayed(Duration(milliseconds: 100));

                                  var navController =
                                      Get.find<NavBarController>();
                                  var profileController =
                                      Get.find<ProfileController>();

                                  navController.selectedIndex.value = 3;
                                  profileController.selectedIndex.value = 0;
                                  log("my data check...........");


                                  controller.getSaveQuestion();
                                });
                              }
                            },
                            child: ReviewItem(
                              title: question.title ?? "dt",

                              imagePath:
                                  question.lessonImage ??
                                  "https://images.unsplash.com/photo-1575936123452-b67c3203c357?fm=jpg&q=60&w=3000",
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      );
    });
  }
}
