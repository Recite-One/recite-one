import 'package:flutter/material.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class CircularImageProgress extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final String imageAssetPath;
  final double size;

  const CircularImageProgress({
    super.key,
    required this.progress,
    required this.imageAssetPath,
    this.size = 100,
  });

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      radius: size / 2,
      lineWidth: 4.0,
      percent: progress,
      circularStrokeCap: CircularStrokeCap.round,
      progressColor: AppColors.primaryColor,
      backgroundColor: AppColors.borderBE6,
      center: ClipOval(
        child: Image.asset(
          imageAssetPath,
          height: size * 0.7,
          width: size * 0.7,
          fit: BoxFit.cover,
        ),
      ),
    );

  }
}
