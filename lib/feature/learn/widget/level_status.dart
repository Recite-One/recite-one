import 'package:flutter/material.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/const/icons_path.dart';
import '../../../core/global_widget/custom_text.dart';

class LevelStatus extends StatelessWidget {
  final String title;
  final String imagePath;
  final bool isCheck;
  final bool isLock;
  final bool? isCheckFirstIndex;

  final bool? isLastIndexCheck;

  final VoidCallback? onTap;

  const LevelStatus({
    super.key,
    required this.title,
    required this.imagePath,
    this.onTap,

    this.isCheck = false,
    this.isLock = true,
    this.isLastIndexCheck = false,
    this.isCheckFirstIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: getHeight(0),
        horizontal: getWidth(0),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            margin: EdgeInsets.only(top: 10),
            padding: EdgeInsets.only(top: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),

              color: isCheck == true ? Color(0xFFf9f6fe) : Color(0xFFfbfafe),
            ),

            alignment: Alignment.center,
            child: GestureDetector(
              onTap: onTap,
              child: Stack(
                children: [
                  Container(
                    margin: EdgeInsets.only(bottom: 8),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        CustomText(
                          text: title,
                          fontWeight: FontWeight.w500,
                          fontSize: getWidth(14),
                          color: AppColors.primaryTextColor,
                        ),
                        SizedBox(width: getWidth(16)),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              height: getWidth(72),
                              width: getWidth(72),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                  color: isCheck == true
                                      ? AppColors.primaryPurple
                                      : Color(0xffB69BF2),
                                  width: 4,
                                ),
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: isCheck == true
                                        ? Color(0xFFDBCEF9)
                                        : Color(0xFFE9E2FB),
                                    width: 4,
                                  ),
                                ),

                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.asset(
                                    imagePath,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),

                            Positioned(
                              child:
                              isLock == false || isCheckFirstIndex == true
                                  ? SizedBox()
                                  : Image.asset(
                                IconsPath.lock,
                                fit: BoxFit.cover,
                                height: getHeight(30),
                                width: getWidth(22),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  Positioned(
                    right: getWidth(30),
                    bottom: getHeight(0),
                    child: Container(
                      height: getHeight(16),
                      width: getWidth(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                      ),

                      child: isCheck == false
                          ? SizedBox()
                          : Image.asset(IconsPath.check1),
                    ),
                  ),
                ],
              ),
            ),
          ),

          isLastIndexCheck == true || isCheckFirstIndex == false
              ? Positioned(
            right: getWidth(36),
            top: getHeight(0),
            child: Container(
              height: getHeight(24),
              width: getWidth(4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: !isLock
                    ? const LinearGradient(
                  colors: [
                    Color(0xFF2DEB77), // Top
                    Color(0xFF2DA1EB), // Bottom
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                )
                    : null,
                color: !isLock ? null : AppColors.chapterBordar,
              ),
            ),
          )
              : SizedBox(),
        ],
      ),
    );
  }


}
