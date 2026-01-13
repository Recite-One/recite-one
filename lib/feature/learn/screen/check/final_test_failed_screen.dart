import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/global_widget/custom_appbar.dart';
import 'package:najwa_brighach/core/route/route.dart';
import 'package:najwa_brighach/feature/learn/controller/get_certificate_controller.dart';
import 'package:najwa_brighach/feature/questions_flow/question_check.dart';
import '../../../../core/const/app_colors.dart';
import '../../../../core/const/app_sizes.dart';
import '../../../../core/const/icons_path.dart';
import '../../../../core/global_widget/custom_submit_button.dart';
import '../../../../core/global_widget/custom_text.dart';
import '../../../start_and_end_time/star_end_time.dart';
import '../../widget/info_row_box.dart';





class FinalTestScreen extends StatelessWidget {
  const FinalTestScreen({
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
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: IconButton(
            icon: Icon(
              Icons.arrow_back_ios,
              size: getHeight(28),
            ),
            onPressed: () {
              Get.back();
            },
          ),
        ),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(24)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: getHeight(32)),

                  Image.asset(
                    IconsPath.beginnerA,
                    height: getHeight(122),
                    width: getWidth(122),
                    color: AppColors.primaryColor,
                  ),

                  SizedBox(height: getHeight(36)),

                  CustomText(
                    text: "المستوى المبتدئ",
                    color: AppColors.primaryTextColor,
                    fontWeight: FontWeight.w600,
                    fontSize: getWidth(32),
                  ),

                  SizedBox(height: getHeight(8)),

                  CustomText(
                    text:
                    "الحمد لله 🤲 لقد أكملت المستوى المبتدئ من رواية ورش عن نافع!",
                    color: AppColors.textColor565f,
                    fontWeight: FontWeight.w500,
                    fontSize: getWidth(24),
                    textDirection: TextDirection.rtl,
                  ),

                  SizedBox(height: getHeight(8)),

                  RichText(
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.right,
                    text: TextSpan(
                      style: TextStyle(
                        color: AppColors.textColor565f,
                        fontSize: getWidth(24),
                        fontWeight: FontWeight.w500,
                      ),
                      children: const [
                        TextSpan(
                          text:
                          "احصل على شهادة Recite One باجتياز الاختبار بنسبة أعلى من ",
                        ),
                        TextSpan(text: "85٪."),
                      ],
                    ),
                  ),

                  SizedBox(height: getHeight(24)),

                  InfoRowBox(
                    text: " مدة الاختبار: 30 دقيقة.",
                    icon: '⏳',
                  ),

                  InfoRowBox(
                    text:
                    " في حال عدم اجتياز الاختبار، يمكن المحاولة مرة أخرى بعد أسبوع.",
                    icon: '📆',
                  ),

                  InfoRowBox(
                    text:
                    " اجعل هذا الإنجاز خطوة للانتقال إلى المستوى المتوسط ومتابعة رحلتك نحو الإتقان.",
                    icon: '📚',
                  ),

                  SizedBox(height: getHeight(24)),

                  CustomSubmitButton(
                    text: "ابدأ الاختبار",
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) {
                          return CustomConfirmDialog(
                            title: "تأكيد",
                            message:
                            "هل أنت متأكد أنك تريد الآن إجراء اختبار الشهادة النهائي للمستوى المبتدئ؟ سيستغرق الاختبار 30 دقيقة.",
                            onYes: () async {
                              final TimeStatus timerController =
                              Get.put(TimeStatus());
                              timerController.startTimer();
                              timerController.length.value =
                                  questions.length;

                              final certificateController =
                              Get.put(GetCertificateController());
                              await certificateController.blockUser("block");

                              Get.to(
                                QuestionCheck(
                                  questions: questions,
                                  lessonId: lessonId,
                                  isCheckpoint: isCheckpoint,
                                  isFinalCheckpoint: isFinalCheckpoint,
                                ),
                              )?.then((_) {
                                Get.delete<TimeStatus>();
                                Get.offAllNamed(AppRoutes.navBarScreen);
                              });
                            },
                          );
                        },
                      );
                    },
                  ),

                  SizedBox(height: getHeight(24)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CustomConfirmDialog extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback onYes;

  const CustomConfirmDialog({
    super.key,
    required this.title,
    required this.message,
    required this.onYes,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 24,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      backgroundColor: Colors.white,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.9,
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// Title
              if (title.isNotEmpty)
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

              const SizedBox(height: 12),

              /// Message
              CustomText(
                text: message,
                fontSize: 22,
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),

              const SizedBox(height: 22),

              /// Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.textGrey,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                        ),
                      ),
                      onPressed: () => Get.back(),
                      child: const CustomText(
                        text: "ليس الآن",
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                        ),
                      ),
                      onPressed: () {
                        Get.back();
                        onYes();
                      },
                      child: const CustomText(
                        text: "نعم",
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
