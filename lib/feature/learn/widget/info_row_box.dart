import 'package:flutter/material.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/global_widget/custom_text.dart';

class InfoRowBox extends StatelessWidget {
  final String text;
  final bool isRemove;
  final String icon;

  const InfoRowBox({
    super.key,
    required this.text,
    this.isRemove = false,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      textDirection: TextDirection.rtl,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: icon,
          color: AppColors.textColor565f,
          fontWeight: FontWeight.w600,
          fontSize: getWidth(24),
          textAlign: TextAlign.right,
          textDirection: TextDirection.rtl, // 🔹 text also aligned right
        ),

        SizedBox(width: getWidth(8)),
        Expanded(
          child: CustomText(
            text: text,
            color: AppColors.textColor565f,
            fontWeight: FontWeight.w600,
            fontSize: getWidth(24),
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl, // 🔹 text also aligned right
          ),
        ),
      ],
    );
  }
}
