import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:najwa_brighach/core/const/app_sizes.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';
import 'package:najwa_brighach/core/global_widget/custom_appbar.dart';
import 'package:najwa_brighach/core/global_widget/custom_submit_button.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';
import 'package:najwa_brighach/core/route/route.dart';

import '../../../questions_flow/question_check.dart';

class TestSkillScreen extends StatelessWidget {
  const TestSkillScreen({
    super.key,
    required this.questions,
    this.lessonId,
    this.isReviewScreen = false,
    this.isCheckpoint,
    this.isFinalCheckpoint,
  });

  final bool isReviewScreen;
  final String? lessonId;
  final List<dynamic> questions;
  final String? isCheckpoint;
  final String? isFinalCheckpoint;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "",
        centerTitle: true,
        leading: Icon(Icons.arrow_back_ios, size: getHeight(28)),
      ),      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: getWidth(24)),
          alignment: Alignment.center,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: getHeight(72)),

              Align(
                alignment: Alignment.center,
                child: Image.asset(
                  IconsPath.checkpointIcon,
                  height: getHeight(203),
                  width: getWidth(172),
                  fit: BoxFit.cover,

                ),
              ),
              SizedBox(height: getHeight(20)),

              ///
              CustomText(
                text: "مَحَطَّة التَّقييم",
                color: AppColors.primaryTextColor,
                fontWeight: FontWeight.w800,
                fontSize: getWidth(30),
                textDirection: TextDirection.rtl,
              ),

              SizedBox(height: getHeight(8)),

              ///
              Container(
                padding: EdgeInsets.symmetric(horizontal: getWidth(50)),

                child: CustomText(
                  text: " 75٪+ هي تذكرتُك للعبور إلى الفصل التالي ومواصلة رحلتك.",
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.center,
                  color: AppColors.textColor565f,
                  fontWeight: FontWeight.w600,
                  fontSize: getWidth(22),
                ),
              ),

              Spacer(),

              ///
              CustomSubmitButton(
                text: "ابدأ الاختبار",
                onTap: () {
                  Get.to(
                    QuestionCheck(
                      lessonId: lessonId,
                      questions: questions,
                      isCheckpoint: isCheckpoint,
                      isFinalCheckpoint: isFinalCheckpoint,
                    ),
                  )?.then((_){

                    Get.offAllNamed(AppRoutes.navBarScreen);

                  });
                },
              ),
              SizedBox(height: getHeight(24)),
            ],
          ),
        ),
      ),
    );
  }
}
