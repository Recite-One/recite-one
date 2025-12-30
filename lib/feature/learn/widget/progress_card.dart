import 'package:flutter/material.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/const/icons_path.dart';
import '../../../core/global_widget/custom_text.dart';
import 'level_progress_selector.dart';

class ProgressCard extends StatelessWidget {
  final String title;
  final double progress;
  final String? progressText;
  final String iconPath;

  const ProgressCard({
    super.key,
    required this.title,
    required this.progress,
    required this.progressText,
    required this.iconPath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: progress > 0.70
            ? const Color(0xFFeeebfc)
            : AppColors.scaffoldBgColor,
        border: Border.all(color: AppColors.bordarFf0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// Circular progress with text
          Stack(
            alignment: Alignment.center,
            children: [
              GradientCircularProgressIndicator(
                value: progress,
                strokeWidth: 5,
                size: getWidth(52),
                backgroundColor: const Color(0xFFE1E7ED),
                gradient: const LinearGradient(
                  colors: [Color(0xFF2DEB77), Color(0xFF2DA1EB)],
                  stops: [0.0, 1.0],
                ),
              ),
              CustomText(
                textDirection: TextDirection.rtl,
                text: '$progressText',
                fontSize: getWidth(12),
                fontWeight: FontWeight.w600,
                color: AppColors.primaryTextColor,
              ),
            ],
          ),

          const SizedBox(width: 12),

          /// Title text
          Expanded(
            child: CustomText(
              text: title,
              fontSize: getWidth(20),
              fontWeight: FontWeight.w600,
              textDirection: TextDirection.rtl,
            ),
          ),

          const SizedBox(width: 12),

          /// Icon with check overlay
          SizedBox(
            height: getHeight(64),
            width: getWidth(64),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Image.asset(
                  iconPath,
                  height: getHeight(64),
                  width: getWidth(64),
                ),
                if (progress > 0.70)
                  Positioned(
                    bottom: -2,
                    right: -2,
                    child: Image.asset(
                      IconsPath.check2,
                      height: getHeight(20),
                      width: getWidth(20),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
