import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/const/icons_path.dart';
import '../../../core/global_widget/custom_text.dart';
import '../../learn/controller/learn_controller.dart';
import '../controller/profile_controller.dart';

class LearningProgressWidget extends StatelessWidget {
  LearningProgressWidget({super.key});

  final double progress = 0.5;
  final controller = Get.put(ProfileController());
  final learnController = Get.put(LearnController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            CustomText(
              text: "رحلتي إلى الإتقان",
              fontWeight: FontWeight.w800,
              fontSize: getWidth(22),
              color: AppColors.primaryTextColor,
            ),
            SizedBox(height: 16),

            Row(
              children: [
                Expanded(child: Container()),

                SizedBox(width: getWidth(16)),

                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.borderBE6),
                    ),
                    child: Obx(
                      () => Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsets.zero,
                            child: Stack(
                              children: [
                                GestureDetector(
                                  onTap: () {},
                                  child:
                                      GradientRoundedRectProgressIndicatorWithIcon(
                                        isLock: false,
                                        value: learnController.progress.value,
                                        size: 72,
                                        strokeWidth: 6,
                                        borderRadius: 24,
                                        assetIconPath: IconsPath.beginner1,
                                      ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: getHeight(12)),

                          CustomText(
                            text: "المستوى المبتدئ",
                            fontWeight: FontWeight.w500,
                            fontSize: getWidth(20),
                            color: AppColors.primaryTextColor,
                          ),

                          SizedBox(height: getHeight(2)),

                          CustomText(
                            text:
                                "${(learnController.progress.value * 100).toInt()}%",
                            fontWeight: FontWeight.w500,
                            fontSize: getWidth(14),
                            color: AppColors.primaryTextColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: getHeight(12)),

            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),

                      border: Border.all(color: AppColors.borderBE6),
                    ),

                    child: Column(
                      children: [
                        GradientRoundedRectProgressIndicatorWithIcon(
                          isLock: true,
                          value: 0.0,
                          size: 72,
                          strokeWidth: 7,
                          borderRadius: 24,
                          assetIconPath: IconsPath.advanced,
                        ),

                        SizedBox(height: getHeight(12)),

                        CustomText(
                          text: "المستوى المتقدم",
                          fontWeight: FontWeight.w500,
                          fontSize: getWidth(20),
                          color: AppColors.textGrey,
                        ),
                        SizedBox(height: getHeight(2)),

                        CustomText(
                          text: "!قريبًا",
                          fontWeight: FontWeight.w500,
                          fontSize: getWidth(18),
                          color: AppColors.textGrey,
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(width: getWidth(16)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),

                      border: Border.all(color: AppColors.borderBE6),
                    ),

                    child: Column(
                      children: [
                        GradientRoundedRectProgressIndicatorWithIcon(
                          isLock: true,
                          value: 0.0,
                          size: 72,
                          strokeWidth: 7,
                          borderRadius: 24,
                          assetIconPath: IconsPath.medium,
                        ),

                        SizedBox(height: getHeight(12)),

                        CustomText(
                          text: "المستوى المتوسط",
                          fontWeight: FontWeight.w500,
                          fontSize: getWidth(20),
                          color: AppColors.textGrey,
                        ),
                        SizedBox(height: getHeight(2)),

                        CustomText(
                          text: "!قريبًا",
                          fontWeight: FontWeight.w500,
                          fontSize: getWidth(18),
                          color: AppColors.textGrey,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 24),

            CustomText(
              text: "إنجازاتي",
              fontWeight: FontWeight.w800,
              fontSize: getWidth(22),
              color: AppColors.primaryTextColor,
            ),
            SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),

                      border: Border.all(color: AppColors.borderBE6),
                    ),

                    child: Column(
                      children: [
                        Image.asset(
                          IconsPath.completed,
                          height: getHeight(36),
                          width: getWidth(36),
                          color: AppColors.primaryColor,
                        ),
                        SizedBox(height: getHeight(16)),

                        CustomText(
                          text:
                              controller
                                  .getCompletedData
                                  .value
                                  ?.data
                                  .completedChaptersCount
                                  .toString() ??
                              "0",
                          fontWeight: FontWeight.w600,
                          fontSize: getWidth(16),
                          color: AppColors.primaryTextColor,
                        ),
                        SizedBox(height: getHeight(2)),

                        CustomText(
                          text: " الفصول المُكتملة",
                          fontWeight: FontWeight.w500,
                          fontSize: getWidth(20),
                          color: AppColors.primaryTextColor,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: getWidth(16)),

                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),

                      border: Border.all(color: AppColors.borderBE6),
                    ),

                    child: Column(
                      children: [
                        Image.asset(
                          IconsPath.questions,
                          height: getHeight(36),
                          width: getWidth(36),
                          color: AppColors.primaryColor,
                        ),
                        SizedBox(height: getHeight(16)),

                        CustomText(
                          text:
                              controller
                                  .getCompletedData
                                  .value
                                  ?.data
                                  .totalAnswersCount
                                  .toString() ??
                              "0",
                          fontWeight: FontWeight.w600,
                          fontSize: getWidth(16),
                          color: AppColors.primaryTextColor,
                        ),
                        SizedBox(height: getHeight(2)),

                        CustomText(
                          text: "الأسئلة المجاب عنها",
                          fontWeight: FontWeight.w500,
                          fontSize: getWidth(20),
                          color: AppColors.primaryTextColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
          ],
        ),
      );
    });
  }
}

class GradientRoundedRectProgressIndicatorWithIcon extends StatelessWidget {
  final double value; // 0.0 → 1.0
  final double strokeWidth;
  final Color backgroundColor;
  final double size;
  final bool isLock;
  final double borderRadius;
  final String assetIconPath;

  const GradientRoundedRectProgressIndicatorWithIcon({
    super.key,
    required this.value,
    this.strokeWidth = 6.0,
    this.backgroundColor = const Color(0xFFE1E7ED),
    this.size = 72.0,
    this.borderRadius = 24.0,
    required this.assetIconPath,
    required this.isLock,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          children: [
            // Full background image
            Positioned.fill(
              child: Image.asset(assetIconPath, fit: BoxFit.cover),
            ),

            // Gradient Rounded Rect Progress
            CustomPaint(
              size: Size(size, size),
              painter: _GradientRoundedRectPainter(
                progress: value,
                strokeWidth: strokeWidth,
                backgroundColor: backgroundColor,
                borderRadius: borderRadius,
              ),
            ),

            isLock == true
                ? Center(
                    child: Image.asset(
                      IconsPath.lock,
                      height: getHeight(32),
                      width: getWidth(32),
                    ),
                  )
                : SizedBox(),

            isLock == true
                ? Container(
                    height: 80,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0x73F2F7FD), // 45% opacity directly in hex
                      borderRadius: BorderRadius.circular(20),
                    ),
                  )
                : SizedBox(),
          ],
        ),
      ),
    );
  }
}

class _GradientRoundedRectPainter extends CustomPainter {
  final double progress;
  final double strokeWidth;
  final Color backgroundColor;
  final double borderRadius;

  _GradientRoundedRectPainter({
    required this.progress,
    required this.strokeWidth,
    required this.backgroundColor,
    required this.borderRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    final rrect = RRect.fromRectAndRadius(
      rect.deflate(strokeWidth / 2),
      Radius.circular(borderRadius - 5),
    );

    // Draw background
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawRRect(rrect, backgroundPaint);

    if (progress <= 0) return;

    // Manually create path starting at top-left
    final path = Path()
      ..moveTo(rrect.left + rrect.tlRadiusX, rrect.top) // top-left corner
      ..lineTo(rrect.right - rrect.trRadiusX, rrect.top)
      ..arcToPoint(
        Offset(rrect.right, rrect.top + rrect.trRadiusY),
        radius: Radius.circular(rrect.trRadiusX),
      )
      ..lineTo(rrect.right, rrect.bottom - rrect.brRadiusY)
      ..arcToPoint(
        Offset(rrect.right - rrect.brRadiusX, rrect.bottom),
        radius: Radius.circular(rrect.brRadiusX),
      )
      ..lineTo(rrect.left + rrect.blRadiusX, rrect.bottom)
      ..arcToPoint(
        Offset(rrect.left, rrect.bottom - rrect.blRadiusY),
        radius: Radius.circular(rrect.blRadiusX),
      )
      ..lineTo(rrect.left, rrect.top + rrect.tlRadiusY)
      ..arcToPoint(
        Offset(rrect.left + rrect.tlRadiusX, rrect.top),
        radius: Radius.circular(rrect.tlRadiusX),
      );

    final metric = path.computeMetrics().first;
    final progressPath = metric.extractPath(0, metric.length * progress);

    // Gradient from #2DEB77 → #2DA1EB
    final gradientPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF2DEB77), // start color
          Color(0xFF2DA1EB), // end color
        ],
      ).createShader(rect)
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(progressPath, gradientPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
