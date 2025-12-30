import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';

import '../../../../core/const/app_colors.dart';
import '../../../../core/const/app_sizes.dart';
import '../../../../core/global_widget/custom_text.dart';
import '../controller/second_onboarding_controller.dart';

class ConfirmationNotificationScreen extends StatelessWidget {
  ConfirmationNotificationScreen({super.key});

  final SelectRoleController controller = Get.put(SelectRoleController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            Container(
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  SizedBox(height: getHeight(24)),

                  CustomText(
                    textAlign: TextAlign.center,

                    text: "التذكير اليومي هو مفتاح الاستمرارية",
                    fontSize: getWidth(22),
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryTextColor,
                  ),
                  SizedBox(height: getHeight(8)),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.only(top: 40, bottom: 32),
              child: Image.asset(
                IconsPath.phoneNotification,
                height: getHeight(148),
                width: getWidth(140),
              ),
            ),

            Container(
              padding: EdgeInsets.only(top: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),

                border: Border.all(color: AppColors.borderBE6),
              ),

              child: Column(
                children: [
                  Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.only(left: 39, right: 39, bottom: 5),
                    child: CustomText(
                      textAlign: TextAlign.center,
                      text: "تطبيق Recite One يود إرسال إشعارات إليك",
                      fontSize: getWidth(18),
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryTextColor,
                      textDirection: TextDirection.rtl,
                    ),
                  ),

                  Container(
                    height: 1,
                    decoration: BoxDecoration(color: AppColors.borderBE6),
                  ),

                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Obx(() {
                          return Expanded(
                            child: GestureDetector(
                              onTap: () {
                                controller.progress.value = 1.0;
                                controller.notification.value = true;
                                controller.isNotification.value = true;
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 8),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: controller.isNotification.value
                                      ? AppColors.primaryColor
                                      : AppColors.scaffoldBgColor,

                                  borderRadius: const BorderRadius.only(
                                    bottomRight: Radius.circular(12),
                                  ),

                                  border: Border(
                                    right: BorderSide(
                                      color: Colors.grey,
                                      width: 1,
                                    ),
                                  ),
                                ),
                                child: CustomText(
                                  textAlign: TextAlign.center,
                                  text: "السماح",
                                  fontSize: getWidth(18),
                                  fontWeight: controller.isNotification.value
                                      ? FontWeight.w900
                                      : FontWeight.w400,

                                  color: controller.isNotification.value
                                      ? AppColors.white
                                      : AppColors.primaryColor,
                                ),
                              ),
                            ),
                          );
                        }),
                        Obx(() {
                          return Expanded(
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () {
                                controller.progress.value = 1.0;
                                controller.notification.value = false;
                                controller.isNotification.value = false;
                              },
                              child: Container(
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: controller.isNotification.value
                                      ? AppColors.scaffoldBgColor
                                      : AppColors.primaryColor2,
                                  borderRadius: const BorderRadius.only(
                                    bottomLeft: Radius.circular(12),
                                  ),
                                ),
                                child: CustomText(
                                  textAlign: TextAlign.center,
                                  text: "عدم السماح",
                                  fontSize: getWidth(16),
                                  fontWeight: controller.isNotification.value
                                      ? FontWeight.w400
                                      : FontWeight.w900,
                                  color: controller.isNotification.value
                                      ? AppColors.primaryTextColor
                                      : AppColors.red,
                                ),
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
