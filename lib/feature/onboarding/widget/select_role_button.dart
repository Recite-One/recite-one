import 'package:flutter/material.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';

import '../../../../core/const/app_colors.dart';
import '../../../../core/const/app_sizes.dart';
import '../../../../core/global_widget/custom_text.dart';

class SelectRoleButton extends StatelessWidget {
  final String imagePath;
  final String title;
  final Color? selectColor;
  final bool? isLock;
  final bool isSelect;
  final Color? textSelectColor;
  final String subText;
  final VoidCallback? onTap;
   final Color color;

  const SelectRoleButton({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subText,
    this.onTap,
    this.selectColor,
    this.textSelectColor,
    this.isLock,
    required this.color , required this.isSelect,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.only(top: getHeight(16)),
        margin: EdgeInsets.symmetric(horizontal: getWidth(16)),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color:color ,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.border7ed),
        ),
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    height: getWidth(48),
                    width: getWidth(48),
                  ),
                ),

                Positioned.fill(
                  child: Align(
                    alignment: Alignment.center,
                    child: SizedBox(
                      height: getWidth(17),
                      width: getWidth(16),
                      child: isLock == false
                          ? Image.asset(IconsPath.lock, fit: BoxFit.cover)
                          : SizedBox(),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: getHeight(8)),
            CustomText(
              text: title,
              color: AppColors.primaryTextColor,
              fontSize: getWidth(20),
              fontWeight: FontWeight.w700,
            ),
            SizedBox(height: getHeight(16)),
            Container(
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(vertical: getHeight(9)),

              decoration: BoxDecoration(
                color: selectColor ?? Color(0xFFF2F7FD),

                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(7),
                  bottomRight: Radius.circular(7),
                ),
              ),
              child: CustomText(
                text: subText,
                color: textSelectColor ?? Color(0xFF92989f),
                fontSize: getWidth(20),
                fontWeight:isSelect? FontWeight.w900: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
