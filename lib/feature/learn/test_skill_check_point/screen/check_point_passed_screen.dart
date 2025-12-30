import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/route/route.dart';
import 'package:najwa_brighach/core/services/debug_ervices/debug_service.dart';

import '../../../../core/const/app_colors.dart';
import '../../../../core/const/app_sizes.dart';
import '../../../../core/const/icons_path.dart';
import '../../../../core/global_widget/custom_submit_button.dart';
import '../../../../core/helper/shared_preferences_helper.dart';
import '../controller/check_point_controller.dart';

class CheckPointPassedScreen extends StatelessWidget {
  CheckPointPassedScreen({super.key, required this.lessonId});

  final prefs = SharedPreferencesHelper();
  final String lessonId;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CheckPointController(lessonId));
    controller.getScoreAndPercentageLesson(lessonId);

    DebugServices().logInfo("Quiz ID $lessonId");

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(24)),
          child: Obx(() {
            if (controller.isCheck.value) {
              return const SizedBox();
            }

            if (controller.myScore.value == 0) {
              controller.getScoreAndPercentageLesson(lessonId);
            }

            // Safe int conversion for myScore
            final int score =
                int.tryParse(controller.myScore.value.toString()) ?? 0;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: getHeight(16)),

                // Flag Image
                Center(
                  child: Image.asset(
                    IconsPath.scoreFlag,
                    height: getHeight(250),
                    width: getWidth(230),
                    fit: BoxFit.cover,
                  ),
                ),

                SizedBox(height: getHeight(16)),

                // Score Message based on condition
                score < 74
                    ? Column(
                        children: [
                          Text(
                            "الحمد لله على كل حال!",
                            style: TextStyle(
                              color: AppColors.primaryTextColor,
                              fontWeight: FontWeight.w600,
                              fontSize: getWidth(28),
                            ),
                            textAlign: TextAlign.center,
                            textDirection: TextDirection.rtl,
                          ),
                          Text(
                            "لم يتم اجتياز مَحَطَّة التَّقييم! راجع دروسك وحاول مجددًا.",
                            style: TextStyle(
                              color: AppColors.textGrey,
                              fontWeight: FontWeight.w600,
                              fontSize: getWidth(24),
                            ),
                            textAlign: TextAlign.center,
                            textDirection: TextDirection.rtl,
                          ),
                        ],
                      )
                    : Text(
                        "تم اجتياز مَحَطَّة التَّقييم!",
                        style: TextStyle(
                          color: AppColors.primaryTextColor,
                          fontWeight: FontWeight.w600,
                          fontSize: getWidth(28),
                        ),
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                      ),

                SizedBox(height: getHeight(24)),

                // Stars & Score
                Column(
                  children: [
                    // Stars
                    Container(
                      padding: EdgeInsets.symmetric(vertical: getHeight(8)),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.bordar2EB),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "النجوم",
                            style: TextStyle(
                              color: AppColors.primaryTextColor,
                              fontWeight: FontWeight.w600,
                              fontSize: getWidth(18),
                            ),
                          ),
                          SizedBox(height: getHeight(8)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                IconsPath.star,
                                height: getHeight(20),
                                width: getWidth(20),
                              ),
                              SizedBox(width: getWidth(8)),
                              Text(
                                controller.star.value,
                                style: TextStyle(
                                  color: AppColors.primaryTextColor,
                                  fontWeight: FontWeight.w700,
                                  fontSize: getWidth(16),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: getHeight(16)),

                    // Score
                    Container(
                      padding: EdgeInsets.symmetric(vertical: getHeight(8)),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.bordar2EB),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "النتيجة",
                            style: TextStyle(
                              color: AppColors.primaryTextColor,
                              fontWeight: FontWeight.w600,
                              fontSize: getWidth(18),
                            ),
                          ),
                          SizedBox(height: getHeight(8)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                IconsPath.networkIconPath,
                                height: getHeight(20),
                                width: getWidth(20),
                              ),
                              SizedBox(width: getWidth(8)),
                              Text(
                                controller.myScore.value,
                                style: TextStyle(
                                  color: AppColors.primaryTextColor,
                                  fontWeight: FontWeight.w700,
                                  fontSize: getWidth(16),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                Spacer(),

                // Continue Button
                CustomSubmitButton(
                  text: "تابع",
                  onTap: () {
                    Get.offAllNamed(AppRoutes.navBarScreen);
                  },
                ),
                SizedBox(height: getHeight(24)),
              ],
            );
          }),
        ),
      ),
    );
  }
}
