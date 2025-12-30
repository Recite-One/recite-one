import 'package:flutter/material.dart';
import 'package:najwa_brighach/feature/learn/controller/learn_controller.dart';
import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/global_widget/custom_text.dart';
import 'package:get/get.dart';

class CheckpointCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color color;
  final String imagePath;
  final String overlayIconPath;
  final VoidCallback? onTap;

  CheckpointCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.overlayIconPath,
    this.onTap,
    required this.color,
  });

  final LearnController controller = Get.find<LearnController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: getHeight(10)),
      child: Stack(
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: EdgeInsets.all(getWidth(15)),
              alignment: Alignment.topRight,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppColors.checkpointBg,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        CustomText(
                          text: title,
                          fontWeight: FontWeight.w600,
                          fontSize: getWidth(16),
                          color: AppColors.primaryTextColor,
                        ),
                        SizedBox(height: getHeight(4)),
                        CustomText(
                          text: subtitle,
                          textAlign: TextAlign.end,
                          fontWeight: FontWeight.w400,
                          fontSize: getWidth(14),
                          color: AppColors.primaryTextColor,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: getWidth(12)),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        margin: EdgeInsets.all(getWidth(6)),
                        height: getWidth(72),
                        width: getWidth(72),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(width: 4, color: color),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(50),
                          child: Image.asset(imagePath, fit: BoxFit.cover),
                        ),
                      ),
                      Image.asset(
                        overlayIconPath,
                        height: getHeight(24),
                        width: getWidth(24),
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
