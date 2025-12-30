import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:najwa_brighach/core/const/app_sizes.dart';

import '../../../../core/global_widget/custom_submit_button.dart';
import '../../../onboarding/widget/custom_appbar_onboarding.dart';
import '../controller/second_onboarding_controller.dart';
import '../widget/confirmation_notification_widget.dart';
import '../widget/select_beginner_or_french_widget.dart';
import '../widget/set_daily_study_widget.dart';

class OnboardingChoosingScreen extends StatelessWidget {
  final controller = Get.put(SelectRoleController());

  OnboardingChoosingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbarOnboarding(
        progress: controller.progress,
        onBack: controller.backPage,
      ),
      body: SafeArea(
        bottom: true,
        child: Column(
          children: [
            Expanded(
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: PageView(
                  physics: NeverScrollableScrollPhysics(),
                  controller: controller.pageController,
                  children: [
                    SelectBeginnerOrFrenchScreen(),
                    SetDailyStudyScreen(),
                    ConfirmationNotificationScreen(),
                  ],
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: Obx(
                () => controller.currentPage.value == 0
                    ? CustomSubmitButton(
                        border: !controller.isBeginnerOrFrench.value
                            ? AppColors.buttonHideColor
                            : AppColors.primaryColor,
                        bgColor: !controller.isBeginnerOrFrench.value
                            ? AppColors.buttonHideColor
                            : AppColors.primaryColor,
                        text: "تابع",
                        onTap: controller.isBeginnerOrFrench.value
                            ? controller.nextPage
                            : () {},
                      )
                    : controller.currentPage.value == 1
                    ? CustomSubmitButton(
                        border: !controller.isSetStudy.value
                            ? AppColors.buttonHideColor
                            : AppColors.primaryColor,
                        bgColor: !controller.isSetStudy.value
                            ? AppColors.buttonHideColor
                            : AppColors.primaryColor,
                        text: "تابع",
                        onTap: controller.isSetStudy.value
                            ? controller.nextPage
                            : () {},
                      )
                    : controller.currentPage.value == 2
                    ? CustomSubmitButton(
                        border: controller.progress.value == 1.0
                            ? AppColors.primaryColor
                            : AppColors.buttonHideColor,
                        bgColor: controller.progress.value == 1.0
                            ? AppColors.primaryColor
                            : AppColors.buttonHideColor,
                        text: "تابع",
                        onTap: controller.progress.value == 1.0
                            ? controller.nextPage
                            : () {},
                      )
                    : SizedBox(),
              ),
            ),
            SizedBox(height: getHeight(12)),
            Obx(
              () => controller.currentPage.value == 2
                  ? Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24),
                      child: CustomSubmitButton(
                        text: "ربما في وقت لاحق",
                        textColor: AppColors.textGrey2,
                        border: AppColors.border3,
                        onTap: () {
                          controller.isNotification.value = false;
                          controller.isBeginnerOrFrench.value = false;

                          controller.setUserStatus();
                        },
                        bgColor: AppColors.white,
                      ),
                    )
                  : SizedBox(),
            ),

            SizedBox(height: getHeight(24)),
          ],
        ),
      ),
    );
  }
}
