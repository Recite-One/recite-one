import 'package:flutter/material.dart';
import 'package:najwa_brighach/core/const/app_sizes.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';

import '../../../core/const/icons_path.dart';

class CustomLessonDialog extends StatelessWidget {
  final String title;
  const CustomLessonDialog({
    super.key,
    required this.onTap,
    required this.title,
  });

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        Container(
          margin: EdgeInsets.only(bottom: 10),
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              height: getHeight(80),
              width: double.maxFinite,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [Color(0xFF8659E9), Color(0xFF2DA1EB)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              alignment: Alignment.center,
              padding: EdgeInsets.only(left: 16, right: 16),
              child: Container(
                height: getHeight(48),
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(33),
                ),
                alignment: Alignment.center,
                child: CustomText(
                  text: title,

                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),

        Positioned(
          bottom: -7,
          right: 40,
          child: Image.asset(
            IconsPath.triangle,
            height: getHeight(32),
            width: getHeight(32),
          ),
        ),
      ],
    );
  }
}
