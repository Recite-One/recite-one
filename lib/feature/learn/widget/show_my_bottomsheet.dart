import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/const/icons_path.dart';
import '../../../core/global_widget/custom_submit_button.dart';
import '../../../core/global_widget/custom_text.dart';
import '../../questions_flow/question_check.dart';
import '../controller/learn_controller.dart';

void showMyBottomSheet(
  BuildContext context, {
  String? chapterNumber,
  String? lessonId,
  required List<dynamic> questions,
  bool isReviewScreen = false,
  String? isCheckpoint,
  String? isFinalCheckpoint,
}) async {
  final LearnController controller = Get.put(LearnController());

  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    backgroundColor: Colors.white,
    isScrollControlled: true,
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 25,
          right: 25,
          top: 25,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min, // Wrap content
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: getHeight(20)),

            Image.asset(
              IconsPath.unlock1,
              height: getHeight(80),
              width: getWidth(80),
            ),

            SizedBox(height: getHeight(24)),

            Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(
                    text: "الفصل",
                    fontSize: getWidth(30),
                    fontWeight: FontWeight.w700,
                  ),
                  CustomText(
                    text: " $chapterNumber ",
                    fontSize: getWidth(30),
                    fontWeight: FontWeight.w700,
                  ),
                  CustomText(
                    text: "متاح لك الآن!",
                    fontSize: getWidth(30),
                    fontWeight: FontWeight.w700,
                    textDirection: TextDirection.rtl,
                  ),
                ],
              ),
            ),

            SizedBox(height: getHeight(8)),

            CustomText(
              text: "خطوة جديدة نحو الإتقان.",
              fontSize: getWidth(26),
              fontWeight: FontWeight.w700,
              color: AppColors.textGrey,
              textDirection: TextDirection.rtl,
            ),

            SizedBox(height: getHeight(37)),

            /// First button
            Obx(() {
              return CustomSubmitButton(
                text: controller.isLesson.value ? "ادخل الدرس" : "ابدأ الدرس",
                onTap: () async {
                  await controller.unlockFirstChapter(lessonId ?? "");

                  if (controller.isLesson.value) {
                    Get.to(
                      QuestionCheck(questions: questions, lessonId: lessonId),
                    )?.then((_) {});
                  } else {
                    Navigator.pop(context);
                  }
                },
              );
            }),

            SizedBox(height: getHeight(11)),

            /// Second button
            CustomSubmitButton(
              text: "ليس الآن",
              onTap: () {
                controller.unlockFirstChapter(lessonId ?? "");
              },
              bgColor: AppColors.scaffoldBgColor,
              border: const Color(0xFFD2DAE3),
              textColor: AppColors.text1F2C37CC,
            ),

            SizedBox(height: getHeight(30)),
          ],
        ),
      );
    },
  );
}
