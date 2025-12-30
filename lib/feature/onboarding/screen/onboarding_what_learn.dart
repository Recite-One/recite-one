import 'package:flutter/material.dart';
import 'package:najwa_brighach/core/global_widget/custom_submit_button.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/route/route.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/const/icons_path.dart';
import '../../../core/global_widget/custom_text.dart';
import '../../auth/rg_onboarding/controller/second_onboarding_controller.dart';
import '../widget/custom_appbar_onboarding.dart';
import '../widget/select_role_button.dart';

class OnboardingWhatLearn extends StatelessWidget {
  OnboardingWhatLearn({super.key});

  final controller = Get.put(SelectRoleController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbarOnboarding(
        progress: controller.progressE,
        onBack: controller.backPage,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: getHeight(12)),
              Align(
                alignment: Alignment.center,
                child: CustomText(
                  text: "...أريد أن أتَعَلَّم",
                  color: AppColors.primaryTextColor,
                  fontSize: getWidth(30),
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: getHeight(20)),

              /// Beginner
              Obx(() {
                return SelectRoleButton(
                  isSelect: controller.isBeginnerOrFrenchF.value,
                  color: controller.isBeginnerOrFrenchF.value
                      ? AppColors.selectColor
                      : AppColors.scaffoldBgColor,
                  imagePath: IconsPath.quran1,
                  title: "رواية ورش عن نافع من طريق الأزرق",
                  subText: "!ابدأ الآن",
                  onTap: () {
                    controller.isBeginnerOrFrenchF.value = true;
                    controller.progressE.value = 1.0;
                    controller.selectedRole.value = "BEGINNER";
                  },
                  selectColor: controller.isBeginnerOrFrenchF.value
                      ? AppColors.primaryColor
                      : const Color(0xFFF2F7FD),
                  textSelectColor: controller.selectedRole.value == "BEGINNER"
                      ? AppColors.white
                      : const Color(0xFF92989f),
                );
              }),

              SizedBox(height: getHeight(16)),

              /// Advanced
              Obx(() {
                return SelectRoleButton(
                  isSelect: false,
                  color: AppColors.scaffoldBgColor,
                  isLock: controller.isCheckLock.value,
                  imagePath: IconsPath.quran1,
                  title: 'رواية حفص عن عاصم من طريق الشاطبية',
                  subText: "!قريبًا",
                  onTap: () {
                    if (controller.isCheckLock.value) {
                      controller.isBeginnerOrFrenchF.value = true;
                      controller.progressE.value = 0.33;
                      controller.selectedRole.value = "ADVANCED";
                    }
                  },
                  selectColor: controller.selectedRole.value == "ADVANCED"
                      ? AppColors.primaryColor
                      : const Color(0xFFF2F7FD),
                  textSelectColor: controller.selectedRole.value == "ADVANCED"
                      ? AppColors.white
                      : const Color(0xFF92989f),
                );
              }),

              SizedBox(height: getHeight(40)),

              /// Continue button
              Obx(() {
                return CustomSubmitButton(
                  fontSize: getWidth(20),
                  bgColor: controller.isBeginnerOrFrenchF.value
                      ? AppColors.primaryColor
                      : const Color(0xFF929292),
                  border: AppColors.white,
                  text: "تابع",
                  onTap: controller.isBeginnerOrFrenchF.value
                      ? () => Get.toNamed(AppRoutes.signUpScreen)
                      : () {},
                );
              }),

              SizedBox(height: getHeight(30)),
            ],
          ),
        ),
      ),
    );
  }
}
