import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/token_key.dart';
import 'package:najwa_brighach/core/services/debug_ervices/debug_service.dart';

import '../../../../core/const/app_colors.dart';
import '../../../../core/const/app_sizes.dart';
import '../../../../core/const/icons_path.dart';
import '../../../../core/global_widget/custom_submit_button.dart';
import '../../../../core/global_widget/custom_text.dart';
import '../../../../core/helper/shared_preferences_helper.dart';
import '../../../../core/route/route.dart';
import '../controller/additional_score_controller.dart';

class AdditionalScoreScreen extends StatelessWidget {
  final String lessonId;
  final prefs = SharedPreferencesHelper();

  AdditionalScoreScreen({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AdditionalScoreController(lessonId));


    DebugServices().logInfo("Lesson ID $lessonId");

    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: getWidth(24)),
          alignment: Alignment.center,
          child: Obx(() {
            if (controller.isCheck.value) {
              return Center(
                child: SpinKitCircle(size: 80, color: AppColors.primaryColor),
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: getHeight(0)),

                // Image + User Name
                Column(
                  children: [
                    Center(
                      child: Image.asset(
                        IconsPath.scoreFlag,

                        height: getHeight(250),
                        width: getWidth(230),
                        fit: BoxFit.contain,
                      ),
                    ),
                    SizedBox(height: getHeight(8)),
                    CustomText(
                      text:
                          " ما شاء الله عليك، يا ${prefs.getString(TokenKey.name)}! ",
                      color: AppColors.primaryTextColor,
                      fontWeight: FontWeight.w600,
                      fontSize: getWidth(28),
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),

                SizedBox(height: getHeight(8)),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: getWidth(10)),
                  child: CustomText(
                    text: "أحسنت! أنهيت درسًا جديدًا في علم التجويد!",
                    textAlign: TextAlign.center,
                    color: AppColors.textColor565f,
                    fontWeight: FontWeight.w600,
                    fontSize: getWidth(20),
                    textDirection: TextDirection.rtl,
                  ),
                ),

                SizedBox(height: getHeight(24)),

                // Stars and Score
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Stars Container
                    Container(
                      padding: EdgeInsets.symmetric(vertical: getHeight(8)),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.bordar2EB),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomText(
                            text: "النجوم",
                            color: AppColors.primaryTextColor,
                            fontWeight: FontWeight.w600,
                            fontSize: getWidth(18),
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
                              CustomText(
                                text: controller.star.value,
                                color: AppColors.primaryTextColor,
                                fontWeight: FontWeight.w700,
                                fontSize: getWidth(16),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: getHeight(16)),

                    // Score Container
                    Container(
                      padding: EdgeInsets.symmetric(vertical: getHeight(8)),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.bordar2EB),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomText(
                            text: "النتيجة",
                            color: AppColors.primaryTextColor,
                            fontWeight: FontWeight.w600,
                            fontSize: getWidth(18),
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
                              CustomText(
                                text: controller.myScore.value,
                                color: AppColors.primaryTextColor,
                                fontWeight: FontWeight.w700,
                                fontSize: getWidth(16),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                Spacer(),

                // Continue button
                CustomSubmitButton(
                  text: "تابع",
                  onTap: () {
                    Get.toNamed(AppRoutes.todayChallengesScreen)?.then((
                      result,
                    ) {
                      controller.getScoreAndPercentageLesson(lessonId);
                    });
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
