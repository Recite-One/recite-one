import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';
import 'package:najwa_brighach/core/const/token_key.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';
import 'package:najwa_brighach/feature/auth/rg_onboarding/controller/second_onboarding_controller.dart';

import '../../../../core/const/app_colors.dart';
import '../../../../core/const/app_sizes.dart';
import '../../../../core/helper/shared_preferences_helper.dart';
import '../../../onboarding/widget/select_role_button.dart';

class SelectBeginnerOrFrenchScreen extends StatelessWidget {
  final SelectRoleController controller = Get.put(SelectRoleController());

  SelectBeginnerOrFrenchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prefs = SharedPreferencesHelper();
    final name = prefs.getString(TokenKey.name);

    return Scaffold(
      body: Obx(() {
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: getHeight(12)),
                Align(
                  alignment: Alignment.center,
                  child: RichText(
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: getHeight(20),
                        color: AppColors.textBlack,
                        fontWeight: FontWeight.w600,
                      ),
                      children: [
                        TextSpan(
                          text: "السلام عليكم ورحمة الله وبركاته، يا ",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: getHeight(24),
                          ),
                        ),
                        TextSpan(
                          text: "$name ",
                          style: TextStyle(
                            color: Colors.blue,
                            fontSize: getHeight(20),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: getHeight(10)),
                CustomText(
                  text: "ما مدى معرفتك بعلم التجويد؟",
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF4c565f),
                  fontSize: getWidth(22),
                ),
                SizedBox(height: getHeight(20)),
                SelectRoleButton(
                  isSelect: controller.isBeginnerOrFrench.value,
                  color: controller.isBeginnerOrFrench.value
                      ? AppColors.selectColor
                      : AppColors.scaffoldBgColor,
                  imagePath: IconsPath.quran1,
                  title: "أنا مبتدئ (ة)",
                  subText: " !أَوَّل مَحَطَّة في رحلتك ",
                  onTap: () {
                    controller.isBeginnerOrFrench.value = true;
                    controller.progress.value = 0.33;
                    controller.selectedRole.value = "BEGINNER";
                  },
                  selectColor: controller.selectedRole.value == "BEGINNER"
                      ? AppColors.primaryColor
                      : const Color(0xFFF2F7FD),
                  textSelectColor: controller.selectedRole.value == "BEGINNER"
                      ? AppColors.white
                      : const Color(0xFF92989f),
                ),
                SizedBox(height: getHeight(16)),
                SelectRoleButton(
                  isSelect: false,
                  color: AppColors.scaffoldBgColor,
                  isLock: controller.isCheckLock.value,
                  imagePath: IconsPath.quran1,
                  title: "أعرف بعض أحكام التجويد",
                  subText: "اكتشف مستواك (قريبا!)",
                  selectColor: controller.selectedRole.value == "ADVANCED"
                      ? AppColors.primaryColor
                      : const Color(0xFFF2F7FD),
                  textSelectColor: controller.selectedRole.value == "ADVANCED"
                      ? AppColors.white
                      : const Color(0xFF92989f),
                  onTap: () {
                    if (controller.isCheckLock.value) {
                      controller.isBeginnerOrFrench.value = true;
                      controller.progress.value = 0.33;
                      controller.selectedRole.value = "ADVANCED";
                    }
                  },
                ),
                SizedBox(height: getHeight(40)),
              ],
            ),
          ),
        );
      }),

    );
  }
}
