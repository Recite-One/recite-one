import 'package:flutter/material.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/global_widget/custom_text.dart';

class CustomRow extends StatelessWidget {
  final String title;
  final double? textSize;
  final double? padding;
  final VoidCallback? onTap;

  const CustomRow({
    super.key,
    required this.title,
    this.onTap,
    this.textSize,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.transparent),
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: padding ?? 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(
            Icons.arrow_back_ios,
            size: getWidth(20),
            color: AppColors.primaryColor,
          ),

          CustomText(
            text: title,
            fontSize: textSize ?? getWidth(20),
            fontWeight: FontWeight.w600,

            color: AppColors.settingText,
          ),
        ],
      ),
    );
  }
}
