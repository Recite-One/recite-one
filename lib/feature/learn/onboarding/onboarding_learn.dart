import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:najwa_brighach/core/const/app_sizes.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';
import 'package:najwa_brighach/core/global_widget/custom_submit_button.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';
import 'package:najwa_brighach/core/route/route.dart';

import '../../questions_flow/question_check.dart';
import '../controller/learn_controller.dart';

class OnboardingLearn extends StatelessWidget {
  final bool isReviewScreen;
  final String? lessonId;
  final String? title;
  final List<dynamic> questions;
  final String? isCheckpoint;
  final String? isFinalCheckpoint;

  OnboardingLearn({
    super.key,
    required this.questions,
    this.lessonId,
    this.title,
    this.isReviewScreen = false,
    this.isCheckpoint,
    this.isFinalCheckpoint,
  });

  final LearnController controller = Get.put(LearnController());

  @override
  Widget build(BuildContext context) {
    // ✅ Listen to changes safely
    ever(controller.isCheckOnBording, (bool value) {
      if (value) {
        Get.to(
          () => QuestionCheck(
            questions: questions,
            lessonId: lessonId,
            isCheckpoint: isCheckpoint,
            isFinalCheckpoint: isFinalCheckpoint,
          ),
        )?.then((_) {
          Get.offAllNamed(AppRoutes.navBarScreen);
        });
      } else {
        Get.toNamed(AppRoutes.navBarScreen);
      }
    });

    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(24)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Image.asset(
                    IconsPath.firstLesson,
                    height: getHeight(291),
                    width: getWidth(291),
                  ),
                ),
                CustomText(
                  text: " …على بركة الله",
                  fontWeight: FontWeight.w900,
                  fontSize: getWidth(40),
                  color: AppColors.white,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: getHeight(26)),
                CustomText(
                  text: "!أول محطة في رحلتك إلى الإتقان",
                  fontWeight: FontWeight.w700,
                  fontSize: 28,
                  color: AppColors.white,
                  textAlign: TextAlign.center,
                ),
              ],
            ),

            Padding(
              padding: EdgeInsets.only(bottom: getHeight(60)),
              child: CustomSubmitButton(
                text: "ابدأ الدَّرس",
                onTap: () async {
                  bool isCheck = await controller.unlockFirstChapter1(
                    lessonId ?? "",
                    color: AppColors.white,
                  );

                  if (isCheck) {
                    Get.to(
                      () => QuestionCheck(
                        questions: questions,
                        lessonId: lessonId,
                        isCheckpoint: isCheckpoint,
                        isFinalCheckpoint: isFinalCheckpoint,
                      ),
                    );
                  } else {
                    Get.toNamed(AppRoutes.navBarScreen);
                  }
                },

                bgColor: AppColors.white,
                textColor: AppColors.purple,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
