import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:najwa_brighach/core/const/app_sizes.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';
import 'package:najwa_brighach/core/const/token_key.dart';
import 'package:najwa_brighach/core/global_widget/custom_appbar.dart';
import 'package:najwa_brighach/core/global_widget/custom_submit_button.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';
import 'package:najwa_brighach/core/route/route.dart';
import 'package:najwa_brighach/feature/learn/controller/learn_controller.dart';
import 'package:najwa_brighach/feature/quiz_report/presentations/screens/quiz_report_screen.dart';

import '../../../../core/helper/shared_preferences_helper.dart';
import '../../widget/custom_row.dart';
import '../controller/settings_Controller.dart';

class SettingsScreen extends StatelessWidget {
  SettingsScreen({super.key});

  final controller = Get.put(SettingController());
  final learnController = Get.find<LearnController>();

  final prefs = SharedPreferencesHelper();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "الإعدادات",
        centerTitle: true,
        leading: Icon(Icons.arrow_back_ios, size: getHeight(28)),
      ),

      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(height: getHeight(24)),

            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.border8F0),
              ),
            ),
            SizedBox(height: getHeight(8)),

            // حساب
            GestureDetector(
              onTap: () {
                Get.toNamed(AppRoutes.editeProfileScreen);
              },
              child: CustomRow(title: 'الحساب', onTap: () {}),
            ),
            GestureDetector(
              onTap: () {
                Get.toNamed(AppRoutes.aboutScreen);
              },
              child: CustomRow(title: 'من نحن', onTap: () {}),
            ),
            GestureDetector(
              onTap: () {
                Get.toNamed(AppRoutes.termOfServiceScreen);
              },
              child: CustomRow(title: 'شروط الاستخدام'),
            ),
            GestureDetector(
              onTap: () {
                Get.toNamed(AppRoutes.privacyPolicyScreen);
              },
              child: CustomRow(title: 'سياسة الخصوصية'),
            ),

            GestureDetector(
              onTap: () {
                Get.to(QuestionReportScreen());
              },
              child: CustomRow(title: 'اتصل بنا'),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Static label/icon
                    Obx(
                      () {


                        controller.isDarkMode.value=learnController.isNotification.value;

                        return Directionality(
                          textDirection: TextDirection.rtl,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // ✅ Switch
                              AbsorbPointer(
                                absorbing: controller.isLoading.value,
                                child: Switch(
                                  value: controller.isDarkMode.value,
                                  onChanged: controller.isLoading.value
                                      ? null
                                      : (val) => controller.toggleTheme(val),
                                  inactiveThumbColor: const Color(0xFF888888),
                                  inactiveTrackColor: Colors.transparent,
                                  activeThumbColor: AppColors.white,
                                  activeTrackColor: AppColors.primaryColor,
                                ),
                              ),

                              // ✅ White overlay when loading
                              if (controller.isLoading.value)
                                Container(
                                  height: 32,
                                  width: 56,
                                  decoration: BoxDecoration(
                                    color: Colors.white70,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                            ],
                          ),
                        );
                      }
                    ),
                  ],
                ),

                Row(
                  children: [
                    CustomText(
                      text: "الإشعارات",
                      fontSize: getWidth(20),
                      fontWeight: FontWeight.w600,

                      color: AppColors.settingText,
                    ),
                  ],
                ),
              ],
            ),

            GestureDetector(
              onTap: () {
                showCustomLogoutDialog(
                  context: context,
                  title: "حذف الحساب",
                  message: "هل أنت متأكد أنك تريد حذف حسابك؟",
                  cancelText: "إلغاء",
                  confirmText: "نعم",
                  onConfirm: () {
                    controller.deleteAccount();
                  },
                  titleTextColor: AppColors.red,
                  cancelTextColor: AppColors.text6875,
                  confirmTextColor: Colors.white,
                  // Optional
                );
              },
              child: CustomRow(title: 'حذف الحساب'),
            ),
            SizedBox(height: getHeight(11)),

            Container(
              decoration: BoxDecoration(
                border: Border.all(width: 1, color: AppColors.border8F0),
              ),
            ),
            SizedBox(height: getHeight(14)),
            GestureDetector(
              onTap: () {
                showCustomLogoutDialog(
                  context: context,
                  title: "تسجيل الخروج",
                  message: "هل أنت متأكد أنك تريد تسجيل الخروج؟",
                  cancelText: "إلغاء",
                  confirmText: "نعم",
                  onConfirm: () {
                    prefs.remove(TokenKey.accessToken);
                    prefs.remove(TokenKey.login);
                    Get.offAllNamed(AppRoutes.signInScreen);
                  },
                  cancelTextColor: AppColors.text6875,
                  confirmTextColor: Colors.white,
                  // Optional
                );
              },

              child: CustomText(
                text: "تسجيل الخروج",
                fontSize: getWidth(20),
                fontWeight: FontWeight.w600,

                color: AppColors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showCustomLogoutDialog({
    required BuildContext context,
    required String title,
    required String message,
    required String cancelText,
    required String confirmText,
    required VoidCallback onConfirm,

    Color? cancelTextColor,
    Color? titleTextColor,
    Color? confirmTextColor,
  }) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.white,
          contentPadding: EdgeInsets.all(20),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ─── Header Row ───
              Row(
                textDirection: TextDirection.rtl, // 🔹 RTL applied
                children: [
                  Expanded(
                    flex: 3,
                    child: Align(
                      alignment: Alignment.topRight,
                      child: CustomText(
                        text: title,
                        fontWeight: FontWeight.w600,
                        fontSize: getWidth(20),
                        color: titleTextColor ?? AppColors.textColor2D2D,
                        textAlign:
                            TextAlign.right, // 🔹 text also right aligned
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Image.asset(
                          IconsPath.cross,
                          height: getHeight(26),
                          width: getWidth(26),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: getHeight(24)),

              // ─── Message ───
              CustomText(
                text: message,
                textAlign: TextAlign.end,
                fontWeight: FontWeight.w700,
                fontSize: getWidth(16, maxWidth: 18),
                color: AppColors.text6875,
              ),

              SizedBox(height: getHeight(24)),

              // ─── Buttons ───
              Row(
                children: [
                  Expanded(
                    child: CustomSubmitButton(
                      text: cancelText,
                      textColor: cancelTextColor ?? AppColors.text6875,
                      onTap: () {
                        Navigator.pop(context);
                      },
                      border: AppColors.border3,
                      bgColor: const Color(0xFFf9f9fb),
                      radius: 24,
                    ),
                  ),
                  SizedBox(width: getWidth(20)),
                  Expanded(
                    child: CustomSubmitButton(
                      text: confirmText,
                      textColor: confirmTextColor,
                      onTap: () {
                        Navigator.pop(context);
                        onConfirm();
                      },
                      radius: 24,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
