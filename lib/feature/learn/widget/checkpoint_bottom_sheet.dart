import 'package:flutter/material.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:najwa_brighach/core/const/app_sizes.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';
import 'package:najwa_brighach/core/global_widget/custom_submit_button.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/route/route.dart';

void showCustomBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(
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
              IconsPath.unlock,
              height: getHeight(81),
              width: getWidth(70),
            ),

            ///لقد قمت بفتح الفصل الثاني
            CustomText(
              text: "You've unlocked chapter 2",
              fontWeight: FontWeight.w600,
              fontSize: getWidth(22),
              color: AppColors.primaryTextColor,
            ),
            SizedBox(height: getHeight(8)),



     /// خذ مهاراتك إلى المستوى التالي.
            CustomText(
              text: "Take your skills to the next level.",
              fontWeight: FontWeight.w400,
              fontSize: getWidth(16),
              color: AppColors.primaryTextColor,
            ),
            SizedBox(height: getHeight(24)),


            /// بدء الدرس

            CustomSubmitButton(
              text: "Start lesson",
              onTap: () {
                Get.toNamed(AppRoutes.navBarScreen);
              },
            ),
            SizedBox(height: getHeight(12)),

            ///ليس الآن

            CustomSubmitButton(
              bgColor: AppColors.white,
              textColor: AppColors.textColor087,
              border: AppColors.border3,
              text: "Not now",
              onTap: () {
                Get.back();
              },
            ),

            SizedBox(height: getHeight(48)),
          ],
        ),
      );
    },
  );
}
