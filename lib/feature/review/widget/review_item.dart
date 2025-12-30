import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';

import '../../../core/const/app_sizes.dart';
import '../../../core/const/icons_path.dart';

class ReviewItem extends StatelessWidget {
  final String title;

  final String? imagePath;
  final VoidCallback? onBackTap;

  const ReviewItem({
    super.key,
    required this.title,

    this.imagePath,
    this.onBackTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),

      decoration: BoxDecoration(
        color: Colors.white, // card pure white
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(158, 158, 158, 0.3),
            spreadRadius: 1,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Back button
          GestureDetector(
            onTap: onBackTap,
            child: Icon(
              Icons.arrow_back_ios,
              color: AppColors.primaryColor,
              size: getWidth(20),
            ),
          ),

          Gap(8),

          Expanded(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: CustomText(
                    text: title,
                    fontSize: getWidth(20),
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryTextColor,
                    maxLines: 2,
                    textOverflow: TextOverflow.ellipsis,
                    textDirection: TextDirection.rtl,
                  ),
                ),
              ],
            ),
          ),

          Gap(8),

          // Fixed-size image (won’t break layout)
          SizedBox(
            width: getWidth(72),
            height: getHeight(60),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imagePath ??
                    'https://www.quranspirit.com/wp-content/uploads/2021/12/Rules-of-reading-Quran-1024x1024.jpg',
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) {
                    return child;
                  }
                  return Image.asset(IconsPath.quranD, fit: BoxFit.cover);
                },
                // Error state
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(IconsPath.quranD, fit: BoxFit.cover);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
