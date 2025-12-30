import 'dart:developer';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/global_widget/custom_text.dart';
import '../../profile/widget/learning_progress_widget.dart';
import '../controller/learn_controller.dart';

class LevelProgressSelector extends StatelessWidget {
  final RxString selectedLevel;
  final List<String> levels;
  final RxDouble progress;
  final void Function(String) onLevelSelected;

  LevelProgressSelector({
    super.key,
    required this.selectedLevel,
    required this.levels,
    required this.progress,
    required this.onLevelSelected,
  });

  final LearnController controller = Get.find<LearnController>();

  @override
  Widget build(BuildContext context) {
    log("..................${controller.progress.value}");
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Obx(
          () => Stack(
            alignment: Alignment.center,
            children: [
              GradientCircularProgressIndicator(
                value: controller.progress.value,
                // 0.0 to 1.0
                strokeWidth: getWidth(8),
                size: getWidth(87),
                backgroundColor: Color(0xFFE1E7ED),
                gradient: LinearGradient(
                  colors: [Color(0xFF2DEB77), Color(0xFF2DA1EB)],
                  stops: [0.0, 1.0],
                ),
              ),
              CustomText(
                text: '${controller.progressPercentage}%',
                fontSize: getWidth(18),
                fontWeight: FontWeight.w600,
                color: AppColors.primaryTextColor,
              ),
            ],
          ),
        ),

        //   أ1 المستوى المبتدئ
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            GestureDetector(
              onTap: () {
                showCustomBottomSheet(context);
              },
              child: Row(
                children: [
                  Icon(Icons.keyboard_arrow_down_outlined),
                  SizedBox(width: getWidth(5)),
                  CustomText(
                    text: "المستويات",
                    fontWeight: FontWeight.w700,
                    fontSize: getWidth(22),
                    color: AppColors.primaryTextColor,
                  ),
                ],
              ),
            ),
            SizedBox(height: getHeight(4)),

            CustomText(
              text: " المستوى المبتدئ",
              fontWeight: FontWeight.w900,
              fontSize: getWidth(22),
              color: AppColors.primaryTextColor,
            ),
          ],
        ),
      ],
    );
  }
}

class GradientCircularProgressIndicator extends StatelessWidget {
  final double value;
  final double strokeWidth;
  final Color backgroundColor;
  final Gradient gradient;
  final double size;

  const GradientCircularProgressIndicator({
    super.key,
    required this.value,
    this.strokeWidth = 8.0,
    this.backgroundColor = const Color(0xFFE1E7ED),
    required this.gradient,
    this.size = 100.0,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: GradientCircularProgressPainter(
        progress: value,
        strokeWidth: strokeWidth,
        backgroundColor: backgroundColor,
        gradient: gradient,
      ),
    );
  }
}

class GradientCircularProgressPainter extends CustomPainter {
  final double progress;
  final double strokeWidth;
  final Color backgroundColor;
  final Gradient gradient;

  GradientCircularProgressPainter({
    required this.progress,
    required this.strokeWidth,
    required this.backgroundColor,
    required this.gradient,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Draw background circle
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Draw gradient progress
    if (progress > 0) {
      final rect = Rect.fromCircle(center: center, radius: radius);
      final sweepAngle = 2 * math.pi * progress;

      final gradientPaint = Paint()
        ..shader = gradient.createShader(rect)
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        rect,
        -math.pi / 2, // Start from top
        sweepAngle,
        false,
        gradientPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

void showCustomBottomSheet(BuildContext context) {
  final controller = Get.put(LearnController());
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    useSafeArea: true, // optional but good for notch/tablet
    constraints: BoxConstraints(
      maxWidth: MediaQuery.of(context).size.width, // 👈 Full width on iPad/tablet
    ),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      final size = MediaQuery.of(context).size; // screen size

      return FractionallySizedBox(
        heightFactor: 0.8, // screen height এর 80%
        child: SingleChildScrollView(
          padding: EdgeInsets.all(size.width * 0.05), // responsive padding
          child: Obx(() {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Image.asset(
                        IconsPath.cross,
                        height: size.width * 0.06,
                        width: size.width * 0.06,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        "دورة كاملة في رواية ورش عن نافع من طريق الأزرق.",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: getWidth(20),
                          color: AppColors.primaryTextColor,
                        ),
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: size.height * 0.03),

                /// Card 1
                _buildLevelCard(
                  isLevelColor: false,
                  title: "المستوى المبتدئ",
                  subTitle: " فصول ",
                  count: "${(controller.testAppModel.value.data?.length)! - 1}",
                  downLevel: true,
                  isBgColor: true,
                  size,
                  child: GradientRoundedRectProgressIndicatorWithIcon(
                    isLock: false,
                    value: controller.progress.value,
                    size: size.width * 0.18,
                    strokeWidth: 7,
                    borderRadius: 24,
                    assetIconPath: IconsPath.beginner1,
                  ),
                ),

                /// Card 2
                _buildLevelCard(
                  isLevelColor: false,
                  title: "المستوى المتوسط",
                  subTitle: " !قريباً",
                  count: "",
                  downLevel: true,
                  isBgColor: false,
                  size,
                  child: GradientRoundedRectProgressIndicatorWithIcon(
                    isLock: true,
                    value: 0.0,
                    size: size.width * 0.18,
                    strokeWidth: 7,
                    borderRadius: 24,
                    assetIconPath: IconsPath.medium,
                  ),
                ),

                /// Card 3
                _buildLevelCard(
                  isLevelColor: false,
                  isBgColor: false,
                  downLevel: false,
                  count: "",
                  size,
                  title: "المستوى المتقدم",
                  subTitle: "!قريباً",
                  child: GradientRoundedRectProgressIndicatorWithIcon(
                    isLock: true,
                    value: 0.0,
                    size: size.width * 0.18,
                    strokeWidth: 7,
                    borderRadius: 24,
                    assetIconPath: IconsPath.advanced,
                  ),
                ),
              ],
            );
          }),
        ),
      );
    },
  );
}

Widget _buildLevelCard(
  Size size, {
  required Widget child,
  required isBgColor,
  final String? count,
  required isLevelColor,
  required downLevel,
  final String? title,
  final String? subTitle,
}) {
  return Stack(
    children: [
      Container(
        margin: EdgeInsets.only(bottom: size.height * 0.02),
        padding: EdgeInsets.all(size.width * 0.04),
        decoration: BoxDecoration(
          color: isBgColor == true
              ? const Color(0xFFF2F7FD)
              : AppColors.scaffoldBgColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                CustomText(
                  text: title ?? "Beginner Level",

                  fontSize: getWidth(22),
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryTextColor,
                ),

                Row(
                  children: [
                    CustomText(
                      text: subTitle.toString(),
                      fontSize: getWidth(18),
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryTextColor,
                    ),

                    CustomText(
                      text: count.toString(),
                      fontSize: getWidth(16),
                      fontWeight: FontWeight.w400,
                      color: AppColors.primaryTextColor,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(width: getWidth(16)),

            child,
          ],
        ),
      ),

      downLevel == true
          ? Positioned(
              right: size.width * 0.13,
              bottom: 0,
              child: Container(
                height: size.height * 0.03,
                width: size.width * 0.01,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    colors: isLevelColor
                        ? const [Color(0xFF2DEB77), Color(0xFF2DA1EB)]
                        : const [
                            AppColors.chapterBordar,
                            AppColors.chapterBordar,
                          ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            )
          : SizedBox(),
    ],
  );
}
